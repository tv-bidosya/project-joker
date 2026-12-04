extends SceneTree

const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
const Client = preload("res://Scripts/core/RemoteEnetMatch.gd")
const Duel = preload("res://Scripts/core/TwoPlayerSchedule.gd")
const Trio = preload("res://Scripts/core/ThreePlayerSchedule.gd")
const Wide = preload("res://Scripts/core/WidePlayerSchedule.gd")
const Bot = preload("res://Scripts/server/ServerBotTurn.gd")
const PORT := 28919

var server: WebSocketGameServer
var sessions: Array[Dictionary] = []
var action_count := 0
var started_at := 0
var same_frame_disconnects := false

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	started_at = Time.get_ticks_msec()
	same_frame_disconnects = "--same-frame-disconnects" in OS.get_cmdline_user_args()
	var db_suffix := str(OS.get_process_id())
	var account_path := "user://mixed_room_accounts_%s.json" % db_suffix
	var match_path := "user://mixed_room_matches_%s.json" % db_suffix
	server = Server.new()
	server.enable_duel_for_testing = true
	server.enable_trio_for_testing = true
	server.enable_wide_for_testing = true
	assert(server.start(PORT, "127.0.0.1", account_path, match_path) == OK)
	for config in [[Duel.STANDARD, 2], [Trio.TURBO, 3], [Wide.FIVE_STANDARD, 5], [Wide.SIX_TURBO, 6]]:
		var seats: Array[Node] = []
		for slot in int(config[1]):
			var player := Client.new()
			player.enable_duel_for_testing = true
			player.enable_trio_for_testing = true
			player.enable_wide_for_testing = true
			root.add_child(player)
			seats.append(player)
			assert(player.start_client("127.0.0.1", PORT, _seat_name(sessions.size(), slot)))
		sessions.append({"clients": seats, "mode": config[0], "id": -1})
	assert(await _wait_until(func(): return _all_clients(func(c): return c.is_directory_connected())))
	# Send each owner create request in the same frame.
	for index in sessions.size():
		var session := sessions[index]
		assert(session["clients"][0].create_lobby("Mixed room %d" % index, true, "room%dkey" % index, session["mode"]))
	assert(await _wait_until(func(): return sessions.all(func(s): return s.clients[0].client_seat_confirmed)))
	for index in sessions.size():
		var session := sessions[index]
		session["id"] = session.clients[0].current_room_id
		for seat in range(1, session.clients.size()):
			assert(session.clients[seat].join_lobby(session.id, "room%dkey" % index))
	assert(await _wait_until(func(): return _all_clients(func(c): return c.client_seat_confirmed)))
	assert(server._rooms.size() == 4)
	for session in sessions:
		for c in session.clients:
			assert(c.set_ready(true))
	assert(await _wait_until(func(): return sessions.all(func(s): return s.clients[0].can_start_match())))
	for session in sessions:
		assert(session.clients[0].start_match())
	assert(await _wait_until(func(): return _all_clients(func(c): return c.is_first_turn_roll_active())))
	assert(await _wait_until(_progress_rolls, 25.0))
	for index in sessions.size():
		var host: LocalMatchHost = _room(index)["match_host"]
		# Other rooms can need a dice tiebreaker after this room auto-started.
		if host.game.round_number == 0:
			assert(sessions[index].clients[0].start_first_real_round())
	assert(await _wait_until(func(): return _all_clients(func(c): return c.client_snapshot_is_safe)))
	assert(_check_isolation())
	# Advance one room at a time, while all others receive no new revision.
	for index in sessions.size():
		assert(await _tick_actions([index]))
		assert(_check_isolation())
	# Pause the two larger rooms at once and continue accepting gameplay in 2/3.
	var reconnect_data: Array[Dictionary] = []
	for index in [2, 3]:
		var session := sessions[index]
		var c = session.clients.back()
		reconnect_data.append({
			"session": index, "client": c, "seat": c.client_player_index,
			"token": c.session_token, "account": c.account_id, "device": c.account_device_token
		})
		c.stop()
		if not same_frame_disconnects:
			assert(await _wait_until(func(): return session.clients[0].is_match_paused_for_reconnect()))
	assert(await _wait_until(func(): return sessions[2].clients[0].is_match_paused_for_reconnect() and sessions[3].clients[0].is_match_paused_for_reconnect()))
	assert(not sessions[0].clients[0].is_match_paused_for_reconnect() and not sessions[1].clients[0].is_match_paused_for_reconnect())
	for _step in 3:
		assert(await _tick_actions([0, 1]))
	# Reconnect 6 before 5; all other rooms remain unaffected.
	reconnect_data.reverse()
	for data in reconnect_data:
		var c = data.client
		var session := sessions[data.session]
		assert(c.start_client("127.0.0.1", PORT, "Returning player", data.token, session.id, data.device, "", "", data.account))
		assert(await _wait_until(func(): return c.is_directory_connected()))
		assert(c.join_lobby(session.id))
		assert(await _wait_until(func(): return c.client_snapshot_is_safe and not session.clients[0].is_match_paused_for_reconnect()))
		assert(c.client_player_index == int(data.seat) and c.session_token == data.token)
	assert(_check_isolation())
	# Mixed action batches continue until all rooms have completed three deals.
	for batch in 175:
		var pending: Array[int] = []
		for index in sessions.size():
			var room := _room(index)
			var host: LocalMatchHost = room["match_host"]
			if host.completed_round_history.size() >= 3:
				continue
			if host.game.current_round.state == Round.State.FINISHED:
				assert(server._start_next_round(room))
				assert(await _wait_until(func(): return sessions[index].clients.all(func(c): return int(c.get_test_table_snapshot().get("round_number", -1)) == host.game.round_number)))
			pending.append(index)
		if pending.is_empty():
			break
		if batch % 2 == 1:
			pending.reverse()
		assert(await _tick_actions(pending))
		assert(_check_isolation())
	for index in sessions.size():
		assert((_room(index)["match_host"] as LocalMatchHost).completed_round_history.size() == 3)
	for session in sessions:
		for c in session.clients:
			c.stop()
	server.stop()
	for file_path in [account_path, match_path]:
		if FileAccess.file_exists(file_path):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(file_path))
	print("REMOTE_MIXED_ROOM_LOAD_PASS rooms=4 clients=16 completed_deals=12 actions=%d elapsed_ms=%d" % [action_count, Time.get_ticks_msec() - started_at])
	quit(0)

