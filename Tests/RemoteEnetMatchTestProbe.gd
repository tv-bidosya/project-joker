extends SceneTree

const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
const RemoteMatch = preload("res://Scripts/core/RemoteEnetMatch.gd")
const Schedule = preload("res://Scripts/core/FourPlayerSchedule.gd")
const BotTurn = preload("res://Scripts/server/ServerBotTurn.gd")
const TEST_PORT := 28766
const TEST_ACCOUNT_DB_PATH := "user://remote_enet_accounts_test.json"

var server
var turbo := false
var extended := false
var expected_mode := Schedule.TEAMS
var test_port := TEST_PORT
var test_db_path := TEST_ACCOUNT_DB_PATH
var match_db_path := "user://remote_enet_matches_test.json"
var clients: Array[Node] = []


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	turbo = "--turbo" in OS.get_cmdline_user_args()
	extended = "--extended" in OS.get_cmdline_user_args()
	expected_mode = Schedule.EXTENDED if extended else (Schedule.TURBO if turbo else Schedule.TEAMS)
	if extended:
		test_port += 20
		test_db_path = "user://remote_enet_extended_accounts_test.json"
		match_db_path = "user://remote_enet_extended_matches_test.json"
		_assert_extended_schedule()
	if turbo:
		test_port += 10
		test_db_path = "user://remote_enet_turbo_accounts_test.json"
		match_db_path = "user://remote_enet_turbo_matches_test.json"
		_assert_turbo_schedule()
	_cleanup_account_database()
	server = Server.new()
	assert(server.start(test_port, "127.0.0.1", test_db_path, match_db_path) == OK)
	for player_index in Server.PLAYER_COUNT:
		var client = RemoteMatch.new()
		root.add_child(client)
		clients.append(client)
		assert(client.start_client("127.0.0.1", test_port, "Client %d" % (player_index + 1), "", 0))
	assert(await _wait_until(func(): return _all_directories_ready()), "Remote directory clients did not connect")
	for client in clients:
		assert(client.is_account_connected())
		assert(client.account_id.begins_with("PJ-"))
		assert(client.account_device_token.length() == 64)
		assert(client.account_recovery_code.length() == 39)
		assert((client.account_inventory.get("reactions", []) as Array).size() == 20)
		assert(int(client.account_next_reward.get("xp", 0)) == 500)

	var recovered_client = RemoteMatch.new()
	root.add_child(recovered_client)
	assert(recovered_client.start_client(
		"127.0.0.1",
		test_port,
		"Recovered",
		"",
		0,
		"",
		clients[0].account_id,
		clients[0].account_recovery_code
	))
	assert(await _wait_until(func(): return recovered_client.is_directory_connected()), "A second device did not recover the account")
	assert(recovered_client.account_id == clients[0].account_id)
	assert(recovered_client.account_device_token != clients[0].account_device_token)
	recovered_client.stop()
	recovered_client.queue_free()
	await process_frame

	var stale_client = RemoteMatch.new()
	root.add_child(stale_client)
	assert(stale_client.start_client("127.0.0.1", test_port, "Stale reconnect", "0123456789abcdef0123456789abcdef", 999999))
	assert(await _wait_until(func(): return stale_client.is_directory_connected()), "Stale reconnect client did not reach directory")
	assert(stale_client.saved_room_id == 0)
	assert(stale_client.session_token.is_empty())
	stale_client.stop()
	stale_client.queue_free()
	await process_frame
	assert(clients[0].create_lobby("Ranked validation", false, "", "classic", true, 2, "ranked"))
	assert(await _wait_until(func(): return clients[0].is_in_room()), "Ranked room creator did not enter the room")
	assert(clients[0].current_room_game_type == "ranked")
	assert(not clients[0].current_room_fill_empty_seats_with_bots, "Ranked rooms must reject starting bots")
	assert(not clients[0].can_start_match(), "A ranked room must require four human players")
	assert(clients[0].leave_lobby())
	assert(await _wait_until(func(): return not clients[0].is_in_room()), "Ranked validation room did not close")

	if turbo or extended:
		for client_index in clients.size():
			assert(clients[client_index].update_account_profile("Seat %d" % client_index, client_index))
		assert(await _wait_until(func(): return clients[3].account_avatar_index == 3 and clients[2].account_avatar_index == 2 and clients[1].account_avatar_index == 1 and clients[0].account_display_name == "Seat 0"))
	if extended:
		await _assert_extended_create_controls()
	assert(clients[0].create_lobby("Automated room", true, "secret", expected_mode, false, 2, "ranked" if turbo or extended else "casual"))
	assert(await _wait_until(func(): return clients[0].is_in_room()), "Creator did not enter the room")
	var room_id: int = clients[0].current_room_id
	assert(room_id > 0)
	if extended:
		var old_peer_id: int = clients[3].peer.get_unique_id()
		server._extended_capable_peers.erase(old_peer_id)
		assert(clients[3].join_lobby(room_id, "secret"))
		assert(await _wait_until(func(): return clients[3].status_text == clients[3].tr("REMOTE_EXTENDED_CLIENT_REQUIRED")), "A Turbo-only client must not join an Extended room")
		assert(not clients[3].is_in_room())
		assert(clients[3].request_lobby_list())
		assert(await _wait_until(func(): return server._extended_capable_peers.has(old_peer_id)))
	for client_index in range(1, clients.size()):
		assert(clients[client_index].join_lobby(room_id, "secret"))
	assert(await _wait_until(func(): return _all_clients_confirmed()), "RemoteEnetMatch clients did not finish the seat handshake")
	assert(clients[0].is_host())
	assert(clients[0].current_room_match_mode == expected_mode)
	if turbo or extended:
		assert(clients[0].current_room_game_type == "casual", "Alternate schedules are never ranked yet")
		if extended:
			assert(server._create_room_summaries(true, false).is_empty(), "Turbo-only clients must not see Extended rooms")
			assert(server._mode_capability_error(Schedule.EXTENDED, -1) == "extended_client_required")
			assert(clients[0].update_room_settings(Schedule.TURBO, false, 2, "casual"))
			assert(await _wait_until(func(): return clients[0].status_text == clients[0].tr("REMOTE_EXTENDED_FIXED")))
			assert(clients[0].current_room_match_mode == Schedule.EXTENDED)
		else:
			assert(server._create_room_summaries(false).is_empty(), "Older clients must not see Turbo rooms")
		_assert_seat_profiles()
	for client in clients:
		assert(client.set_ready(true))
	assert(await _wait_until(func(): return _all_clients_ready()), "RemoteEnetMatch clients did not become ready")
	assert(await _wait_until(func(): return clients[0].can_start_match()), "Owner did not receive the final ready state")
	assert(clients[0].start_match())
	assert(await _wait_until(func(): return _all_clients_have_first_turn_roll()), "RemoteEnetMatch clients did not enter the first-turn roll")
	clients[0].first_turn_roll_state.clear()
	assert(not clients[0].is_first_turn_roll_active())
	assert(clients[0].request_room_resync())
	assert(
		await _wait_until(func(): return clients[0].is_first_turn_roll_active()),
		"A client that missed the roll update must recover the room state through resync"
	)
	var saved_seats: Array[Dictionary] = clients[0].lobby_seats.duplicate(true)
	clients[0].lobby_seats[1]["reconnecting"] = true
	assert(clients[0].is_match_paused_for_reconnect())
	assert(
		clients[0].can_submit_first_turn_roll(),
		"A connected contender must be able to roll while another player is reconnecting"
	)
	clients[0].lobby_seats.assign(saved_seats)
	assert(await _complete_first_turn_roll(), "RemoteEnetMatch clients did not complete the first-turn roll")
	var first_player_index := int(clients[0].get_first_turn_roll_state().get("winner_player_index", -1))
	assert(first_player_index >= 0)
	assert(clients[0].start_first_real_round())
	assert(await _wait_until(func(): return _all_clients_have_safe_snapshots()), "RemoteEnetMatch clients did not reach the first round")
	assert(int(clients[0].get_test_table_snapshot().get("dealer_index", -1)) == posmod(first_player_index - 1, Server.PLAYER_COUNT))

	for client in clients:
		assert(client.client_seat_confirmed)
		assert(client.session_token.length() == 32)
		assert(client.saved_room_id == room_id)
		assert(client.client_private_hand_size == (7 if turbo else 1))
		assert(client.client_snapshot_is_safe)

	var active_client
	for client in clients:
		var round_data: Dictionary = client.get_test_table_snapshot().get("round", {})
		if int(round_data.get("current_player_index", -1)) == client.client_player_index:
			active_client = client
			break
	assert(active_client != null)
	var available_bids: Array[int] = active_client.get_available_test_bids()
	assert(not available_bids.is_empty())
	assert(active_client.submit_test_bid(available_bids[0]))
	assert(await _wait_until(func(): return int(server.get_room_debug_state(room_id).get("revision", 0)) == 1 and not active_client.client_command_in_flight), "Remote bid did not round-trip through the authoritative room")

	assert(await _wait_until(func(): return _all_clients_have_safe_snapshots()), "Clients did not receive the post-command snapshots")
	var disconnected_player_index := int(clients[0].get_test_table_snapshot().get("round", {}).get("current_player_index", -1))
	var disconnected_client_slot := -1
	for client_slot in clients.size():
		if clients[client_slot].client_player_index == disconnected_player_index:
			disconnected_client_slot = client_slot
			break
	assert(disconnected_client_slot >= 0)
	var observer_client = clients[0] if disconnected_client_slot != 0 else clients[1]
	var reconnect_token: String = clients[disconnected_client_slot].session_token
	var reconnect_account_id: String = clients[disconnected_client_slot].account_id
	var reconnect_recovery_code: String = clients[disconnected_client_slot].account_recovery_code
	clients[disconnected_client_slot].stop()
	clients[disconnected_client_slot].queue_free()
	clients[disconnected_client_slot] = null
	await process_frame
	assert(await _wait_until(func(): return disconnected_player_index in observer_client.get_reconnecting_player_indices()), "The room did not pause for the disconnected player")
	assert(observer_client.is_match_paused_for_reconnect())
	(server._rooms[room_id].get("reconnect_deadline_unix_by_player", {}) as Dictionary)[disconnected_player_index] = int(Time.get_unix_time_from_system()) - 1
	assert(await _wait_until(func(): return disconnected_player_index in observer_client.get_temporary_bot_player_indices(), 12.0), "A temporary bot did not take over after the reconnect grace period")
	assert(not observer_client.is_match_paused_for_reconnect())
	var reconnecting_client = RemoteMatch.new()
	root.add_child(reconnecting_client)
	clients[disconnected_client_slot] = reconnecting_client
	assert(reconnecting_client.start_client(
		"127.0.0.1",
		test_port,
		"Client %d reconnected" % (disconnected_player_index + 1),
		"",
		0,
		"",
		reconnect_account_id,
		reconnect_recovery_code
	))
	assert(await _wait_until(func(): return reconnecting_client.is_directory_connected()), "Reconnect client did not reach directory")
	assert(reconnecting_client.account_active_room_id == room_id)
	assert(reconnecting_client.saved_room_id == room_id)
	assert(reconnecting_client.join_lobby(room_id, ""), "Reconnect token should bypass the private-room password")
	assert(await _wait_until(func(): return reconnecting_client.client_snapshot_is_safe), "Reconnect client did not recover its private snapshot")
	assert(await _wait_until(func(): return disconnected_player_index not in observer_client.get_temporary_bot_player_indices()), "The temporary bot did not yield the seat back to the player")
	assert(reconnecting_client.current_room_id == room_id)
	assert(reconnecting_client.session_token == reconnect_token)
	assert(reconnecting_client.account_id == reconnect_account_id)
	assert(reconnecting_client.client_player_index == disconnected_player_index)

	var room: Dictionary = server._rooms[room_id]
	var match_host: LocalMatchHost = room.get("match_host")
	if turbo or extended:
		assert(await _wait_until(func(): return clients[0].lobby_seats[disconnected_player_index].get("connected", false)))
		_assert_seat_profiles()
		await _assert_mobile_seat_views()
		await _restart_alternate_server(room_id)
		room = server._rooms[room_id]
		match_host = room.get("match_host")
		_assert_seat_profiles()
		await _play_alternate_match(room, match_host)
	else:
		match_host.game.round_number = Server.TOTAL_ROUND_COUNT
		match_host.game.current_round.state = Round.State.FINISHED
		match_host.completed_round_history.clear()
		for completed_round_index in Server.TOTAL_ROUND_COUNT:
			match_host.completed_round_history.append({"round_number": completed_round_index + 1})
		server._broadcast_player_snapshots(room)
	assert(await _wait_until(func(): return clients[0].is_match_finished()), "Remote client did not recognize the final match snapshot")
	assert(await _wait_until(func(): return clients[0].account_xp >= Server.MATCH_BASE_XP), "Remote client did not apply the server XP result")
	assert(not clients[0].last_xp_award.is_empty())
	assert(clients[0].return_finished_match_to_lobby())
	assert(await _wait_until(func(): return _all_clients_returned_to_lobby()), "Remote clients did not reset after returning to the lobby")
	if turbo or extended:
		_assert_seat_profiles()
		assert(clients[0].current_room_match_mode == expected_mode)
		assert(clients[0].last_xp_award.get("rating_delta", 0) == 0)
	print("REMOTE_EXTENDED_37_DEALS_AND_SEATS_PASS" if extended else ("REMOTE_TURBO_23_DEALS_AND_SEATS_PASS" if turbo else "REMOTE_ENET_MATCH_TEST_PASS"))
	_cleanup()
	quit()


