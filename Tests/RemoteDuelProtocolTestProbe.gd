extends SceneTree

const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
const Client = preload("res://Scripts/core/RemoteEnetMatch.gd")
const Schedule = preload("res://Scripts/core/TwoPlayerSchedule.gd")
const BotTurn = preload("res://Scripts/server/ServerBotTurn.gd")
const PORT := 28812
const ACCOUNT_DB := "user://remote_duel_accounts.json"
const MATCH_DB := "user://remote_duel_matches.json"
var server: WebSocketGameServer
var clients: Array[Node] = []
var mode := Schedule.STANDARD

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	if "--probe-cli-on" in OS.get_cmdline_user_args() or "--probe-cli-off" in OS.get_cmdline_user_args():
		await _probe_external_cli("--probe-cli-on" in OS.get_cmdline_user_args())
		return
	assert(_verify_schedule())
	if "--turbo" in OS.get_cmdline_user_args():
		mode = Schedule.TURBO
	for path in [ACCOUNT_DB, MATCH_DB]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	server = Server.new()
	server.enable_duel_for_testing = true
	assert(server.start(PORT, "127.0.0.1", ACCOUNT_DB, MATCH_DB) == OK)
	for index in 2:
		clients.append(_new_client(index))
	var legacy := _new_client(2)
	assert(await _wait_until(func(): return legacy.is_directory_connected() and clients.all(func(c): return c.is_directory_connected())))
	assert(not legacy.server_supports_duel_rooms and not legacy.create_lobby("Should not create", false, "", mode))
	assert(clients.all(func(c): return c.server_supports_duel_rooms))
	assert(clients[0].create_lobby("Two players", false, "", mode, false, 1, "ranked"))
	assert(await _wait_until(func(): return clients[0].client_seat_confirmed))
	var room_id: int = clients[0].current_room_id
	for index in range(1, 2):
		assert(clients[index].join_lobby(room_id))
		assert(await _wait_until(func(): return clients[index].client_seat_confirmed))
	assert(await _wait_until(func(): return clients[0].get_lobby_seats().all(func(seat): return seat.connected)))
	assert(legacy.lobbies.is_empty())
	assert(legacy.join_lobby(room_id))
	assert(await _wait_until(func(): return legacy.status_text.contains("duel_client_required")))
	assert(not legacy.is_in_room())
	assert(clients[0].update_room_settings("classic", false, 2))
	assert(await _wait_until(func(): return clients[0].status_text.contains("duel_fixed_at_creation")))
	assert(clients[0].current_room_match_mode == mode)
	assert(clients.all(func(c): return c.get_room_player_count() == 2 and c.current_room_match_mode == mode and c.current_room_game_type == "casual"))
	for index in 2:
		assert(clients[index].client_player_index == index)
		assert(clients[index].set_ready(true))
	assert(await _wait_until(func(): return clients[0].can_start_match()))
	assert(clients[0].start_match())
	assert(await _wait_until(func(): return clients.all(func(c): return c.is_first_turn_roll_active())))
	assert(await _verify_no_unilateral_cancel(room_id))
	assert(await _complete_first_turn_roll())
	assert(clients[0].start_first_real_round())
	assert(await _wait_until(func(): return clients.all(func(c): return c.client_snapshot_is_safe and c.get_test_table_snapshot().get("players", []).size() == 2)))
	assert(await _verify_temporary_bot_and_return(room_id))
	assert(await _restart_alternate_server(room_id))
	var room: Dictionary = server._rooms[room_id]
	assert(await _play_alternate_match(room, room["match_host"]))
	assert(clients[0].return_finished_match_to_lobby())
	assert(await _wait_until(func(): return clients.all(func(c): return not c.lobby_round_started and c.get_lobby_seats().size() == 2)))

	assert(await _verify_bot_completion(room))
	for c in clients:
		c.stop()
	legacy.stop()
	server.stop()
	print("REMOTE_DUEL_%d_DEALS_PROTOCOL_PASS" % Schedule.round_count(mode))
	quit()

