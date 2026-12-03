class_name LocalMatchHost

extends RefCounted


# Локальная модель будущего ведущего сетевой партии. Она пока не открывает
# сокеты: её задача — принимать команды так, как это будет делать Steam-хост.
const Command = preload("res://Scripts/core/MatchCommand.gd")
const Snapshot = preload("res://Scripts/core/MatchStateSnapshot.gd")
const SoundpadManifest = preload("res://Assets/Soundboard/soundpad_manifest.gd")
const PublicSoundpadManifest = preload("res://Assets/PublicSoundboard/public_soundpad_manifest.gd")

const MAX_PUBLIC_TABLE_EVENTS := 48
const SOCIAL_ACTION_USE_LIMIT := 3
const SOCIAL_ACTION_COOLDOWN_MILLISECONDS := 120000
const CHAT_MESSAGE_MAX_LENGTH := 180
const CHAT_MESSAGE_COOLDOWN_MILLISECONDS := 800
const NETWORK_REACTIONS := [
	"😄", "😂", "🤣", "😍", "😘",
	"😎", "🤔", "😮", "😢", "😡",
	"🤬", "😈", "🤡", "🤦", "🤷",
	"👏", "👍", "👎", "🔥", "🖕"
]
const NETWORK_STICKERS := ["🍫", "☕", "🍺", "💋", "♥", "🌹", "🍰", "🧸", "🏆", "💩"]
const UNDO_REQUESTS_PER_DECISION_LIMIT := 2
const UNDO_VOTE_TIMEOUT_MILLISECONDS := 45000

enum UndoVote {
	NONE,
	APPROVED,
	REJECTED
}


enum HistoryMode {
	FULL,
	LAST_TRICK_ONLY
}


var game: Game
var revision := 0
var history_mode: HistoryMode = HistoryMode.FULL
var public_history: Array[String] = []
var completed_round_history: Array[Dictionary] = []
var public_table_events: Array[Dictionary] = []
var next_public_table_event_id := 1
var social_action_state_by_player: Dictionary = {}
var last_chat_message_milliseconds_by_player: Dictionary = {}
var last_rejection_reason := "rule_rejected"
var undo_action_records: Array[Dictionary] = []
var next_undo_action_id := 1
var undo_request_counts_by_action_id: Dictionary = {}
var undo_pending := false
var undo_requester_player_index := -1
var undo_votes: Array[int] = []
var undo_deadline_milliseconds := 0
var undo_last_broadcast_seconds := -1
var undo_checkpoint: Dictionary = {}
var automatic_undo_approver_indices: Array[int] = []
var undo_state_reset_id := 0
var undo_last_message := ""
var undo_last_rejected_player_index := -1
var undo_rejection_visible_until_milliseconds := 0


func _init(game_state: Game) -> void:
	game = game_state


func apply_command(command) -> Dictionary:
	last_rejection_reason = "rule_rejected"
	if game == null:
		return _create_result(false, "host_not_ready", -1)
	if command == null or not command.is_valid():
		return _create_result(false, "invalid_command", -1)
	if command.round_number != game.round_number:
		return _create_result(false, "wrong_round", command.player_index)
	if command.revision != revision:
		return _create_result(false, "outdated_revision", command.player_index)
	if command.player_index < 0 or command.player_index >= game.players.size():
		return _create_result(false, "invalid_player", command.player_index)

	var accepted := false
	var increments_revision := true
	match command.type:
		Command.Type.BID:
			_capture_undo_checkpoint(command.player_index)
			accepted = _apply_bid_command(command)
		Command.Type.PLAY_CARD:
			_capture_undo_checkpoint(command.player_index)
			accepted = _apply_play_card_command(command)
		Command.Type.UNDO_REQUEST:
			accepted = _apply_undo_request(command)
		Command.Type.UNDO_VOTE:
			accepted = _apply_undo_vote(command)
		Command.Type.SOCIAL_ACTION:
			accepted = _apply_social_action_command(command)
			increments_revision = false
		_:
			return _create_result(false, "unsupported_command", command.player_index)

	if not accepted:
		_discard_failed_undo_checkpoint(command)
		return _create_result(false, last_rejection_reason, command.player_index)

	if increments_revision:
		revision += 1
	return _create_result(true, "accepted", command.player_index)