func _wait_until(predicate: Callable, timeout_seconds := 8.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(timeout_seconds * 1000.0)
	while Time.get_ticks_msec() < deadline:
		server.poll()
		if predicate.call():
			return true
		await process_frame
	return false


func _all_directories_ready() -> bool:
	for client in clients:
		if not client.is_directory_connected():
			return false
	return true


func _all_clients_confirmed() -> bool:
	for client in clients:
		if not client.client_seat_confirmed:
			return false
	return true


func _all_clients_ready() -> bool:
	for client in clients:
		if not client.client_ready:
			return false
	return true


func _all_clients_have_first_turn_roll() -> bool:
	for client in clients:
		if not client.is_first_turn_roll_active():
			return false
	return true


func _complete_first_turn_roll(timeout_seconds := 18.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(timeout_seconds * 1000.0)
	while Time.get_ticks_msec() < deadline:
		server.poll()
		var all_complete := true
		for client in clients:
			if client.can_submit_first_turn_roll():
				assert(client.submit_first_turn_roll())
			if not client.is_first_turn_roll_complete():
				all_complete = false
		if all_complete:
			return true
		await process_frame
	return false


func _all_clients_returned_to_lobby() -> bool:
	for client in clients:
		if client.lobby_round_started or client.client_snapshot_is_safe:
			return false
	return true


func _all_clients_have_safe_snapshots() -> bool:
	for client in clients:
		if not client.client_snapshot_is_safe:
			return false
	return true


func _cleanup() -> void:
	for client in clients:
		client.stop()
		client.queue_free()
	server.stop()
	_cleanup_account_database()


func _cleanup_account_database() -> void:
	for db_path in [test_db_path, match_db_path]:
		for suffix in ["", ".tmp", ".bak"]:
			var path: String = db_path + str(suffix)
			if FileAccess.file_exists(path):
				DirAccess.remove_absolute(ProjectSettings.globalize_path(path))

func _assert_turbo_schedule() -> void:
	var cards := [7, 8]
	cards.resize(23)
	for index in range(2, cards.size()):
		cards[index] = 9
	assert(Schedule.round_plan(Schedule.TURBO, 0).is_empty())
	assert(Schedule.round_plan(Schedule.TURBO, 24).is_empty())
	for number in range(1, 24):
		var plan := Schedule.round_plan(Schedule.TURBO, number)
		assert(plan["cards_per_player"] == cards[number - 1])
		var stage: int = Schedule.STAGES[0 if number <= 7 else 1 if number <= 11 else 2 if number <= 15 else 3 if number <= 19 else 4]
		assert(plan["round_type"] == stage)
		var trump: int = Round.TrumpSuit.NONE
		if number <= 2:
			trump = Round.TrumpSuit.RANDOM
		elif number <= 7:
			trump = Schedule.SUITS[number - 3]
		elif number <= 11:
			trump = Schedule.SUITS[number - 8]
		elif number >= 16:
			trump = Schedule.SUITS[(number - 16) % 4]
		assert(plan["trump"] == trump)
		assert(plan["deal_cards_immediately"] == (stage != Round.RoundType.DARK))
		assert(plan["uses_bids"] == (number <= 15))


func _assert_extended_schedule() -> void:
	var cards := [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 9, 9, 9, 8, 7, 6, 5, 4, 3, 2, 1]
	assert(Schedule.round_count(Schedule.EXTENDED) == 37)
	assert(Schedule.round_plan(Schedule.EXTENDED, 0).is_empty())
	assert(Schedule.round_plan(Schedule.EXTENDED, 38).is_empty())
	for number in range(1, 38):
		var plan := Schedule.round_plan(Schedule.EXTENDED, number)
		var stage: int = Schedule.STAGES[0 if number <= 21 else 1 if number <= 25 else 2 if number <= 29 else 3 if number <= 33 else 4]
		assert(plan["cards_per_player"] == (cards[number - 1] if number <= 21 else 9))
		assert(plan["round_type"] == stage)
		var trump: int = Round.TrumpSuit.NONE
		if number <= 8 or (number >= 14 and number <= 21):
			trump = Round.TrumpSuit.RANDOM
		elif number <= 13:
			trump = Schedule.SUITS[number - 9]
		elif number <= 25:
			trump = Schedule.SUITS[number - 22]
		elif number >= 30:
			trump = Schedule.SUITS[(number - 30) % 4]
		assert(plan["trump"] == trump)
		assert(plan["deal_cards_immediately"] == (stage != Round.RoundType.DARK))
		assert(plan["uses_bids"] == (number <= 29))
	assert(Schedule.stage_start(Schedule.EXTENDED, Round.RoundType.DARK) == 22)
	assert(Schedule.stage_start(Schedule.EXTENDED, Round.RoundType.MISERE) == 34)


func _assert_seat_profiles() -> void:
	for client in clients:
		var ids := {}
		assert(client.lobby_seats.size() == 4)
		for seat in client.lobby_seats:
			var index := int(seat["player_index"])
			assert(index >= 0 and index < 4 and not ids.has(index))
			ids[index] = true
			var account_slot := _client_slot_for_seat(index)
			assert(account_slot >= 0)
			assert(seat["account_id"] == clients[account_slot].account_id)
			assert(int(seat["avatar_index"]) == account_slot, "Avatar must follow its account and absolute seat")
			assert(seat["display_name"] == "Seat %d" % account_slot, "Name must follow its account and absolute seat")
			assert(int(seat["team_id"]) == -1, "Turbo is free-for-all")
			assert(bool(seat["is_host"]) == (index == 0))


func _client_slot_for_seat(seat: int) -> int:
	for index in clients.size():
		if clients[index].client_player_index == seat:
			return index
	return -1


func _assert_extended_create_controls() -> void:
	var scene: Variant = load("res://Scenes/main.tscn").instantiate()
	scene.persistent_settings_writes_enabled = false
	scene.session_save_path = "user://extended_create_controls_test.save"
	root.add_child(scene)
	await process_frame
	scene.set_process(false)
	var previous_client = scene.remote_enet_match
	scene.remote_enet_match = clients[0]
	for advertised in [false, true]:
		clients[0].server_supports_four_extended = advertised
		scene._show_remote_create_lobby_menu()
		var selector: OptionButton = scene.remote_room_match_mode_selector
		var extended_index := selector.get_item_index(3)
		assert((extended_index >= 0) == advertised, "Extended must require a compatible server")
		if advertised:
			assert(selector.get_item_text(extended_index) == scene.tr("REMOTE_EXTENDED_MODE"))
			assert(selector.get_item_text(extended_index) != "REMOTE_EXTENDED_MODE")
			var game_type: OptionButton = scene.remote_room_game_type_selector
			game_type.select(1)
			selector.select(extended_index)
			selector.item_selected.emit(extended_index)
			assert(game_type.selected == 0 and game_type.is_item_disabled(1), "Extended must clear and disable Ranked")
			selector.select(0)
			selector.item_selected.emit(0)
			assert(not game_type.is_item_disabled(1), "Returning to Classic must restore the Ranked option")
	scene.remote_enet_match = previous_client
	scene.queue_free()
	await process_frame


func _assert_mobile_seat_views() -> void:
	var scene: Variant = load("res://Scenes/main.tscn").instantiate()
	scene.persistent_settings_writes_enabled = false
	scene.session_save_path = "user://turbo_seat_view_test.save"
	root.add_child(scene)
	await process_frame
	scene.set_process(false)
	scene.mobile_table_layout = true
	scene._apply_mobile_table_layout()
	var previous_client = scene.remote_enet_match
	scene.remote_enet_table_presentation = true
	for client in clients:
		scene.remote_enet_match = client
		var snapshot: Dictionary = client.get_test_table_snapshot()
		var viewer: int = client.client_player_index
		scene._refresh_network_main_players(snapshot, viewer, viewer)
		assert(scene.player_labels[0].text.begins_with(scene.tr("PLAYER_TURN_PREFIX")), "The active player's indicator must follow its seat")
		var round_data: Dictionary = snapshot["round"].duplicate()
		round_data["state"] = Round.State.PLAYING
		round_data["lead_player_index"] = (int(snapshot["dealer_index"]) + 1) % 4
		scene._refresh_network_main_markers(snapshot, round_data, viewer)
		var dealer_slot := posmod(int(snapshot["dealer_index"]) - viewer, 4)
		var lead_slot := posmod(int(round_data["lead_player_index"]) - viewer, 4)
		_assert_mobile_marker(scene, scene.dealer_marker, dealer_slot)
		_assert_mobile_marker(scene, scene.lead_marker, lead_slot)
		for player_index in 4:
			var slot := posmod(player_index - viewer, 4)
			var account_slot := _client_slot_for_seat(player_index)
			assert(scene.player_labels[slot].text.ends_with("Seat %d" % account_slot))
			assert(scene.avatar_labels[slot].text == scene._get_avatar_symbol_for_index(account_slot))
			assert(scene.avatar_images[slot].texture != null, "Avatar must render at the corresponding relative seat")
		scene.is_score_sheet_visible = true
		scene._refresh_network_main_score_sheet(snapshot, snapshot["round"])
		assert(scene.score_sheet_grid.get_child_count() == Schedule.round_count(expected_mode) + 2, "Score sheet must show header, every deal, and totals")
	scene.remote_enet_match = previous_client
	scene.queue_free()
	await process_frame


func _play_alternate_match(room: Dictionary, match_host: LocalMatchHost) -> void:
	var expected_total := Schedule.round_count(expected_mode)
	for number in range(1, expected_total + 1):
		assert(match_host.game.round_number == number)
		var expected := Schedule.round_plan(expected_mode, number)
		assert(match_host.game.current_round.cards_per_player == int(expected["cards_per_player"]))
		assert(match_host.game.current_round.round_type == int(expected["round_type"]))
		if expected["trump"] != Round.TrumpSuit.RANDOM:
			assert(match_host.game.current_round.trump == int(expected["trump"]))
		var actions := 0
		while match_host.game.current_round.state != Round.State.FINISHED:
			var game := match_host.game
			var active := game.current_round.current_player_index if game.current_round.state == Round.State.BIDDING else (game.active_trick.current_player_index if game.active_trick != null else game.current_round.lead_player_index)
			var command: Variant = BotTurn.create_command(match_host, active, 0)
			assert(command != null)
			var actor = clients.filter(func(client): return client.client_player_index == active)[0]
			var target_revision := match_host.revision + 1
			if command.type == MatchCommand.Type.BID:
				assert(actor.submit_test_bid(int(command.payload["bid"])))
			elif command.payload["card_key"] == "joker":
				assert(actor.submit_test_joker_choice(int(command.payload["joker_mode"]), int(command.payload["declared_suit"])))
			else:
				assert(actor.submit_test_card(str(command.payload["card_key"])))
			assert(await _wait_until(func(): return match_host.revision == target_revision and not actor.client_command_in_flight), "Authoritative server must accept the action after reconnect")
			assert(await _wait_until(func(): return clients.all(func(client): return int(client.get_test_table_snapshot().get("revision", -1)) == target_revision)), "All four seats must receive the new revision")
			actions += 1
			assert(actions <= 40)
		assert(match_host.completed_round_history.size() == number)
		for client in clients:
			var snapshot: Dictionary = client.get_test_table_snapshot()
			assert(snapshot["total_round_count"] == expected_total)
			assert(snapshot["completed_rounds"].size() == number)
			assert(client.is_match_finished() == (number == expected_total))
		if number < expected_total:
			assert(server._start_next_round(room))
			assert(await _wait_until(func(): return clients.all(func(client): return int(client.get_test_table_snapshot().get("round_number", -1)) == number + 1)))
		assert(server._is_match_finished(room) == (number == expected_total))
	assert(not server._start_next_round(room), "An extra deal must not start")

func _assert_mobile_marker(scene: Node, marker: Control, relative_slot: int) -> void:
	assert(marker.visible)
	var viewport_size: Vector2 = scene.get_viewport().get_visible_rect().size
	var center := marker.get_global_rect().get_center()
	match relative_slot:
		0: assert(center.y > viewport_size.y / 2.0)
		1: assert(center.x < viewport_size.x / 3.0)
		2: assert(center.y < viewport_size.y / 3.0)
		3: assert(center.x > viewport_size.x * 2.0 / 3.0)


func _restart_alternate_server(room_id: int) -> void:
	var credentials: Array[Dictionary] = []
	var before: LocalMatchHost = server._rooms[room_id]["match_host"]
	var previous_game: String = JSON.stringify(before.create_persistence_snapshot()["game"])
	var revision := before.revision
	for client in clients:
		credentials.append({
			"seat": client.client_player_index, "token": client.session_token,
			"device": client.account_device_token, "account_id": client.account_id,
		})
	server.stop()
	for client in clients:
		client.stop()
	await process_frame
	server = Server.new()
	assert(server.start(test_port, "127.0.0.1", test_db_path, match_db_path) == OK)
	var restored: Dictionary = server._rooms.get(room_id, {})
	assert(not restored.is_empty() and restored["match_mode"] == expected_mode)
	var match_host: LocalMatchHost = restored["match_host"]
	assert(match_host.revision == revision)
	assert(JSON.stringify(match_host.create_persistence_snapshot()["game"]) == previous_game)
	for index in clients.size():
		var data := credentials[index]
		assert(clients[index].start_client("127.0.0.1", test_port, "Ignored local name", data["token"], room_id, data["device"], "", "", data["account_id"]))
	assert(await _wait_until(func(): return _all_directories_ready()))
	for client in clients:
		assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return _all_clients_confirmed() and _all_clients_have_safe_snapshots()))
	for index in clients.size():
		assert(clients[index].client_player_index == int(credentials[index]["seat"]))
		assert(clients[index].session_token == str(credentials[index]["token"]))
		assert(clients[index].current_room_match_mode == expected_mode)
