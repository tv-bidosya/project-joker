extends SceneTree

const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
const Client = preload("res://Scripts/core/RemoteEnetMatch.gd")
const Schedule = preload("res://Scripts/core/WidePlayerSchedule.gd")
const BotTurn = preload("res://Scripts/server/ServerBotTurn.gd")
var port := 28813
const ACCOUNT_DB := "user://remote_wide_accounts.json"
const MATCH_DB := "user://remote_wide_matches.json"
var server: WebSocketGameServer
var clients: Array[Node] = []
var mode := Schedule.FIVE_STANDARD
var count := 5

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	if "--probe-cli-on" in OS.get_cmdline_user_args() or "--probe-cli-off" in OS.get_cmdline_user_args():
		await _probe_external_cli("--probe-cli-on" in OS.get_cmdline_user_args())
		return
	assert(_verify_schedule())
	count = 6 if "--six" in OS.get_cmdline_user_args() else 5
	var turbo := "--turbo" in OS.get_cmdline_user_args()
	mode = (Schedule.SIX_TURBO if turbo else Schedule.SIX_STANDARD) if count == 6 else (Schedule.FIVE_TURBO if turbo else Schedule.FIVE_STANDARD)
	port += (2 if count == 6 else 0) + (1 if turbo else 0)
	for path in [ACCOUNT_DB, MATCH_DB]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	server = Server.new()
	server.enable_wide_for_testing = true
	assert(server.start(port, "127.0.0.1", ACCOUNT_DB, MATCH_DB) == OK)
	for index in count:
		clients.append(_new_client(index))
	var legacy := _new_client(count)
	assert(await _wait_until(func(): return legacy.is_directory_connected() and clients.all(func(c): return c.is_directory_connected())))
	assert(not legacy.server_supports_wide_rooms and not legacy.create_lobby("Should not create", false, "", mode))
	assert(clients.all(func(c): return c.server_supports_wide_rooms))
	assert(clients[0].create_lobby("Wide ENet match", false, "", mode, false, 1, "ranked"))
	assert(await _wait_until(func(): return clients[0].client_seat_confirmed))
	var room_id: int = clients[0].current_room_id
	for index in range(1, count):
		assert(clients[index].join_lobby(room_id))
		assert(await _wait_until(func(): return clients[index].client_seat_confirmed))
	assert(await _wait_until(func(): return clients[0].get_lobby_seats().all(func(seat): return seat.connected)))
	assert(legacy.lobbies.is_empty())
	assert(legacy.join_lobby(room_id))
	assert(await _wait_until(func(): return legacy.status_text.contains("wide_client_required")))
	assert(not legacy.is_in_room())
	assert(clients[0].update_room_settings("classic", false, 2))
	assert(await _wait_until(func(): return clients[0].status_text.contains("wide_fixed_at_creation")))
	assert(clients[0].current_room_match_mode == mode)
	assert(clients.all(func(c): return c.get_room_player_count() == count and c.current_room_match_mode == mode and c.current_room_game_type == "casual"))
	for index in count:
		assert(clients[index].client_player_index == index)
		assert(clients[index].set_ready(true))
	assert(await _wait_until(func(): return clients[0].can_start_match()))
	assert(clients[0].start_match())
	assert(await _wait_until(func(): return clients.all(func(c): return c.is_first_turn_roll_active())))
	assert(await _complete_first_turn_roll())
	assert(clients[0].start_first_real_round())
	assert(await _wait_until(func(): return clients.all(func(c): return c.client_snapshot_is_safe and c.get_test_table_snapshot().get("players", []).size() == count)))
	assert(await _verify_temporary_bot_and_return(room_id))
	assert(await _restart_alternate_server(room_id))
	var room: Dictionary = server._rooms[room_id]
	assert(await _play_alternate_match(room, room["match_host"]))
	assert(clients[0].return_finished_match_to_lobby())
	assert(await _wait_until(func(): return clients.all(func(c): return not c.lobby_round_started and c.get_lobby_seats().size() == count)))
	assert(await _verify_early_cancel_and_bot_fill(room))

	for c in clients:
		c.stop()
	legacy.stop()
	server.stop()
	print("REMOTE_WIDE_%s_%d_DEALS_PROTOCOL_PASS" % [mode, Schedule.round_count(mode)])
	quit()

