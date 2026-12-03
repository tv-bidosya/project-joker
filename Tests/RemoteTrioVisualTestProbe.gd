extends SceneTree

const Server := preload("res://Scripts/server/WebSocketGameServer.gd")
const Client := preload("res://Scripts/core/RemoteEnetMatch.gd")
const Schedule := preload("res://Scripts/core/ThreePlayerSchedule.gd")
const PORT := 28855
const NAMES := ["Andrii West Corner", "Marta East Corner", "Danylo Dealer Seat"]
var server: WebSocketGameServer
var game_scene: Variant
var clients: Array[Node] = []

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	game_scene = load("res://Scenes/main.tscn").instantiate()
	game_scene.persistent_settings_writes_enabled = false
	game_scene.session_save_path = "user://remote_trio_visual_scene_test.save"
	root.add_child(game_scene)
	await process_frame
	game_scene.set_process(false)
	var prior_client = game_scene.remote_enet_match
	game_scene.remote_enet_table_presentation = true
	if not _check_create_controls(false):
		return
	for mode in [Schedule.STANDARD, Schedule.TURBO]:
		if not await _create_live_room(mode):
			_fail("Could not create the three-client test room: " + mode)
			return
		game_scene.remote_enet_match = clients[0]
		if not _check_create_controls(true):
			return
		for width in [1920, 2160, 2400]:
			root.size = Vector2i(width, 1080)
			game_scene.mobile_table_layout = true
			game_scene._apply_mobile_table_layout()
			game_scene.menu_overlay.visible = false
			await process_frame
			for client in clients:
				game_scene.remote_enet_match = client
				if not await _check_view(client, mode, width):
					return
		_cleanup()
		await process_frame
	game_scene.remote_enet_match = prior_client
	game_scene.queue_free()
	await process_frame
	print("REMOTE_TRIO_VISUAL_SEATS_MARKERS_AND_SCORE_SHEET_PASS")
	quit(0)

func _check_create_controls(advertised: bool) -> bool:
	game_scene._show_remote_create_lobby_menu()
	var selector: OptionButton = game_scene.remote_room_match_mode_selector
	var ranked: OptionButton = game_scene.remote_room_game_type_selector
	if not _require(is_instance_valid(selector) and is_instance_valid(ranked), "Room format controls unavailable"):
		return false
	for pair in [[4, Schedule.STANDARD, "REMOTE_TRIO_STANDARD_MODE"], [5, Schedule.TURBO, "REMOTE_TRIO_TURBO_MODE"]]:
		var index := selector.get_item_index(int(pair[0]))
		if not _require((index >= 0) == advertised, "The trio UI must follow the actual negotiated server capability"):
			return false
		if not advertised:
			continue
		if not _require(selector.get_item_text(index) == game_scene.tr(pair[2]) and selector.get_item_text(index) != pair[2], "Missing trio localized label"):
			return false
		ranked.select(1)
		selector.select(index)
		selector.item_selected.emit(index)
		if not _require(game_scene._get_remote_selected_mode(selector) == pair[1] and ranked.selected == 0 and ranked.is_item_disabled(1), "Trio selection must lock the room to casual mode"):
			return false
		selector.select(0)
		selector.item_selected.emit(0)
		if not _require(not ranked.is_item_disabled(1), "Classic selection must restore Ranked"):
			return false
	return true

func _create_live_room(mode: String) -> bool:
	var db := "user://trio_visual_%s.json" % mode
	var matches := "user://trio_visual_%s_matches.json" % mode
	for path in [db, matches]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	server = Server.new()
	server.enable_trio_for_testing = true
	if server.start(PORT, "127.0.0.1", db, matches) != OK:
		return false
	for index in 3:
		var client := Client.new()
		client.enable_trio_for_testing = true
		root.add_child(client)
		clients.append(client)
		if not client.start_client("127.0.0.1", PORT, NAMES[index]):
			return false
	if not await _wait_until(func(): return clients.all(func(c): return c.is_directory_connected())):
		return false
	for index in 3:
		if not clients[index].update_account_profile(NAMES[index], index):
			return false
		if not await _wait_until(func(): return clients[index].account_avatar_index == index):
			return false
	if not clients[0].create_lobby("Trio visual probe", false, "", mode):
		return false
	if not await _wait_until(func(): return clients[0].client_seat_confirmed):
		return false
	for index in range(1, 3):
		if not clients[index].join_lobby(clients[0].current_room_id):
			return false
		if not await _wait_until(func(): return clients[index].client_seat_confirmed):
			return false
	for c in clients:
		if not c.set_ready(true):
			return false
	if not await _wait_until(func(): return clients[0].can_start_match()):
		return false
	if not clients[0].start_match():
		return false
	if not await _wait_until(func():
		for c in clients:
			if c.can_submit_first_turn_roll():
				c.submit_first_turn_roll()
		return clients.all(func(c): return c.is_first_turn_roll_complete()), 18.0):
		return false
	if not clients[0].start_first_real_round():
		return false
	return await _wait_until(func(): return clients.all(func(c): return c.get_test_table_snapshot().get("players", []).size() == 3))

