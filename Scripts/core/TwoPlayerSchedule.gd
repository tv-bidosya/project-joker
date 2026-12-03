extends RefCounted

## Two-seat schedule data. The four-seat server does not advertise these yet.
const STANDARD := "duel_standard"
const TURBO := "duel_turbo"
const SEAT_COUNT := 2
const FULL_HAND := 18
const SUITS := [Round.TrumpSuit.CLUBS, Round.TrumpSuit.SPADES, Round.TrumpSuit.HEARTS, Round.TrumpSuit.DIAMONDS, Round.TrumpSuit.NONE]
const STAGES := [Round.RoundType.NORMAL, Round.RoundType.DARK, Round.RoundType.NO_TRUMP, Round.RoundType.GOLDEN, Round.RoundType.MISERE]
const STANDARD_RAMP := 1
const TURBO_RAMP := 10
const SPECIAL_DEALS := 4

static func round_count(mode: String) -> int:
	var first_hand := _first_hand(mode)
	return 0 if first_hand < 1 else FULL_HAND - first_hand + _full_series_count(mode) + SPECIAL_DEALS * (STAGES.size() - 1)

static func round_plan(mode: String, number: int) -> Dictionary:
	if number < 1 or number > round_count(mode):
		return {}
	var first_hand := _first_hand(mode)
	var ramp_size := FULL_HAND - first_hand
	var normal_count := ramp_size + _full_series_count(mode)
	var offset := number - 1
	var cards := FULL_HAND
	var trump: int = Round.TrumpSuit.NONE
	var round_type: int = Round.RoundType.NORMAL
	var stage_number := offset + 1
	var stage_count := normal_count
	if offset < ramp_size:
		cards = first_hand + offset
		trump = Round.TrumpSuit.RANDOM
	elif offset < normal_count:
		trump = SUITS[offset - ramp_size]
	else:
		var special_offset := offset - normal_count
		round_type = STAGES[1 + floori(float(special_offset) / SPECIAL_DEALS)]
		stage_number = special_offset % SPECIAL_DEALS + 1
		stage_count = SPECIAL_DEALS
		if round_type != Round.RoundType.NO_TRUMP:
			trump = SUITS[stage_number - 1]
	return {
		"cards_per_player": cards, "round_type": round_type, "trump": trump,
		"deal_cards_immediately": round_type != Round.RoundType.DARK,
		"uses_bids": round_type not in [Round.RoundType.GOLDEN, Round.RoundType.MISERE],
		"stage_number": stage_number, "stage_count": stage_count
	}

static func _first_hand(mode: String) -> int:
	match mode:
		STANDARD: return STANDARD_RAMP
		TURBO: return TURBO_RAMP
		_: return -1

static func is_duel(mode: String) -> bool:
	return mode == STANDARD or mode == TURBO


static func _full_series_count(mode: String) -> int:
	return 4 if mode == TURBO else 5
