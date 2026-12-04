extends SceneTree

const Server := preload("res://Scripts/server/WebSocketGameServer.gd")
const Client := preload("res://Scripts/core/RemoteEnetMatch.gd")
const Schedule := preload("res://Scripts/core/WidePlayerSchedule.gd")
const PORT := 28865
const NAMES := ["Andrii West Corner", "Marta Midnight Workshop", "Danylo Dealer Seat", "Kateryna Golden Sparrow", "Oleksandr Sixth Tower", "Iryna Red Clover Tavern"]
var seats := 5
var server: WebSocketGameServer
var game_scene: Variant
var clients: Array[Node] = []

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	game_scene = load("res://Scenes/main.tscn").instantiate()
	game_scene.persistent_settings_writes_enabled = false
	game_scene.session_save_path = "user://remote_wide_visual_scene_test.save"
	root.add_child(game_scene)
	await process_frame
	game_scene.set_process(false)
	var prior_client = game_scene.remote_enet_match
	game_scene.remote_enet_table_presentation = true
	if not _check_create_controls(false):
		return
	for mode in [Schedule.FIVE_STANDARD, Schedule.FIVE_TURBO, Schedule.SIX_STANDARD, Schedule.SIX_TURBO]:
		seats = Schedule.seats(mode)
		if not await _create_live_room(mode):
			_fail("Could not create the wide test room: " + mode)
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
	print("REMOTE_WIDE_VISUAL_SEATS_MARKERS_AND_SCORE_SHEET_PASS")
	quit(0)

func _check_create_controls(advertised: bool) -> bool:
	game_scene._show_remote_create_lobby_menu()
	var selector: OptionButton = game_scene.remote_room_match_mode_selector
	var ranked: OptionButton = game_scene.remote_room_game_type_selector
	if not _require(is_instance_valid(selector) and is_instance_valid(ranked), "Room format controls unavailable"):
		return false
	for pair in [[8, Schedule.FIVE_STANDARD], [9, Schedule.FIVE_TURBO], [10, Schedule.SIX_STANDARD], [11, Schedule.SIX_TURBO]]:
		var index := selector.get_item_index(int(pair[0]))
		if not _require((index >= 0) == advertised, "The wide UI must follow the actual negotiated server capability"):
			return false
		if not advertised:
			continue
		if not _require(not selector.get_item_text(index).is_empty() and not selector.get_item_text(index).begins_with("REMOTE_"), "Missing localized wide-mode label"):
			return false
		ranked.select(1)
		selector.select(index)
		selector.item_selected.emit(index)
		if not _require(game_scene._get_remote_selected_mode(selector) == pair[1] and ranked.selected == 0 and ranked.is_item_disabled(1), "Wide selection must lock the room to casual mode"):
			return false
		selector.select(0)
		selector.item_selected.emit(0)
		if not _require(not ranked.is_item_disabled(1), "Classic selection must restore Ranked"):
			return false
	return true

func _create_live_room(mode: String) -> bool:
	var db := "user://wide_visual_%s.json" % mode
	var matches := "user://wide_visual_%s_matches.json" % mode
	for path in [db, matches]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	server = Server.new()
	server.enable_wide_for_testing = true
	if server.start(PORT, "127.0.0.1", db, matches) != OK:
		return false
	for index in seats:
		var client := Client.new()
		client.enable_wide_for_testing = true
		root.add_child(client)
		clients.append(client)
		if not client.start_client("127.0.0.1", PORT, NAMES[index]):
			return false
	if not await _wait_until(func(): return clients.all(func(c): return c.is_directory_connected())):
		return false
	for index in seats:
		if not clients[index].update_account_profile(NAMES[index], index % 4):
			return false
		if not await _wait_until(func(): return clients[index].account_avatar_index == index % 4):
			return false
	if not clients[0].create_lobby("Wide visual probe", false, "", mode):
		return false
	if not await _wait_until(func(): return clients[0].client_seat_confirmed):
		return false
	for index in range(1, seats):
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
	return await _wait_until(func(): return clients.all(func(c): return c.get_test_table_snapshot().get("players", []).size() == seats))

