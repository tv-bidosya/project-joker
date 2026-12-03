extends "res://Tests/RemoteEnetMatchTestProbe.gd"

const VOTE_PORT := 28798

func _run() -> void:
	test_port = VOTE_PORT
	test_db_path = "user://early_vote_accounts_test.json"
	match_db_path = "user://early_vote_matches_test.json"
	_cleanup_account_database()
	server = Server.new()
	assert(server.start(test_port, "127.0.0.1", test_db_path, match_db_path) == OK)
	await _connect_fresh()
	await _assert_unanimous_abort(false)
	await _reconnect_fresh()
	await _assert_unanimous_abort(true)
	await _reconnect_fresh()
	await _assert_bot_vote()
	await _reconnect_fresh()
	await _assert_casual_timeout_default()
	await _reconnect_fresh()
	await _assert_ranked_acted_cannot_abort()
	await _reconnect_fresh()
	await _assert_returning_player_clears_votes()
	await _reconnect_fresh()
	await _assert_legacy_client_defaults_to_bot()
	print("REMOTE_EARLY_RECONNECT_CANCEL_BOT_RANKED_PASS")
	_cleanup()
	quit()


func _connect_fresh() -> void:
	for index in Server.PLAYER_COUNT:
		var client = RemoteMatch.new()
		root.add_child(client)
		clients.append(client)
		assert(client.start_client("127.0.0.1", test_port, "Vote seat %d" % index, "", 0))
	assert(await _wait_until(func(): return _all_directories_ready()))


func _reconnect_fresh() -> void:
	for client in clients:
		if is_instance_valid(client):
			var peer_id: int = client.peer.get_unique_id() if client.peer != null else 0
			client.stop()
			if peer_id > 1:
				assert(await _wait_until(func(): return not server._known_peer_ids.has(peer_id)))
			client.queue_free()
	clients.clear()
	await process_frame
	await _connect_fresh()


func _start_game(ranked: bool) -> Dictionary:
	assert(clients[0].create_lobby("Early vote", false, "", Schedule.CLASSIC, false, 2, "ranked" if ranked else "casual"))
	assert(await _wait_until(func(): return clients[0].is_in_room()))
	var room_id: int = clients[0].current_room_id
	for index in range(1, clients.size()):
		assert(clients[index].join_lobby(room_id))
	assert(await _wait_until(func(): return _all_clients_confirmed()))
	for client in clients:
		assert(client.set_ready(true))
	assert(await _wait_until(func(): return clients[0].can_start_match()))
	assert(clients[0].start_match())
	assert(await _wait_until(func(): return _all_clients_have_first_turn_roll()))
	return server._rooms[room_id]


func _expire_five_minutes(room: Dictionary, slot: int, elapsed_offset: int = 0) -> int:
	var seat: int = clients[slot].client_player_index
	clients[slot].stop()
	assert(await _wait_until(func(): return (room["reconnecting_since_msec"] as Dictionary).has(seat)))
	assert(server._get_early_reconnect_decision(room).is_empty(), "Wait required before vote")
	(room["reconnect_deadline_unix_by_player"] as Dictionary)[seat] = int(Time.get_unix_time_from_system()) + server._get_reconnect_grace_seconds(room) - 300 - elapsed_offset
	return seat


func _assert_unanimous_abort(ranked: bool) -> void:
	var room: Dictionary = await _start_game(ranked)
	var count_before: int = server._completed_matches.size()
	var observed = clients[1]
	var prior_xp: int = observed.account_xp
	var prior_rating: int = observed.account_rating
	var room_id: int = observed.current_room_id
	var departed: int = await _expire_five_minutes(room, 0)
	assert(await _wait_until(func(): return bool(observed.early_reconnect_decision.get("available", false))))
	assert(bool(observed.early_reconnect_decision["allows_bot"]) == (not ranked))
	# A delayed packet from the previous match must never cast a vote.
	assert(observed._send_message({"type": "early_reconnect_vote", "vote": "cancel", "decision_id": "stale"}, 1))
	assert(await _wait_until(func(): return observed.status_text == observed.tr("REMOTE_EARLY_UNAVAILABLE")))
	assert(int(observed.early_reconnect_decision["cancel_votes"]) == 0)
	if ranked:
		assert(not observed.submit_early_reconnect_vote("bot"))
	assert(observed.submit_early_reconnect_vote("cancel"))
	assert(await _wait_until(func(): return int(observed.early_reconnect_decision.get("cancel_votes", 0)) == 1))
	assert(bool(room["round_started"]), "One vote cannot cancel for the other seats")
	assert(clients[2].submit_early_reconnect_vote("cancel"))
	assert(await _wait_until(func(): return int(observed.early_reconnect_decision.get("cancel_votes", 0)) == 2))
	assert(bool(room["round_started"]), "All three present human seats are required")
	assert(clients[3].submit_early_reconnect_vote("cancel"))
	assert(await _wait_until(func(): return observed.early_match_cancelled and not observed.lobby_round_started))
	assert(observed.current_room_id == room_id, "Same room is retained for players who stayed")
	assert(observed.is_host(), "Ownership must transfer if absent host was cancelled")
	assert(not (room["session_token_by_player"] as Dictionary).has(departed))
	assert(observed.account_xp == prior_xp)
	assert(observed.account_rating == prior_rating)
	assert(not server._match_store.get_rooms().any(func(saved): return int(saved.get("room_id", 0)) == room_id))
	assert(observed.last_xp_award.is_empty())
	assert(server._completed_matches.size() == count_before)
	assert((room["match_host"] as LocalMatchHost).game.round_number == 0)