func _new_client(index: int) -> Node:
	var client := Client.new()
	client.enable_wide_for_testing = index < count
	root.add_child(client)
	assert(client.start_client("127.0.0.1", port, "Wide %d" % index))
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
			assert(match_host.game.trump_card == null)
		else:
			assert(match_host.game.trump_card != null)
			assert(match_host.game.current_round.trump == Round.trump_from_card(match_host.game.trump_card))
			if count == 5 and int(expected["cards_per_player"]) == 7:
				assert(match_host.game.deck.cards_left() == 0)
				assert(match_host.game.players.all(func(p): return p.hand.size() == 7))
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
			assert(actions <= 50)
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
	server.enable_wide_for_testing = true
	assert(server.start(port, "127.0.0.1", ACCOUNT_DB, MATCH_DB) == OK)
	var restored: Dictionary = server._rooms.get(room_id, {})
	assert(not restored.is_empty() and restored["match_mode"] == mode)
	var match_host: LocalMatchHost = restored["match_host"]
	assert(match_host.revision == revision)
	assert(JSON.stringify(match_host.create_persistence_snapshot()["game"]) == previous_game)
	for index in clients.size():
		var data := credentials[index]
		assert(clients[index].start_client("127.0.0.1", port, "Ignored local name", data["token"], room_id, data["device"], "", "", data["account_id"]))
	assert(await _wait_until(func(): return clients.all(func(c): return c.is_directory_connected())))
	for client in clients:
		assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return clients.all(func(c): return c.client_seat_confirmed and c.client_snapshot_is_safe)))
	for index in clients.size():
		assert(clients[index].client_player_index == int(credentials[index]["seat"]))
		assert(clients[index].session_token == str(credentials[index]["token"]))
		assert(clients[index].current_room_match_mode == mode)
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
	var observer = clients[(seat + 1) % count]
	# The dice action already rules out an early vote for this seat.
	client.stop()
	assert(await _wait_until(func(): return seat in observer.get_reconnecting_player_indices()))
	assert(server._get_early_reconnect_decision(room).is_empty())
	room["reconnect_deadline_unix_by_player"][seat] = int(Time.get_unix_time_from_system()) - 1
	assert(await _wait_until(func(): return seat in observer.get_temporary_bot_player_indices()))
	assert(client.start_client("127.0.0.1", port, "Returning player", token, room_id, device, "", "", account))
	assert(await _wait_until(func(): return client.is_directory_connected()))
	assert(client.join_lobby(room_id))
	assert(await _wait_until(func(): return client.client_snapshot_is_safe and seat not in observer.get_temporary_bot_player_indices()))
	assert(client.client_player_index == seat and client.session_token == token and client.account_id == account)
	return true


func _probe_external_cli(expect_wide: bool) -> void:
	var client := Client.new()
	assert(not client.enable_wide_for_testing or OS.has_feature("wide_lan_test"))
	client.enable_wide_for_testing = true
	root.add_child(client)
	assert(client.start_client("127.0.0.1", port, "CLI smoke test"))
	var deadline := Time.get_ticks_msec() + 7000
	while not client.is_directory_connected() and Time.get_ticks_msec() < deadline:
		await process_frame
	assert(client.is_directory_connected())
	assert(client.server_supports_wide_rooms == expect_wide)
	if expect_wide:
		assert(client.create_lobby("CLI wide room", false, "", Schedule.FIVE_STANDARD))
		while not client.client_seat_confirmed and Time.get_ticks_msec() < deadline:
			await process_frame
		assert(client.client_seat_confirmed and client.get_lobby_seats().size() == count)
	else:
		assert(not client.create_lobby("Must not appear", false, "", Schedule.FIVE_STANDARD))
	client.stop()
	print("REMOTE_WIDE_EXTERNAL_CLI_%s_PASS" % ("ON" if expect_wide else "OFF"))
	quit()