func create_player_snapshot(player_index: int) -> Dictionary:
	if game == null:
		return {}
	var snapshot := Snapshot.create_player_snapshot(game, player_index, revision)
	snapshot["history_mode"] = history_mode
	snapshot["public_history"] = _get_visible_public_history()
	snapshot["completed_rounds"] = completed_round_history.duplicate(true)
	snapshot["public_table_events"] = _get_visible_public_table_events()
	snapshot["undo_state"] = _create_undo_state_snapshot(player_index)
	snapshot["table_state_reset_id"] = undo_state_reset_id
	return snapshot


func create_all_player_snapshots() -> Array[Dictionary]:
	var snapshots: Array[Dictionary] = []
	if game == null:
		return snapshots

	for player_index in game.players.size():
		snapshots.append(create_player_snapshot(player_index))
	return snapshots


func create_host_snapshot() -> Dictionary:
	if game == null:
		return {}
	var snapshot := Snapshot.create_host_snapshot(game, revision)
	snapshot["history_mode"] = history_mode
	snapshot["public_history"] = _get_visible_public_history()
	snapshot["completed_rounds"] = completed_round_history.duplicate(true)
	snapshot["public_table_events"] = _get_visible_public_table_events()
	snapshot["undo_state"] = _create_undo_state_snapshot(-1)
	snapshot["table_state_reset_id"] = undo_state_reset_id
	return snapshot


func set_history_mode(selected_mode: int) -> void:
	history_mode = clampi(selected_mode, HistoryMode.FULL, HistoryMode.LAST_TRICK_ONLY)


func create_persistence_snapshot() -> Dictionary:
	if game == null:
		return {}
	var game_snapshot := _serialize_game_snapshot(game.create_snapshot())
	var player_states: Array = game_snapshot.get("players", [])
	for player_index in mini(player_states.size(), game.players.size()):
		(player_states[player_index] as Dictionary)["display_name"] = game.players[player_index].display_name
	return {
		"version": 1,
		"game": game_snapshot,
		"revision": revision,
		"history_mode": int(history_mode),
		"public_history": public_history.duplicate(),
		"completed_round_history": completed_round_history.duplicate(true),
		"public_table_events": public_table_events.duplicate(true),
		"next_public_table_event_id": next_public_table_event_id,
		"undo_state_reset_id": undo_state_reset_id
	}


static func restore_persistence_snapshot(data: Dictionary) -> LocalMatchHost:
	if int(data.get("version", 0)) != 1:
		return null
	var game_data_variant: Variant = data.get("game", {})
	if not (game_data_variant is Dictionary):
		return null
	var game_data: Dictionary = game_data_variant
	var player_states: Array = game_data.get("players", [])
	if not Game.SUPPORTED_PLAYER_COUNTS.has(player_states.size()):
		return null
	# Reject a roster/turn mismatch before restoring; older four-seat
	# version-one saves already carry these counts.
	var round_data: Variant = game_data.get("round", {})
	var trick_data: Variant = game_data.get("active_trick", {})
	if not (round_data is Dictionary) or not (trick_data is Dictionary):
		return null
	if int(game_data.get("round_number", 0)) > 0 and int(round_data.get("player_count", 0)) != player_states.size():
		return null
	if not trick_data.is_empty() and int(trick_data.get("player_count", 0)) != player_states.size():
		return null
	var names: Array[String] = []
	for player_state_variant in player_states:
		if not (player_state_variant is Dictionary):
			return null
		names.append(str((player_state_variant as Dictionary).get("display_name", "Игрок")))
	var restored_game := Game.new(names)
	var restored_snapshot := _deserialize_game_snapshot(game_data)
	if restored_snapshot.is_empty():
		return null
	restored_game.restore_snapshot(restored_snapshot)
	var restored := LocalMatchHost.new(restored_game)
	restored.revision = maxi(0, int(data.get("revision", 0)))
	restored.history_mode = clampi(int(data.get("history_mode", HistoryMode.FULL)), HistoryMode.FULL, HistoryMode.LAST_TRICK_ONLY)
	restored.public_history.assign(data.get("public_history", []))
	restored.completed_round_history.assign(data.get("completed_round_history", []))
	restored.public_table_events.assign(data.get("public_table_events", []))
	restored.next_public_table_event_id = maxi(1, int(data.get("next_public_table_event_id", 1)))
	restored.undo_state_reset_id = maxi(0, int(data.get("undo_state_reset_id", 0))) + 1
	return restored