func _assert_bot_vote() -> void:
	var room: Dictionary = await _start_game(false)
	var observed = clients[0]
	var missing: int = await _expire_five_minutes(room, 3)
	assert(await _wait_until(func(): return bool(observed.early_reconnect_decision.get("available", false))))
	assert(not (room["temporary_bot_players"] as Dictionary).has(missing))
	for index in range(3):
		assert(clients[index].submit_early_reconnect_vote("bot"))
	assert(await _wait_until(func(): return (room["temporary_bot_players"] as Dictionary).has(missing)))
	assert(await _wait_until(func(): return observed.early_reconnect_decision.is_empty()))
	assert(bool(room["round_started"]))
	assert((room["abandoned_at_round_by_player"] as Dictionary).get(missing, -1) == 0)
	assert(not observed.early_match_cancelled)


func _assert_casual_timeout_default() -> void:
	var room: Dictionary = await _start_game(false)
	var missing: int = await _expire_five_minutes(room, 3, 50)
	assert(await _wait_until(func(): return (room["temporary_bot_players"] as Dictionary).has(missing)))
	assert(clients[0].early_reconnect_decision.is_empty())
	assert(bool(room["round_started"]))


func _assert_ranked_acted_cannot_abort() -> void:
	var room: Dictionary = await _start_game(true)
	var seat: int = clients[3].client_player_index
	assert(clients[3].submit_first_turn_roll())
	assert(await _wait_until(func(): return (room["early_acted_players"] as Dictionary).has(seat)))
	await _expire_five_minutes(room, 3)
	assert(server._get_early_reconnect_decision(room).is_empty())
	assert(not (room["temporary_bot_players"] as Dictionary).has(seat))
	assert(not (room["forfeited_players"] as Dictionary).has(seat))
	assert(bool(room["round_started"]))


func _assert_returning_player_clears_votes() -> void:
	var room: Dictionary = await _start_game(false)
	var observed = clients[0]
	var returning = clients[3]
	var room_id: int = returning.current_room_id
	var seat: int = returning.client_player_index
	var token: String = returning.session_token
	var device: String = returning.account_device_token
	var account_id: String = returning.account_id
	await _expire_five_minutes(room, 3)
	assert(await _wait_until(func(): return bool(observed.early_reconnect_decision.get("available", false))))
	assert(observed.submit_early_reconnect_vote("cancel"))
	assert(await _wait_until(func(): return int(observed.early_reconnect_decision.get("cancel_votes", 0)) == 1))
	assert(returning.start_client("127.0.0.1", test_port, "Returning", token, room_id, device, "", "", account_id))
	assert(await _wait_until(func(): return returning.is_directory_connected()))
	assert(returning.join_lobby(room_id))
	assert(await _wait_until(func(): return returning.client_seat_confirmed and observed.early_reconnect_decision.is_empty()))
	assert(returning.client_player_index == seat)
	assert(room["early_reconnect_votes"].is_empty())
	assert(bool(room["round_started"]))
	assert(not observed.early_match_cancelled)


func _assert_legacy_client_defaults_to_bot() -> void:
	var room: Dictionary = await _start_game(false)
	var old_peer_id: int = clients[2].peer.get_unique_id()
	server._early_decision_capable_peers.erase(old_peer_id)
	var missing: int = await _expire_five_minutes(room, 3)
	assert(await _wait_until(func(): return (room["temporary_bot_players"] as Dictionary).has(missing)))
	assert(clients[0].early_reconnect_decision.is_empty())
	assert(bool(room["round_started"]))