func _new_client(index: int) -> Node:
	var client := Client.new()
	client.enable_duel_for_testing = index < 2
	root.add_child(client)
	assert(client.start_client("127.0.0.1", PORT, "Duel %d" % index))
	return client

func _wait_until(predicate: Callable, timeout_seconds := 8.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(timeout_seconds * 1000.0)
	while Time.get_ticks_msec() < deadline:
		server.poll()
		if predicate.call():
			return true
		await process_frame
	return false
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

func _play_alternate_match(room: Dictionary, match_host: LocalMatchHost) -> bool:
	var expected_total := Schedule.round_count(mode)
	for number in range(1, expected_total + 1):
		assert(match_host.game.round_number == number)
		var expected := Schedule.round_plan(mode, number)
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
			assert(await _wait_until(func(): return clients.all(func(client): return int(client.get_test_table_snapshot().get("revision", -1)) == target_revision)), "Both seats must receive the new revision")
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
	return true
func _restart_alternate_server(room_id: int) -> bool:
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
	server.enable_duel_for_testing = true
	assert(server.start(PORT, "127.0.0.1", ACCOUNT_DB, MATCH_DB) == OK)
	var restored: Dictionary = server._rooms.get(room_id, {})
	assert(not restored.is_empty() and restored["match_mode"] == mode)
	var match_host: LocalMatchHost = restored["match_host"]
	assert(match_host.revision == revision)
	assert(JSON.stringify(match_host.create_persistence_snapshot()["game"]) == previous_game)
	for index in clients.size():
		var data := credentials[index]
		assert(clients[index].start_client("127.0.0.1", PORT, "Ignored local name", data["token"], room_id, data["device"], "", "", data["account_id"]))
	assert(await _wait_until(func(): return clients.all(func(c): return c.is_directory_connected())))
	for client in clients:
		assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return clients.all(func(c): return c.client_seat_confirmed and c.client_snapshot_is_safe)))
	for index in clients.size():
		assert(clients[index].client_player_index == int(credentials[index]["seat"]))
		assert(clients[index].session_token == str(credentials[index]["token"]))
		assert(clients[index].current_room_match_mode == mode)
	return true


func _verify_bot_completion(room: Dictionary) -> bool:
	var owner = clients[0]
	var guest = clients[1]
	guest.stop()
	assert(await _wait_until(func(): return not room["session_token_by_player"].has(1)))
	assert(owner.update_room_settings(mode, true, 2, "ranked"))
	assert(await _wait_until(func(): return owner.current_room_fill_empty_seats_with_bots))
	assert(owner.current_room_game_type == "casual")
	assert(owner.set_ready(true))
	assert(await _wait_until(func(): return owner.can_start_match()))
	assert(owner.start_match())
	assert(await _wait_until(func(): return owner.is_first_turn_roll_active()))
	assert(room["bot_players"].size() == 1 and room["bot_players"].has(1))
	assert((room["first_turn_roll_submitted"] as Array)[1])
	assert(owner.get_lobby_seats().size() == 2)
	return true


func _verify_temporary_bot_and_return(room_id: int) -> bool:
	var room: Dictionary = server._rooms[room_id]
	var host: LocalMatchHost = room["match_host"]
	var seat := host.game.current_round.current_player_index
	var client = clients[seat]
	assert(client.client_player_index == seat)
	var token: String = client.session_token
	var device: String = client.account_device_token
	var account: String = client.account_id
	var observer = clients[(seat + 1) % 2]
	# The dice action already rules out an early vote for this seat.
	client.stop()
	assert(await _wait_until(func(): return seat in observer.get_reconnecting_player_indices()))
	assert(server._get_early_reconnect_decision(room).is_empty())
	room["reconnect_deadline_unix_by_player"][seat] = int(Time.get_unix_time_from_system()) - 1
	assert(await _wait_until(func(): return seat in observer.get_temporary_bot_player_indices()))
	assert(client.start_client("127.0.0.1", PORT, "Returning player", token, room_id, device, "", "", account))
	assert(await _wait_until(func(): return client.is_directory_connected()))
	assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return client.client_snapshot_is_safe and seat not in observer.get_temporary_bot_player_indices()))
	assert(client.client_player_index == seat and client.session_token == token and client.account_id == account)
	return true