func _verify_schedule() -> bool:
	for config in [[Schedule.FIVE_STANDARD, 31, 5, 6], [Schedule.FIVE_TURBO, 25, 5, 0], [Schedule.SIX_STANDARD, 30, 6, 5], [Schedule.SIX_TURBO, 25, 6, 0]]:
		var format: String = config[0]
		var total: int = config[1]
		var seats: int = config[2]
		var ramp: int = config[3]
		assert(Schedule.round_count(format) == total and Schedule.seats(format) == seats)
		for number in range(1, total + 1):
			var plan := Schedule.round_plan(format, number)
			assert(plan["cards_per_player"] == (number if number <= ramp else (7 if seats == 5 else 6)))
			if number <= ramp + 5:
				assert(plan["round_type"] == Round.RoundType.NORMAL)
				var trump := int(Schedule.SUITS[number - ramp - 1]) if number > ramp and seats == 6 else Round.TrumpSuit.RANDOM
				assert(plan["trump"] == trump)
			else:
				var special := number - ramp - 6
				var stage := floori(float(special) / 5.0)
				assert(plan["round_type"] == [Round.RoundType.DARK, Round.RoundType.NO_TRUMP, Round.RoundType.GOLDEN, Round.RoundType.MISERE][stage])
				assert(plan["trump"] == (Round.TrumpSuit.NONE if stage == 1 else Schedule.SUITS[special % 5]))
		assert(Schedule.round_plan(format, total + 1).is_empty())
	return true


func _verify_early_cancel_and_bot_fill(room: Dictionary) -> bool:
	for client in clients:
		assert(client.set_ready(true))
	assert(await _wait_until(func(): return clients[0].can_start_match()))
	assert(clients[0].start_match())
	assert(await _wait_until(func(): return clients.all(func(c): return c.is_first_turn_roll_active())))
	var completed := server._completed_matches.size()
	var other = clients[1]
	var prior_xp: int = other.account_xp
	var prior_rating: int = other.account_rating
	clients[0].stop()
	assert(await _wait_until(func(): return room["reconnecting_since_msec"].has(0)))
	assert(server._get_early_reconnect_decision(room).is_empty())
	room["reconnect_deadline_unix_by_player"][0] = int(Time.get_unix_time_from_system()) + server._get_reconnect_grace_seconds(room) - 300
	assert(await _wait_until(func(): return int(other.early_reconnect_decision.get("required_votes", 0)) == count - 1))
	for vote_index in range(1, count):
		assert(clients[vote_index].submit_early_reconnect_vote("cancel"))
		if vote_index < count - 1:
			assert(await _wait_until(func(): return int(other.early_reconnect_decision.get("cancel_votes", 0)) == vote_index))
			assert(room["round_started"])
	assert(await _wait_until(func(): return other.early_match_cancelled and not other.lobby_round_started))
	assert(other.is_host() and other.account_xp == prior_xp and other.account_rating == prior_rating)
	assert(server._completed_matches.size() == completed)
	assert(other.update_room_settings(mode, true, 2, "ranked"))
	assert(await _wait_until(func(): return other.current_room_fill_empty_seats_with_bots))
	for index in range(1, count):
		assert(clients[index].set_ready(true))
	assert(await _wait_until(func(): return other.can_start_match()))
	assert(other.start_match())
	assert(await _wait_until(func(): return other.is_first_turn_roll_active()))
	assert(room["bot_players"].size() == 1 and room["bot_players"].has(0))
	assert(other.get_lobby_seats().size() == count and other.current_room_game_type == "casual")
	return true