static func _serialize_game_snapshot(snapshot: Dictionary) -> Dictionary:
	var players_data: Array[Dictionary] = []
	for player_state_variant in snapshot.get("players", []):
		var player_state: Dictionary = player_state_variant
		players_data.append({
			"hand": _serialize_cards_for_persistence(player_state.get("hand", [])),
			"bid": int(player_state.get("bid", -1)),
			"tricks_taken": int(player_state.get("tricks_taken", 0)),
			"total_score": int(player_state.get("total_score", 0)),
			"exact_orders_completed": int(player_state.get("exact_orders_completed", 0))
		})
	return {
		"players": players_data,
		"deck_cards": _serialize_cards_for_persistence(snapshot.get("deck_cards", [])),
		"round": (snapshot.get("round", {}) as Dictionary).duplicate(true),
		"active_trick": _serialize_trick_for_persistence(snapshot.get("active_trick", {})),
		"trump_card": _serialize_card_for_persistence(snapshot.get("trump_card")),
		"last_completed_trick_cards": _serialize_cards_for_persistence(snapshot.get("last_completed_trick_cards", [])),
		"last_completed_trick_played_by": (snapshot.get("last_completed_trick_played_by", []) as Array).duplicate(),
		"played_cards_this_round": _serialize_cards_for_persistence(snapshot.get("played_cards_this_round", [])),
		"played_cards_by_this_round": (snapshot.get("played_cards_by_this_round", []) as Array).duplicate(),
		"played_lead_suits_this_round": (snapshot.get("played_lead_suits_this_round", []) as Array).duplicate(),
		"last_completed_trick_joker_mode": int(snapshot.get("last_completed_trick_joker_mode", Trick.JokerMode.NONE)),
		"last_completed_trick_declared_suit": int(snapshot.get("last_completed_trick_declared_suit", -1)),
		"last_completed_trick_forced_card_rank": int(snapshot.get("last_completed_trick_forced_card_rank", Trick.ForcedCardRank.NONE)),
		"dealer_index": int(snapshot.get("dealer_index", -1)),
		"last_trick_winner_index": int(snapshot.get("last_trick_winner_index", -1)),
		"round_number": int(snapshot.get("round_number", 0)),
		"cards_are_dealt": bool(snapshot.get("cards_are_dealt", false)),
		"jokers_dealt_this_round": (snapshot.get("jokers_dealt_this_round", []) as Array).duplicate()
	}


static func _deserialize_game_snapshot(data: Dictionary) -> Dictionary:
	var players_data: Array = data.get("players", [])
	if not Game.SUPPORTED_PLAYER_COUNTS.has(players_data.size()) or not (data.get("round", {}) is Dictionary):
		return {}
	var player_states: Array[Dictionary] = []
	for player_state_variant in players_data:
		if not (player_state_variant is Dictionary):
			return {}
		var player_state: Dictionary = player_state_variant
		player_states.append({
			"hand": _deserialize_cards_for_persistence(player_state.get("hand", [])),
			"bid": int(player_state.get("bid", -1)),
			"tricks_taken": int(player_state.get("tricks_taken", 0)),
			"total_score": int(player_state.get("total_score", 0)),
			"exact_orders_completed": int(player_state.get("exact_orders_completed", 0))
		})
	return {
		"players": player_states,
		"deck_cards": _deserialize_cards_for_persistence(data.get("deck_cards", [])),
		"round": (data.get("round", {}) as Dictionary).duplicate(true),
		"active_trick": _deserialize_trick_for_persistence(data.get("active_trick", {})),
		"trump_card": _deserialize_card_for_persistence(data.get("trump_card", {})),
		"last_completed_trick_cards": _deserialize_cards_for_persistence(data.get("last_completed_trick_cards", [])),
		"last_completed_trick_played_by": (data.get("last_completed_trick_played_by", []) as Array).duplicate(),
		"played_cards_this_round": _deserialize_cards_for_persistence(data.get("played_cards_this_round", [])),
		"played_cards_by_this_round": (data.get("played_cards_by_this_round", []) as Array).duplicate(),
		"played_lead_suits_this_round": (data.get("played_lead_suits_this_round", []) as Array).duplicate(),
		"last_completed_trick_joker_mode": int(data.get("last_completed_trick_joker_mode", Trick.JokerMode.NONE)),
		"last_completed_trick_declared_suit": int(data.get("last_completed_trick_declared_suit", -1)),
		"last_completed_trick_forced_card_rank": int(data.get("last_completed_trick_forced_card_rank", Trick.ForcedCardRank.NONE)),
		"dealer_index": int(data.get("dealer_index", -1)),
		"last_trick_winner_index": int(data.get("last_trick_winner_index", -1)),
		"round_number": int(data.get("round_number", 0)),
		"cards_are_dealt": bool(data.get("cards_are_dealt", false)),
		"jokers_dealt_this_round": (data.get("jokers_dealt_this_round", []) as Array).duplicate()
	}