func _probe_external_cli(expect_duel: bool) -> void:
	var client := Client.new()
	assert(not client.enable_duel_for_testing or OS.has_feature("duel_lan_test"))
	client.enable_duel_for_testing = true
	root.add_child(client)
	assert(client.start_client("127.0.0.1", PORT, "CLI smoke test"))
	var deadline := Time.get_ticks_msec() + 7000
	while not client.is_directory_connected() and Time.get_ticks_msec() < deadline:
		await process_frame
	assert(client.is_directory_connected())
	assert(client.server_supports_duel_rooms == expect_duel)
	if expect_duel:
		assert(client.create_lobby("CLI duel room", false, "", Schedule.STANDARD))
		while not client.client_seat_confirmed and Time.get_ticks_msec() < deadline:
			await process_frame
		assert(client.client_seat_confirmed and client.get_lobby_seats().size() == 2)
	else:
		assert(not client.create_lobby("Must not appear", false, "", Schedule.STANDARD))
	client.stop()
	print("REMOTE_DUEL_EXTERNAL_CLI_%s_PASS" % ("ON" if expect_duel else "OFF"))
	quit()


func _verify_schedule() -> bool:
	for format in [Schedule.STANDARD, Schedule.TURBO]:
		var full_deals := 5 if format == Schedule.STANDARD else 4
		var first_size := 1 if format == Schedule.STANDARD else 10
		var normal_count := 18 - first_size + full_deals
		var total := 38 if format == Schedule.STANDARD else 28
		assert(Schedule.round_count(format) == total)
		for number in range(1, total + 1):
			var plan := Schedule.round_plan(format, number)
			var offset := number - 1
			assert(plan["cards_per_player"] == mini(18, offset + first_size))
			if number <= normal_count:
				assert(plan["round_type"] == Round.RoundType.NORMAL)
				assert(plan["trump"] == (Round.TrumpSuit.RANDOM if number <= 18 - first_size else Schedule.SUITS[offset - (18 - first_size)]))
			else:
				var stage := floori(float(offset - normal_count) / 4.0)
				var suit := (offset - normal_count) % 4
				assert(plan["round_type"] == [Round.RoundType.DARK, Round.RoundType.NO_TRUMP, Round.RoundType.GOLDEN, Round.RoundType.MISERE][stage])
				assert(plan["trump"] == (Round.TrumpSuit.NONE if stage == 1 else Schedule.SUITS[suit]))
		assert(Schedule.round_plan(format, total + 1).is_empty())
	return true


func _verify_no_unilateral_cancel(room_id: int) -> bool:
	var room: Dictionary = server._rooms[room_id]
	var client = clients[1]
	var observer = clients[0]
	var token: String = client.session_token
	var device: String = client.account_device_token
	var account: String = client.account_id
	assert(not room["early_acted_players"].has(1))
	client.stop()
	assert(await _wait_until(func(): return room["reconnecting_since_msec"].has(1)))
	room["reconnect_deadline_unix_by_player"][1] = int(Time.get_unix_time_from_system()) + server._get_reconnect_grace_seconds(room) - 300
	assert(server._get_early_reconnect_decision(room).is_empty())
	assert(not observer.submit_early_reconnect_vote("cancel"))
	assert(room["round_started"])
	assert(await _wait_until(func(): return room["temporary_bot_players"].has(1)))
	assert(client.start_client("127.0.0.1", PORT, "Returning before roll", token, room_id, device, "", "", account))
	assert(await _wait_until(func(): return client.is_directory_connected()))
	assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return client.client_seat_confirmed and not room["temporary_bot_players"].has(1)))
	assert(client.client_player_index == 1 and client.session_token == token)
	return true