func _check_view(client: Node, mode: String, width: int) -> bool:
	var snapshot: Dictionary = client.get_test_table_snapshot()
	var viewer: int = client.client_player_index
	var area: Rect2 = game_scene.get_viewport_rect()
	var center := area.get_center()
	var descriptions := "%s / width %d / viewer %d" % [mode, width, viewer]
	game_scene._refresh_network_main_players(snapshot, viewer, viewer)
	await process_frame
	var slots: Array = [0, 1, 2, 4, 5] if seats == 5 else [0, 1, 2, 3, 4, 5]
	var centers: Dictionary = {}
	var rectangles: Array[Rect2] = []
	for relative in seats:
		var player := (viewer + relative) % seats
		var slot: int = slots[relative]
		var panel: Control = game_scene.player_panels[slot]
		var name_label: Label = game_scene.player_labels[slot]
		var avatar: TextureRect = game_scene.avatar_images[slot]
		var bounds := panel.get_global_rect()
		if not _require(panel.visible and game_scene.avatar_badges[slot].visible and area.grow(0.6).encloses(bounds), "Occupied seat hidden or out of view: slot %d %s" % [slot, descriptions]):
			return false
		if not _require(name_label.text.ends_with(NAMES[player].left(20)) and avatar.texture != null and avatar.texture.resource_path == game_scene._get_avatar_texture_path_for_index(player % 4), "Wrong name/avatar at slot %d: %s" % [slot, descriptions]):
			return false
		for earlier in rectangles:
			if not _require(not bounds.intersects(earlier), "Player panels overlap: slot %d %s" % [slot, descriptions]):
				return false
		rectangles.append(bounds)
		var panel_center := bounds.get_center()
		centers[slot] = panel_center
		if slot == 0:
			if not _require(name_label.text.begins_with(game_scene.tr("PLAYER_TURN_PREFIX")) and panel_center.y > center.y, "Own/active seat must be below the center: " + descriptions):
				return false
		elif slot in [1, 2] and not _require(panel_center.x < center.x, "Left opponent crossed table center: " + descriptions):
			return false
		elif slot in [4, 5] and not _require(panel_center.x > center.x, "Right opponent crossed table center: " + descriptions):
			return false
		elif slot == 3 and not _require(panel_center.y < center.y, "Top opponent must be above the table center: " + descriptions):
			return false
	for slot in 6:
		if not _require(game_scene.player_panels[slot].visible == slots.has(slot) and game_scene.avatar_badges[slot].visible == slots.has(slot), "Phantom or missing player at slot %d: %s" % [slot, descriptions]):
			return false
		if slot > 0 and not _require(game_scene.bot_card_back_holders[slot - 1].visible == slots.has(slot), "Opponent cards not on their seat %d: %s" % [slot, descriptions]):
			return false
	if not _require(centers[2].y < centers[1].y and centers[4].y < centers[5].y, "Upper and lower sides collapsed: " + descriptions):
		return false

	var render_round: Dictionary = snapshot["round"].duplicate(true)
	render_round["state"] = Round.State.PLAYING
	for dealer in seats:
		var lead := (dealer + 1) % seats
		var render_snapshot := snapshot.duplicate(true)
		render_snapshot["dealer_index"] = dealer
		render_round["lead_player_index"] = lead
		game_scene._refresh_network_main_markers(render_snapshot, render_round, viewer)
		for entry in [[game_scene.dealer_marker, dealer], [game_scene.lead_marker, lead]]:
			var marker: Control = entry[0]
			var offset := posmod(int(entry[1]) - viewer, seats)
			var expected_slot: int = slots[offset]
			var point := marker.get_global_rect().get_center()
			var expected_center: Vector2 = centers[expected_slot]
			var correct_side := point.y > center.y if expected_slot == 0 else (point.x < center.x if expected_slot in [1, 2] else (point.x > center.x if expected_slot in [4, 5] else point.y < center.y))
			if not _require(marker.visible and area.encloses(marker.get_global_rect()) and correct_side and absf(point.y - expected_center.y) <= 200.0, "Dealer/lead did not rotate to slot %d: %s" % [expected_slot, descriptions]):
				return false

	var trick := {"played_by": [], "played_cards": []}
	for player in seats:
		trick["played_by"].append(player)
		trick["played_cards"].append({"suit": Card.Suit.CLUBS, "rank": Card.Rank.SIX + player})
	game_scene._refresh_network_main_trick(snapshot, viewer, trick)
	for slot in 6:
		if not _require(game_scene.trick_card_views[slot].visible == slots.has(slot), "Wrong visible trick card at slot %d: %s" % [slot, descriptions]):
			return false
	game_scene.is_score_sheet_visible = true
	game_scene._refresh_network_main_score_sheet(snapshot, snapshot["round"])
	var grid: Control = game_scene.score_sheet_grid
	if not _require(grid.get_child_count() == Schedule.round_count(mode) + 2, "Score sheet lost a deal or added a phantom deal: " + descriptions):
		return false
	for row in grid.get_children():
		if not _require(row.get_child_count() == 4 + seats, "Score sheet must have four info columns and exactly %d player groups: %s" % [seats, descriptions]):
			return false
	var header := grid.get_child(0)
	for index in seats:
		var label: Label = header.get_child(index + 4).get_child(0).get_child(0)
		if not _require(label.text == NAMES[index].left(20), "Score sheet headings do not match actual seats: " + descriptions):
			return false
	var scroll: ScrollContainer = game_scene.score_sheet_scroll
	if not _require(scroll.horizontal_scroll_mode == ScrollContainer.SCROLL_MODE_AUTO, "Wide score sheet horizontal scrolling is unavailable: " + descriptions):
		return false
	await process_frame
	await process_frame
	var bar := scroll.get_h_scroll_bar()
	var last := header.get_child(header.get_child_count() - 1) as Control
	if last.get_global_rect().end.x > scroll.get_global_rect().end.x + 2.0:
		var max_scroll := bar.max_value - bar.page
		if not _require(max_scroll > 0.0, "Clipped score columns have no scroll range: " + descriptions):
			return false
		scroll.scroll_horizontal = int(ceilf(max_scroll))
		await process_frame
		await process_frame
		if not _require(scroll.scroll_horizontal > 0 and last.get_global_rect().end.x <= scroll.get_global_rect().end.x + 3.0, "Last score column is still clipped after scrolling: " + descriptions):
			return false
	scroll.scroll_horizontal = 0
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