static func _serialize_trick_for_persistence(trick_variant: Variant) -> Dictionary:
	if not (trick_variant is Dictionary) or (trick_variant as Dictionary).is_empty():
		return {}
	var trick: Dictionary = (trick_variant as Dictionary).duplicate(true)
	trick["played_cards"] = _serialize_cards_for_persistence(trick.get("played_cards", []))
	return trick


static func _deserialize_trick_for_persistence(trick_variant: Variant) -> Dictionary:
	if not (trick_variant is Dictionary) or (trick_variant as Dictionary).is_empty():
		return {}
	var trick: Dictionary = (trick_variant as Dictionary).duplicate(true)
	trick["played_cards"] = _deserialize_cards_for_persistence(trick.get("played_cards", []))
	return trick


static func _serialize_cards_for_persistence(cards_variant: Variant) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	if not (cards_variant is Array):
		return result
	for card_variant in cards_variant:
		var serialized := _serialize_card_for_persistence(card_variant)
		if not serialized.is_empty():
			result.append(serialized)
	return result


static func _deserialize_cards_for_persistence(cards_variant: Variant) -> Array[Card]:
	var result: Array[Card] = []
	if not (cards_variant is Array):
		return result
	for card_variant in cards_variant:
		var card := _deserialize_card_for_persistence(card_variant)
		if card != null:
			result.append(card)
	return result


static func _serialize_card_for_persistence(card_variant: Variant) -> Dictionary:
	if not (card_variant is Card):
		return {}
	var card: Card = card_variant
	return {"suit": int(card.suit), "rank": int(card.rank), "is_joker": card.is_joker}


static func _deserialize_card_for_persistence(card_variant: Variant) -> Card:
	if not (card_variant is Dictionary) or (card_variant as Dictionary).is_empty():
		return null
	var data: Dictionary = card_variant
	var card := Card.new()
	card.suit = clampi(int(data.get("suit", Card.Suit.CLUBS)), Card.Suit.CLUBS, Card.Suit.DIAMONDS)
	card.rank = clampi(int(data.get("rank", Card.Rank.SIX)), Card.Rank.SIX, Card.Rank.ACE)
	card.is_joker = bool(data.get("is_joker", false))
	return card


func _get_visible_public_history() -> Array[String]:
	if history_mode == HistoryMode.LAST_TRICK_ONLY:
		return []
	return public_history.duplicate()


func _get_visible_public_table_events() -> Array[Dictionary]:
	if history_mode == HistoryMode.FULL or game == null:
		return public_table_events.duplicate(true)

	var visible_events: Array[Dictionary] = []
	var visible_card_event_count := game.last_completed_trick_cards.size()
	if game.active_trick != null:
		visible_card_event_count += game.active_trick.played_cards.size()
	var remaining_card_events := visible_card_event_count
	for event_index in range(public_table_events.size() - 1, -1, -1):
		var event_data: Dictionary = public_table_events[event_index]
		if str(event_data.get("kind", "")) == "played_card":
			if remaining_card_events <= 0:
				continue
			remaining_card_events -= 1
			visible_events.push_front(event_data.duplicate(true))
		else:
			visible_events.push_front(event_data.duplicate(true))
	return visible_events


func set_automatic_undo_approver_indices(player_indices: Array[int]) -> void:
	automatic_undo_approver_indices = player_indices.duplicate()


func process_undo_vote() -> bool:
	if not undo_pending:
		if undo_last_rejected_player_index >= 0 and Time.get_ticks_msec() >= undo_rejection_visible_until_milliseconds:
			undo_last_rejected_player_index = -1
			undo_rejection_visible_until_milliseconds = 0
			return true
		return false
	var seconds_left := _get_undo_seconds_left()
	if seconds_left <= 0:
		_cancel_pending_undo("Время голосования за возврат хода истекло.")
		return true
	if seconds_left != undo_last_broadcast_seconds:
		undo_last_broadcast_seconds = seconds_left
		return true
	return false


