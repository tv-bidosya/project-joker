extends RefCounted

const FIVE_STANDARD := "five_standard"
const FIVE_TURBO := "five_turbo"
const SIX_STANDARD := "six_standard"
const SIX_TURBO := "six_turbo"
const SUITS := [Round.TrumpSuit.CLUBS, Round.TrumpSuit.SPADES, Round.TrumpSuit.HEARTS, Round.TrumpSuit.DIAMONDS, Round.TrumpSuit.NONE]
const SPECIAL_TYPES := [Round.RoundType.DARK, Round.RoundType.NO_TRUMP, Round.RoundType.GOLDEN, Round.RoundType.MISERE]
const BLOCK_COUNT := 5


static func seats(mode: String) -> int:
	match mode:
		FIVE_STANDARD, FIVE_TURBO: return 5
		SIX_STANDARD, SIX_TURBO: return 6
	return 0


static func accepts(mode: String) -> bool:
	return seats(mode) > 0


static func round_count(mode: String) -> int:
	var count := seats(mode)
	if count == 0:
		return 0
	var ramp := 0 if mode in [FIVE_TURBO, SIX_TURBO] else floori(36.0 / float(count)) - 1
	return ramp + BLOCK_COUNT * (1 + SPECIAL_TYPES.size())


static func round_plan(mode: String, number: int) -> Dictionary:
	var count := seats(mode)
	if number < 1 or number > round_count(mode):
		return {}
	@warning_ignore("integer_division")
	var full_hand := 36 / count
	var ramp := 0 if mode in [FIVE_TURBO, SIX_TURBO] else full_hand - 1
	var normal_count := ramp + BLOCK_COUNT
	var offset := number - 1
	var stage_number := number
	var stage_count := normal_count
	var cards := full_hand
	var trump: int = Round.TrumpSuit.RANDOM
	var round_type: int = Round.RoundType.NORMAL
	if offset < ramp:
		cards = number
	elif offset < normal_count:
		if count == 6:
			trump = SUITS[offset - ramp]
	else:
		var special := offset - normal_count
		round_type = SPECIAL_TYPES[floori(float(special) / float(BLOCK_COUNT))]
		stage_number = special % BLOCK_COUNT + 1
		stage_count = BLOCK_COUNT
		trump = Round.TrumpSuit.NONE if round_type == Round.RoundType.NO_TRUMP else SUITS[stage_number - 1]
	return {
		"cards_per_player": cards, "round_type": round_type, "trump": trump,
		"deal_cards_immediately": round_type != Round.RoundType.DARK,
		"uses_bids": round_type not in [Round.RoundType.GOLDEN, Round.RoundType.MISERE],
		"stage_number": stage_number, "stage_count": stage_count
	}