func _seat_name(index: int, slot: int) -> String:
	return "Room %d Seat %d" % [index, slot]

func _room(index: int) -> Dictionary:
	return server._rooms[sessions[index].id]

func _wait_until(predicate: Callable, seconds: float = 10.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(seconds * 1000)
	while Time.get_ticks_msec() <= deadline:
		server.poll()
		if predicate.call():
			return true
		await process_frame
	return false

func _all_clients(predicate: Callable) -> bool:
	for session in sessions:
		if not session.clients.all(predicate):
			return false
	return true

func _progress_rolls() -> bool:
	for session in sessions:
		for client in session.clients:
			if client.can_submit_first_turn_roll() and not client.submit_first_turn_roll():
				return false
	return _all_clients(func(c): return c.is_first_turn_roll_complete())

func _tick_actions(indices: Array[int]) -> bool:
	var revision: Array[int] = []
	for index in sessions.size():
		var host: LocalMatchHost = _room(index)["match_host"]
		revision.append(host.revision + (1 if index in indices else 0))
	for index in indices:
		var host: LocalMatchHost = _room(index)["match_host"]
		var game := host.game
		var active := game.current_round.current_player_index if game.current_round.state == Round.State.BIDDING else (game.active_trick.current_player_index if game.active_trick != null else game.current_round.lead_player_index)
		var command: Variant = Bot.create_command(host, active, 0)
		assert(command != null)
		var actor = sessions[index].clients.filter(func(c): return c.client_player_index == active)[0]
		if command.type == MatchCommand.Type.BID:
			assert(actor.submit_test_bid(int(command.payload["bid"])))
		elif command.payload["card_key"] == "joker":
			assert(actor.submit_test_joker_choice(int(command.payload["joker_mode"]), int(command.payload["declared_suit"])))
		else:
			assert(actor.submit_test_card(str(command.payload["card_key"])))
		action_count += 1
	assert(await _wait_until(func():
		for index in sessions.size():
			var host: LocalMatchHost = _room(index)["match_host"]
			if host.revision != revision[index]:
				return false
			for c in sessions[index].clients:
				if c.is_in_room() and (c.client_command_in_flight or int(c.get_test_table_snapshot().get("revision", -1)) != revision[index]):
					return false
		return true))
	return true

func _check_isolation() -> bool:
	var unique_accounts := {}
	for index in sessions.size():
		var session := sessions[index]
		var host: LocalMatchHost = _room(index)["match_host"]
		for c in session.clients:
			assert(c.current_room_id == session.id and c.current_room_match_mode == session.mode)
			assert(not unique_accounts.has(c.account_id))
			unique_accounts[c.account_id] = true
			var snapshot: Dictionary = c.get_test_table_snapshot()
			assert(c.client_snapshot_is_safe and snapshot["match_mode"] == session.mode)
			assert(int(snapshot["recipient_player_index"]) == c.client_player_index and int(snapshot["revision"]) == host.revision)
			assert(snapshot["players"].size() == session.clients.size())
			var expected_hand := MatchStateSnapshot._serialize_cards(host.game.players[c.client_player_index].hand)
			var delivered: Array = snapshot["private_hand"]
			assert(delivered.size() == expected_hand.size())
			for card_index in expected_hand.size():
				var seen: Dictionary = delivered[card_index]
				var expected: Dictionary = expected_hand[card_index]
				assert(str(seen["card_key"]) == str(expected["card_key"]) and int(seen["suit"]) == int(expected["suit"]) and int(seen["rank"]) == int(expected["rank"]) and bool(seen["is_joker"]) == bool(expected["is_joker"]))
			var seat_names: Array[String] = []
			for player in (snapshot["players"] as Array):
				assert(str(player["display_name"]).begins_with("Room %d " % index))
				assert(not seat_names.has(player["display_name"]))
				seat_names.append(player["display_name"])
	return unique_accounts.size() == 16