func can_player_request_undo(player_index: int) -> bool:
	if game == null or undo_pending or player_index < 0 or player_index >= game.players.size():
		return false
	if game.current_round == null or game.current_round.state == Round.State.FINISHED:
		return false
	var action_record := _get_latest_undo_action_for_player(player_index)
	if action_record.is_empty():
		return false
	var action_id := int(action_record.get("action_id", -1))
	return int(undo_request_counts_by_action_id.get(action_id, 0)) < UNDO_REQUESTS_PER_DECISION_LIMIT


func is_undo_vote_pending() -> bool:
	return undo_pending


func _capture_undo_checkpoint(player_index: int) -> void:
	if game == null:
		return
	undo_action_records.append({
		"action_id": next_undo_action_id,
		"actor_player_index": player_index,
		"action_history_size": undo_action_records.size(),
		"game": game.create_snapshot(),
		"public_history": public_history.duplicate(),
		"completed_round_history": completed_round_history.duplicate(true)
	})
	next_undo_action_id += 1
	if undo_action_records.size() > 40:
		undo_action_records.pop_front()


func _discard_failed_undo_checkpoint(command) -> void:
	if command == null or (command.type != Command.Type.BID and command.type != Command.Type.PLAY_CARD):
		return
	if undo_action_records.is_empty():
		return
	var last_record: Dictionary = undo_action_records.back()
	if int(last_record.get("actor_player_index", -1)) == command.player_index:
		undo_action_records.pop_back()


func _get_latest_undo_action_for_player(player_index: int) -> Dictionary:
	for record_index in range(undo_action_records.size() - 1, -1, -1):
		var record: Dictionary = undo_action_records[record_index]
		if int(record.get("actor_player_index", -1)) == player_index:
			return record
	return {}


func _apply_undo_request(command) -> bool:
	if not can_player_request_undo(command.player_index):
		last_rejection_reason = "undo_unavailable"
		return false

	var action_record := _get_latest_undo_action_for_player(command.player_index)
	var action_id := int(action_record.get("action_id", -1))
	undo_request_counts_by_action_id[action_id] = int(undo_request_counts_by_action_id.get(action_id, 0)) + 1
	undo_pending = true
	undo_requester_player_index = command.player_index
	undo_checkpoint = action_record.duplicate(true)
	undo_votes.resize(game.players.size())
	undo_votes.fill(UndoVote.NONE)
	undo_votes[command.player_index] = UndoVote.APPROVED
	for player_index in automatic_undo_approver_indices:
		if player_index >= 0 and player_index < undo_votes.size():
			undo_votes[player_index] = UndoVote.APPROVED
	undo_deadline_milliseconds = Time.get_ticks_msec() + UNDO_VOTE_TIMEOUT_MILLISECONDS
	undo_last_broadcast_seconds = _get_undo_seconds_left()
	undo_last_message = "%s просит вернуть своё последнее решение." % _get_player_name(command.player_index)
	_resolve_pending_undo_if_possible()
	return true


func _apply_undo_vote(command) -> bool:
	if not undo_pending or command.player_index == undo_requester_player_index:
		last_rejection_reason = "undo_vote_unavailable"
		return false
	if command.player_index < 0 or command.player_index >= undo_votes.size() or undo_votes[command.player_index] != UndoVote.NONE:
		last_rejection_reason = "undo_vote_already_cast"
		return false
	if not command.payload.has("approved"):
		last_rejection_reason = "invalid_undo_vote"
		return false

	var approved := bool(command.payload.get("approved", false))
	undo_votes[command.player_index] = UndoVote.APPROVED if approved else UndoVote.REJECTED
	if not approved:
		undo_last_rejected_player_index = command.player_index
		undo_rejection_visible_until_milliseconds = Time.get_ticks_msec() + 3000
	_resolve_pending_undo_if_possible()
	return true


func _resolve_pending_undo_if_possible() -> void:
	if not undo_pending:
		return
	if undo_votes.has(UndoVote.REJECTED):
		_cancel_pending_undo("Возврат хода отклонён участником партии.")
		return
	if undo_votes.has(UndoVote.NONE):
		return
	_restore_pending_undo_checkpoint()


func _restore_pending_undo_checkpoint() -> void:
	if game == null or undo_checkpoint.is_empty():
		_cancel_pending_undo("Не удалось восстановить предыдущее состояние.")
		return
	game.restore_snapshot(undo_checkpoint.get("game", {}))
	public_history = (undo_checkpoint.get("public_history", []) as Array).duplicate()
	completed_round_history = (undo_checkpoint.get("completed_round_history", []) as Array).duplicate(true)
	var action_history_size := int(undo_checkpoint.get("action_history_size", 0))
	while undo_action_records.size() > action_history_size:
		undo_action_records.pop_back()
	public_table_events.clear()
	undo_state_reset_id += 1
	var requester_name := _get_player_name(undo_requester_player_index)
	undo_last_message = "%s: все согласились, предыдущее решение отменено." % requester_name
	public_history.append(undo_last_message)
	_clear_pending_undo()


