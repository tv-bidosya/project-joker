extends SceneTree

const Schedule = preload("res://Scripts/core/ThreePlayerSchedule.gd")
const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
const BotTurn = preload("res://Scripts/server/ServerBotTurn.gd")

func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	assert(Schedule.round_count(Schedule.STANDARD) == 32)
	assert(Schedule.round_count(Schedule.TURBO) == 24)
	assert(Schedule.round_plan("unknown", 1).is_empty() and Schedule.round_plan(Schedule.STANDARD, 0).is_empty())
	if not _assert_oversized_hand_guard() or not _assert_internal_server_roster():
		quit(1)
		return
	for mode in [Schedule.STANDARD, Schedule.TURBO]:
		if not _play_mode(mode):
			quit(1)
			return
	print("TRIO_RULES_32_AND_24_DEALS_SAVE_AND_PRIVACY_PASS")
	quit()


func _assert_oversized_hand_guard() -> bool:
	var game := Game.new(["A", "B", "C"])
	assert(not game.start_round(12, Round.RoundType.NORMAL, Round.TrumpSuit.RANDOM))
	assert(not game.start_round(13, Round.RoundType.NORMAL, Round.TrumpSuit.NONE))
	assert(game.round_number == 0)
	assert(game.start_round(12, Round.RoundType.NORMAL, Round.TrumpSuit.NONE))
	assert(game.players.all(func(p): return p.hand.size() == 12))
	assert(game.deck.cards_left() == 0)
	return true


func _play_mode(mode: String) -> bool:
	var match_host := LocalMatchHost.new(Game.new(["Anne", "Bohdan", "Cécile"]))
	match_host.game.dealer_index = 0
	var total := Schedule.round_count(mode)
	var ramp := 11 if mode == Schedule.STANDARD else 3
	var previous_dealer := -1
	for number in range(1, total + 1):
		var plan := Schedule.round_plan(mode, number)
		var card_count := (number if mode == Schedule.STANDARD else number + 8) if number <= ramp else 12
		var stage := 0 if number <= ramp + 5 else 1 + floori(float(number - ramp - 6) / 4.0)
		assert(plan["cards_per_player"] == card_count)
		assert(plan["round_type"] == Schedule.STAGES[stage])
		var expected_trump: int = Round.TrumpSuit.RANDOM if number <= ramp else Round.TrumpSuit.NONE
		if number > ramp and number <= ramp + 5:
			expected_trump = Schedule.SUITS[number - ramp - 1]
		elif stage != 0 and stage != 2:
			expected_trump = Schedule.SUITS[(number - ramp - 6) % 4]
		assert(plan["trump"] == expected_trump)
		if number == 1:
			assert(match_host.game.start_round(card_count, plan["round_type"], plan["trump"], plan["deal_cards_immediately"]))
			match_host.record_current_round_started()
		else:
			assert(match_host.start_next_round(card_count, plan["round_type"], plan["trump"], plan["deal_cards_immediately"]))
		assert(match_host.game.players.size() == 3)
		var dealer := match_host.game.dealer_index
		if previous_dealer >= 0:
			assert(dealer == (previous_dealer + 1) % 3)
		previous_dealer = dealer
		var round: Round = match_host.game.current_round
		if stage == 1:
			assert(round.state == Round.State.BIDDING)
			assert(match_host.game.players.all(func(p): return p.hand.is_empty()))
		else:
			assert(match_host.game.players.all(func(p): return p.hand.size() == card_count))
		assert((round.state == Round.State.BIDDING) == plan["uses_bids"])
		var count := 0
		var seats_seen := {}
		while match_host.game.current_round.state != Round.State.FINISHED:
			var game := match_host.game
			var active := game.current_round.current_player_index if game.current_round.state == Round.State.BIDDING else (game.active_trick.current_player_index if game.active_trick != null else game.current_round.lead_player_index)
			assert(active >= 0 and active < 3)
			var command: Variant = BotTurn.create_command(match_host, active, number % 3)
			assert(command != null)
			assert(match_host.apply_command(command)["accepted"])
			seats_seen[active] = true
			count += 1
			assert(count <= 3 * (card_count + 1))
			if number == ramp + 1 and count == 4:
				match_host = _restore_and_verify(match_host)
				assert(match_host != null)
		assert(seats_seen.size() == 3)
		assert(match_host.completed_round_history.size() == number)
		var total_tricks := 0
		for player in match_host.game.players:
			total_tricks += player.tricks_taken
		assert(total_tricks == card_count)
		assert(int(match_host.completed_round_history.back()["round_number"]) == number)
	assert(Schedule.round_plan(mode, total + 1).is_empty())
	return true


func _restore_and_verify(match_host: LocalMatchHost) -> LocalMatchHost:
	var original := match_host.create_persistence_snapshot()
	var restored := LocalMatchHost.restore_persistence_snapshot(original)
	assert(restored != null and restored.revision == match_host.revision)
	assert(restored.game.active_trick != null and restored.game.active_trick.player_count == 3)
	assert(JSON.stringify(restored.create_persistence_snapshot()["game"]) == JSON.stringify(original["game"]))
	for seat in 3:
		var view := restored.create_player_snapshot(seat)
		assert(MatchStateSnapshot.is_player_snapshot_safe(view, seat))
		assert((view["players"] as Array).size() == 3)
		assert((view["private_hand"] as Array).size() == restored.game.players[seat].hand.size())
	var bad := original.duplicate(true)
	bad["game"]["round"]["player_count"] = 4
	assert(LocalMatchHost.restore_persistence_snapshot(bad) == null)
	return restored


func _assert_internal_server_roster() -> bool:
	var server := Server.new()
	var host := LocalMatchHost.new(Game.new(["A", "B", "C"]))
	var room := {
		"match_host": host, "match_mode": Schedule.TURBO, "match_id": "fixture",
		"session_token_by_player": {0: "a", 2: "c"}, "peer_by_player": {0: 1001, 2: 1003},
		"reconnecting_since_msec": {1: 1}, "reconnect_deadline_unix_by_player": {1: 1700000300}
	}
	assert(server._room_round_count(room) == 24)
	assert(server._get_scheduled_round_plan(room, 1)["cards_per_player"] == 9)
	assert(server._find_available_player_index(room, 3) == 1)
	assert(server._create_lobby_seats(room).size() == 3)
	server._begin_first_turn_roll(room)
	assert(room["first_turn_roll_contenders"] == [0, 1, 2])
	assert(server._create_first_turn_roll_state(room)["values"] == [-1, -1, -1])
	assert(not server._record_first_turn_roll(room, 3))
	assert(server._record_first_turn_roll(room, 0))
	assert(server._record_first_turn_roll(room, 2))
	server._early_decision_capable_peers = {1001: true, 1003: true}
	var state := server._get_early_reconnect_decision(room, 1700000300)
	assert(state["required_votes"] == 2)
	room["early_acted_players"][1] = true
	assert(server._get_early_reconnect_decision(room, 1700000300).is_empty())
	return true