func _check_view(client: Node, mode: String, width: int) -> bool:
	var snapshot: Dictionary = client.get_test_table_snapshot()
	var viewer: int = client.client_player_index
	var area: Rect2 = game_scene.get_viewport_rect()
	var center := area.get_center()
	var descriptions := "%s / width %d / viewer %d" % [mode, width, viewer]
	game_scene._refresh_network_main_players(snapshot, viewer, viewer)
	await process_frame
	var slots: Array[int] = [0, 1, 3]
	for relative in 3:
		var player := (viewer + relative) % 3
		var slot := slots[relative]
		var panel: Control = game_scene.player_panels[slot]
		var name_label: Label = game_scene.player_labels[slot]
		var avatar: TextureRect = game_scene.avatar_images[slot]
		if not _require(panel.visible and game_scene.avatar_badges[slot].visible, "Invisible occupied seat: " + descriptions):
			return false
		if not _require(name_label.text.ends_with(NAMES[player]) and avatar.texture != null and avatar.texture.resource_path == game_scene._get_avatar_texture_path_for_index(player), "Wrong name/avatar at slot %d: %s" % [slot, descriptions]):
			return false
		var panel_center := panel.get_global_rect().get_center()
		if relative == 0:
			if not _require(name_label.text.begins_with(game_scene.tr("PLAYER_TURN_PREFIX")) and panel_center.y > center.y, "Own/active seat must be below the center: " + descriptions):
				return false
		elif not _require(panel_center.y < center.y and (panel_center.x < center.x if relative == 1 else panel_center.x > center.x), "Opponents must occupy distinct upper corners: " + descriptions):
			return false
	if not _require(not game_scene.player_panels[2].visible and not game_scene.avatar_badges[2].visible, "Phantom center opponent: " + descriptions):
		return false
	if not _require(game_scene.bot_card_back_holders[0].visible and not game_scene.bot_card_back_holders[1].visible and game_scene.bot_card_back_holders[2].visible, "Opponent backs did not follow the visible seats: " + descriptions):
		return false

	var render_round: Dictionary = snapshot["round"].duplicate(true)
	render_round["state"] = Round.State.PLAYING
	for dealer in 3:
		var lead := (dealer + 1) % 3
		var render_snapshot := snapshot.duplicate(true)
		render_snapshot["dealer_index"] = dealer
		render_round["lead_player_index"] = lead
		game_scene._refresh_network_main_markers(render_snapshot, render_round, viewer)
		for entry in [[game_scene.dealer_marker, dealer], [game_scene.lead_marker, lead]]:
			var marker: Control = entry[0]
			var offset := posmod(int(entry[1]) - viewer, 3)
			var point := marker.get_global_rect().get_center()
			var expected_quadrant := point.y > center.y if offset == 0 else point.y < center.y and (point.x < center.x if offset == 1 else point.x > center.x)
			if not _require(marker.visible and expected_quadrant, "Dealer/lead did not rotate to its player: " + descriptions):
				return false

	var trick := {"played_by": [0, 1, 2], "played_cards": [
		{"suit": Card.Suit.CLUBS, "rank": Card.Rank.SIX},
		{"suit": Card.Suit.CLUBS, "rank": Card.Rank.SEVEN},
		{"suit": Card.Suit.CLUBS, "rank": Card.Rank.EIGHT}
	]}
	game_scene._refresh_network_main_trick(snapshot, viewer, trick)
	for slot in 4:
		if not _require(game_scene.trick_card_views[slot].visible == (slot != 2), "Wrong number of visible trick cards: " + descriptions):
			return false
	game_scene.is_score_sheet_visible = true
	game_scene._refresh_network_main_score_sheet(snapshot, snapshot["round"])
	var grid: Control = game_scene.score_sheet_grid
	if not _require(grid.get_child_count() == Schedule.round_count(mode) + 2, "Score sheet lost a deal or added a phantom deal: " + descriptions):
		return false
	for row in grid.get_children():
		if not _require(row.get_child_count() == 7, "Score sheet must have four information columns and three player groups: " + descriptions):
			return false
	var header := grid.get_child(0)
	for index in 3:
		var label: Label = header.get_child(index + 4).get_child(0).get_child(0)
		if not _require(label.text == NAMES[index], "Score sheet player headings do not match actual seats: " + descriptions):
			return false
	game_scene.is_score_sheet_visible = false
	return true

func _wait_until(predicate: Callable, timeout_seconds := 8.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(timeout_seconds * 1000)
	while Time.get_ticks_msec() < deadline:
		server.poll()
		if predicate.call():
			return true
		await process_frame
	return false

func _require(value: bool, message: String) -> bool:
	if not value:
		_fail(message)
	return value

func _fail(message: String) -> void:
	push_error(message)
	_cleanup()
	quit(1)

func _cleanup() -> void:
	for c in clients:
		c.stop()
		c.queue_free()
	clients.clear()
	if server != null:
		server.stop()
		server = null