func _cancel_pending_undo(message: String) -> void:
	undo_last_message = message
	_clear_pending_undo()


func _clear_pending_undo() -> void:
	undo_pending = false
	undo_requester_player_index = -1
	undo_votes.clear()
	undo_deadline_milliseconds = 0
	undo_last_broadcast_seconds = -1
	undo_checkpoint.clear()


func _create_undo_state_snapshot(recipient_player_index: int) -> Dictionary:
	var seconds_left := _get_undo_seconds_left()
	return {
		"pending": undo_pending,
		"requester_player_index": undo_requester_player_index,
		"votes": undo_votes.duplicate(),
		"seconds_left": seconds_left,
		"can_request": can_player_request_undo(recipient_player_index),
		"requests_remaining": _get_undo_requests_remaining(recipient_player_index),
		"last_message": undo_last_message,
		"last_rejected_player_index": undo_last_rejected_player_index
	}


func _get_undo_seconds_left() -> int:
	if not undo_pending:
		return 0
	return maxi(0, ceili(float(undo_deadline_milliseconds - Time.get_ticks_msec()) / 1000.0))


func _get_undo_requests_remaining(player_index: int) -> int:
	var action_record := _get_latest_undo_action_for_player(player_index)
	if action_record.is_empty():
		return 0
	var action_id := int(action_record.get("action_id", -1))
	return maxi(0, UNDO_REQUESTS_PER_DECISION_LIMIT - int(undo_request_counts_by_action_id.get(action_id, 0)))


func record_current_round_started() -> void:
	if game == null or game.current_round == null or game.current_round.number <= 0:
		return

	public_history.clear()
	var retained_chat_events: Array[Dictionary] = []
	for event_data in public_table_events:
		if str(event_data.get("kind", "")) == "chat":
			retained_chat_events.append(event_data.duplicate(true))
	public_table_events.assign(retained_chat_events)
	var round := game.current_round
	var dealer_name := _get_player_name(round.dealer_index)
	public_history.append("%s. Сдающий: %s." % [_get_round_label(round), dealer_name])
	public_history.append("Козырь: %s." % round.get_trump_name())
	if _round_uses_bids(round.round_type):
		public_history.append("Первым заказывает: %s." % _get_player_name(round.current_player_index))
	else:
		public_history.append("Раздача без заказов. Первым ходит: %s." % _get_player_name(round.lead_player_index))


func start_next_round(
	cards_per_player: int,
	round_type: Round.RoundType,
	trump: Round.TrumpSuit,
	deal_cards_immediately := true
) -> bool:
	if game == null or game.current_round == null or game.current_round.state != Round.State.FINISHED:
		return false

	var previous_dealer_index := game.dealer_index
	game.advance_dealer()
	if not game.start_round(cards_per_player, round_type, trump, deal_cards_immediately):
		game.dealer_index = previous_dealer_index
		return false

	undo_action_records.clear()
	undo_request_counts_by_action_id.clear()
	_clear_pending_undo()
	undo_last_rejected_player_index = -1
	undo_rejection_visible_until_milliseconds = 0
	# Новая раздача — самостоятельная версия общего состояния. Это не даёт
	# клиенту применить позднюю команду из предыдущей раздачи.
	revision += 1
	return true


func _apply_bid_command(command) -> bool:
	if not command.payload.has("bid"):
		return false

	var cards_were_dealt := game.cards_are_dealt
	var bid := int(command.payload["bid"])
	if not game.place_bid(command.player_index, bid):
		return false

	public_history.append("%s заказывает %d." % [_get_player_name(command.player_index), bid])
	if not cards_were_dealt and game.cards_are_dealt:
		public_history.append("Все заказы сделаны. Карты розданы, начинается розыгрыш.")
	return true


