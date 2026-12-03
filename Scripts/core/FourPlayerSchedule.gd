extends RefCounted

## Versioned wire mode identifiers. Classic and 2×2 share the original schedule.
const CLASSIC := "classic"
const TEAMS := "teams_2v2"
const TURBO := "four_turbo"
const EXTENDED := "four_extended"
const SUITS := [Round.TrumpSuit.CLUBS, Round.TrumpSuit.SPADES, Round.TrumpSuit.HEARTS, Round.TrumpSuit.DIAMONDS, Round.TrumpSuit.NONE]
const STAGES := [Round.RoundType.NORMAL, Round.RoundType.DARK, Round.RoundType.NO_TRUMP, Round.RoundType.GOLDEN, Round.RoundType.MISERE]
const CLASSIC_COUNTS := [13, 5, 4, 5, 5]
const TURBO_COUNTS := [7, 4, 4, 4, 4]
const EXTENDED_COUNTS := [21, 4, 4, 4, 4]
const CLASSIC_TOTAL := 32
const TURBO_TOTAL := 23
const EXTENDED_TOTAL := 37

static func normalize(mode: String) -> String:
	return mode if mode == TEAMS or is_casual_only(mode) else CLASSIC

static func is_casual_only(mode: String) -> bool:
	return mode == TURBO or mode == EXTENDED

static func _stage_counts(mode: String) -> Array:
	match mode:
		TURBO: return TURBO_COUNTS
		EXTENDED: return EXTENDED_COUNTS
		_: return CLASSIC_COUNTS

static func round_count(mode: String) -> int:
	match mode:
		TURBO: return TURBO_TOTAL
		EXTENDED: return EXTENDED_TOTAL
		_: return CLASSIC_TOTAL

static func stage_start(mode: String, round_type: int) -> int:
	var stage_index := STAGES.find(round_type)
	if stage_index < 0:
		return -1
	var counts := _stage_counts(mode)
	var number := 1
	for index in stage_index:
		number += int(counts[index])
	return number

static func round_plan(mode: String, number: int) -> Dictionary:
	if number < 1 or number > round_count(mode):
		return {}
	var counts := _stage_counts(mode)
	var offset := number - 1
	var stage := 0
	while offset >= int(counts[stage]):
		offset -= int(counts[stage])
		stage += 1
	var round_type: int = STAGES[stage]
	var cards := 9
	var trump: int = Round.TrumpSuit.NONE
	if round_type == Round.RoundType.NORMAL:
		var ramp := 2 if mode == TURBO else 8
		if offset < ramp:
			cards = (7 if mode == TURBO else 1) + offset
			trump = Round.TrumpSuit.RANDOM
		elif mode == EXTENDED and offset >= ramp + SUITS.size():
			cards = 21 - offset
			trump = Round.TrumpSuit.RANDOM
		else:
			trump = SUITS[offset - ramp]
	elif round_type != Round.RoundType.NO_TRUMP:
		trump = SUITS[offset]
	return {
		"cards_per_player": cards,
		"round_type": round_type,
		"trump": trump,
		"deal_cards_immediately": round_type != Round.RoundType.DARK,
		"uses_bids": round_type != Round.RoundType.GOLDEN and round_type != Round.RoundType.MISERE,
		"stage_number": offset + 1,
		"stage_count": int(counts[stage]),
	}