func _apply_play_card_command(command) -> bool:
	if not command.payload.has("card_key"):
		return false

	var card_key := str(command.payload["card_key"])
	var card := _find_card_by_key(game.players[command.player_index].hand, card_key)
	if card == null:
		return false

	var joker_mode := int(command.payload.get("joker_mode", Trick.JokerMode.NONE))
	var declared_suit := int(command.payload.get("declared_suit", -1))
	var forced_card_rank := int(command.payload.get("forced_card_rank", Trick.ForcedCardRank.NONE))
	if not game.play_card(command.player_index, card, joker_mode, declared_suit, forced_card_rank):
		return false

	var trick_completed := game.active_trick == null and game.last_trick_winner_index >= 0
	var round_completed := game.is_round_complete()
	var player_name := _get_player_name(command.player_index)
	if card.is_joker:
		public_history.append("%s сыграл Джокером%s." % [player_name, _get_joker_history_suffix(joker_mode, declared_suit, forced_card_rank)])
	else:
		public_history.append("%s сыграл %s." % [player_name, card.get_card_name()])
	_append_public_table_event({
		"kind": "played_card",
		"actor_player_index": command.player_index,
		"card": _serialize_public_card(card),
		"trick_completed": trick_completed,
		"trick_winner_player_index": game.last_trick_winner_index if trick_completed else -1,
		"round_completed": round_completed,
		"round_number": game.current_round.number,
		"tricks_played": game.current_round.tricks_played
	})

	if trick_completed:
		public_history.append("Взятку забирает %s." % _get_player_name(game.last_trick_winner_index))
	if round_completed:
		var round_scores := game.finish_round()
		if not round_scores.is_empty():
			_record_completed_round(round_scores)
			public_history.append("Раздача завершена.")
	return true


func _apply_social_action_command(command) -> bool:
	var kind := str(command.payload.get("kind", ""))
	if kind not in ["reaction", "sticker", "soundpad", "chat"]:
		last_rejection_reason = "unsupported_social_action"
		return false

	var event := {
		"kind": kind,
		"actor_player_index": command.player_index
	}
	match kind:
		"reaction":
			var reaction := str(command.payload.get("reaction", ""))
			if reaction not in NETWORK_REACTIONS:
				last_rejection_reason = "unsupported_reaction"
				return false
			event["reaction"] = reaction
		"sticker":
			var target_player_index := int(command.payload.get("target_player_index", -1))
			var sticker := str(command.payload.get("sticker", ""))
			if target_player_index < 0 or target_player_index >= game.players.size() or target_player_index == command.player_index:
				last_rejection_reason = "invalid_sticker_target"
				return false
			if sticker not in NETWORK_STICKERS:
				last_rejection_reason = "unsupported_sticker"
				return false
			event["target_player_index"] = target_player_index
			event["sticker"] = sticker
		"soundpad":
			var sound_id := str(command.payload.get("sound_id", ""))
			var allowed_soundpad_paths: PackedStringArray = (
				PublicSoundpadManifest.PATHS
				if OS.has_feature("public_release")
				else SoundpadManifest.PATHS
			)
			if sound_id.is_empty() or sound_id not in allowed_soundpad_paths:
				last_rejection_reason = "unsupported_sound"
				return false
			event["sound_id"] = sound_id
		"chat":
			var message := _sanitize_chat_message(str(command.payload.get("message", "")))
			if message.is_empty():
				last_rejection_reason = "empty_chat_message"
				return false
			if message.length() > CHAT_MESSAGE_MAX_LENGTH:
				last_rejection_reason = "chat_message_too_long"
				return false
			if not _try_consume_chat_message(command.player_index):
				return false
			event["message"] = message
			event["sent_at_milliseconds"] = Time.get_ticks_msec()

	if kind != "chat" and not _try_consume_social_action(command.player_index, kind):
		return false
	_append_public_table_event(event)
	return true


func _sanitize_chat_message(message: String) -> String:
	return message.replace("\r", " ").replace("\n", " ").replace("\t", " ").strip_edges()


func _try_consume_chat_message(player_index: int) -> bool:
	var now := Time.get_ticks_msec()
	var last_message_milliseconds := int(last_chat_message_milliseconds_by_player.get(player_index, -CHAT_MESSAGE_COOLDOWN_MILLISECONDS))
	if now - last_message_milliseconds < CHAT_MESSAGE_COOLDOWN_MILLISECONDS:
		last_rejection_reason = "chat_cooldown"
		return false
	last_chat_message_milliseconds_by_player[player_index] = now
	return true


func _try_consume_social_action(player_index: int, kind: String) -> bool:
	var player_state: Dictionary = social_action_state_by_player.get(player_index, {})
	var action_state: Dictionary = player_state.get(kind, {})
	var now := Time.get_ticks_msec()
	var cooldown_until := int(action_state.get("cooldown_until", 0))
	if cooldown_until > now:
		last_rejection_reason = "social_cooldown"
		return false

	var uses := int(action_state.get("uses", 0)) + 1
	if uses >= SOCIAL_ACTION_USE_LIMIT:
		action_state = {"uses": 0, "cooldown_until": now + SOCIAL_ACTION_COOLDOWN_MILLISECONDS}
	else:
		action_state = {"uses": uses, "cooldown_until": 0}
	player_state[kind] = action_state
	social_action_state_by_player[player_index] = player_state
	return true


func _append_public_table_event(event_data: Dictionary) -> void:
	var event := event_data.duplicate(true)
	event["event_id"] = next_public_table_event_id
	next_public_table_event_id += 1
	public_table_events.append(event)
	if public_table_events.size() > MAX_PUBLIC_TABLE_EVENTS:
		public_table_events.pop_front()


func _serialize_public_card(card: Card) -> Dictionary:
	if card == null:
		return {}
	return {
		"suit": card.suit,
		"rank": card.rank,
		"is_joker": card.is_joker,
		"card_key": _get_card_key(card)
	}


func _record_completed_round(round_scores: Array[int]) -> void:
	if game == null or game.current_round == null:
		return

	var player_results: Array[Dictionary] = []
	for player_index in game.players.size():
		var player := game.players[player_index]
		player_results.append({
			"bid": player.bid,
			"tricks_taken": player.tricks_taken,
			"round_score": round_scores[player_index],
			"jokers_dealt": int(game.jokers_dealt_this_round[player_index])
		})

	completed_round_history.append({
		"round_number": game.current_round.number,
		"round_label": _get_round_label(game.current_round),
		"trump_name": game.current_round.get_trump_name(),
		"uses_bids": _round_uses_bids(game.current_round.round_type),
		"players": player_results
	})


func _round_uses_bids(round_type: Round.RoundType) -> bool:
	return round_type != Round.RoundType.GOLDEN and round_type != Round.RoundType.MISERE


func _get_round_label(round: Round) -> String:
	match round.round_type:
		Round.RoundType.DARK:
			return "Тёмная раздача %d" % round.number
		Round.RoundType.NO_TRUMP:
			return "Бескозырная раздача %d" % round.number
		Round.RoundType.GOLDEN:
			return "Золотая раздача %d" % round.number
		Round.RoundType.MISERE:
			return "Мизерная раздача %d" % round.number
		_:
			return "Обычная раздача %d · %d %s" % [round.number, round.cards_per_player, _get_cards_word(round.cards_per_player)]


func _get_cards_word(count: int) -> String:
	if count == 1:
		return "карта"
	if count >= 2 and count <= 4:
		return "карты"
	return "карт"


func _get_player_name(player_index: int) -> String:
	if game == null or player_index < 0 or player_index >= game.players.size():
		return "Игрок"
	return game.players[player_index].display_name


func _get_joker_history_suffix(joker_mode: int, declared_suit: int, forced_card_rank: int) -> String:
	var suit_symbol := _get_suit_symbol(declared_suit)
	if forced_card_rank == Trick.ForcedCardRank.HIGHEST:
		return ": %s, кладите старшую" % suit_symbol
	if forced_card_rank == Trick.ForcedCardRank.LOWEST:
		return ": %s, кладите младшую" % suit_symbol
	if joker_mode == Trick.JokerMode.JOKER_WINS:
		return ": Джокер забирает"
	if joker_mode == Trick.JokerMode.NORMAL_CARD_WINS:
		return ": Джокер сброшен"
	return ""


func _get_suit_symbol(suit: int) -> String:
	match suit:
		Card.Suit.CLUBS:
			return "♣"
		Card.Suit.SPADES:
			return "♠"
		Card.Suit.HEARTS:
			return "♥"
		Card.Suit.DIAMONDS:
			return "♦"
		_:
			return "масть не выбрана"


func _find_card_by_key(hand: Array[Card], card_key: String) -> Card:
	for card in hand:
		if _get_card_key(card) == card_key:
			return card
	return null


func _get_card_key(card: Card) -> String:
	if card.is_joker:
		return "joker"
	return "%d_%d" % [card.suit, card.rank]


func _create_result(accepted: bool, reason: String, actor_player_index: int) -> Dictionary:
	return {
		"accepted": accepted,
		"reason": reason,
		"revision": revision,
		"actor_player_index": actor_player_index
	}
