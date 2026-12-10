extends Control

const PhoneTable = preload("res://Scripts/ui/MobileTableLayout.gd")


const WideSchedule = preload("res://Scripts/core/WidePlayerSchedule.gd")
const DuelSchedule = preload("res://Scripts/core/TwoPlayerSchedule.gd")
const TrioSchedule = preload("res://Scripts/core/ThreePlayerSchedule.gd")
const PLAYER_NAMES := ["Андрей", "Rhysand", "Azriel", "Cassian"]
const HUMAN_PLAYER_INDEX := 0
const FourPlayerSchedule = preload("res://Scripts/core/FourPlayerSchedule.gd")
const NORMAL_ROUND_COUNT := 13
const DARK_ROUND_COUNT := 5
const NO_TRUMP_ROUND_COUNT := 4
const GOLDEN_ROUND_COUNT := 5
const MISERE_ROUND_COUNT := 5
const TOTAL_ROUND_COUNT := NORMAL_ROUND_COUNT + DARK_ROUND_COUNT + NO_TRUMP_ROUND_COUNT + GOLDEN_ROUND_COUNT + MISERE_ROUND_COUNT
const CARD_FLY_DURATION := 0.32
const TRICK_WINNER_HOLD_DURATION := 1.2
const TRICK_COLLECTION_DURATION := 0.3
const BOT_SPEED_COUNT := 3
const BOT_DIFFICULTY_COUNT := 3
const SOUND_VOLUME_COUNT := 4
const MUSIC_VOLUME_COUNT := 4
const MUSIC_TRACK_COUNT := 3
const MAX_CUSTOM_MUSIC_FILE_SIZE_BYTES := 40 * 1024 * 1024
const MAX_PLAYER_NAME_LENGTH := 16
const MAX_MUSIC_TITLE_LENGTH := 26
const MAX_SOUNDPAD_TITLE_LENGTH := 20
const MUSIC_PLAYLIST_PAGE_SIZE := 25
const PROFILE_PLAYLIST_PREVIEW_COUNT := 20
const MAX_SOUNDPAD_FILE_SIZE_BYTES := 2 * 1024 * 1024
const MAX_SOUNDPAD_CLIP_DURATION_SECONDS := 25.0
const SOUNDPAD_MANIFEST_SCRIPT_PATH := "res://Assets/Soundboard/soundpad_manifest.gd"
const SoundpadManifest = preload("res://Assets/Soundboard/soundpad_manifest.gd")
const PublicSoundpadManifest = preload("res://Assets/PublicSoundboard/public_soundpad_manifest.gd")
const NetworkSnapshot = preload("res://Scripts/core/MatchStateSnapshot.gd")
const NetworkCommand = preload("res://Scripts/core/MatchCommand.gd")
const NetworkHost = preload("res://Scripts/core/LocalMatchHost.gd")
const LoopbackNetwork = preload("res://Scripts/core/LoopbackNetworkTest.gd")
const SteamBridge = preload("res://Scripts/core/SteamBridge.gd")
const SteamP2PMatch = preload("res://Scripts/core/SteamP2PMatch.gd")
const RemoteEnetMatchResource = preload("res://Scripts/core/RemoteEnetMatch.gd")
const RewardCatalogResource = preload("res://Scripts/core/RewardCatalog.gd")
const REMOTE_GAME_SERVER_HOST := "130.61.155.173"
const REMOTE_GAME_SERVER_PORT := 8765
const BotMonteCarloStrategy = preload("res://Scripts/core/BotMonteCarloStrategy.gd")
const CardArtworkResource = preload("res://Scripts/ui/CardArtwork.gd")
const MobileHandInputResource = preload("res://Scripts/ui/MobileHandInput.gd")
const CornerBidFanResource = preload("res://Scripts/ui/CornerBidFan.gd")
const Dice3DViewResource = preload("res://Scripts/ui/Dice3DView.gd")
const RoundResultsCountdownBorderResource = preload("res://Scripts/ui/RoundResultsCountdownBorder.gd")
const MenuBackgroundEffectsResource = preload("res://Scripts/ui/MenuBackgroundEffects.gd")
const MenuUiThemeResource = preload("res://Scripts/ui/MenuUiTheme.gd")
const FLUENT_EMOJI_LICENSE = preload("res://Assets/Social/FluentEmoji3D/license_notice.gd")
const JOKER_CELEBRATION_TEXTURE = preload("res://Assets/Effects/Joker/laughing_jester_middle_fingers.png")
const MENU_BACKGROUND_DAY_TEXTURE_PATH := "res://Assets/UI/menu_card_salon_day_v4.png"
const MENU_BACKGROUND_NIGHT_TEXTURE_PATH := "res://Assets/UI/menu_card_salon_night_v2.png"
const MENU_BACKGROUND_NIGHT_CITY_TEXTURE_PATH := "res://Assets/UI/menu_night_city_v3.png"
const STUDIO_SPLASH_TEXTURE_PATH := "res://Assets/Brand/bds_games_splash.png"
const MENU_DAY_START_HOUR := 6
const MENU_NIGHT_START_HOUR := 18
const SCORE_SHEET_NUMBER_COLUMN_WIDTH := 32.0
const SCORE_SHEET_MODE_COLUMN_WIDTH := 120.0
const SCORE_SHEET_CARDS_COLUMN_WIDTH := 36.0
const SCORE_SHEET_TRUMP_COLUMN_WIDTH := 86.0
const SCORE_SHEET_BID_COLUMN_WIDTH := 100.0
const SCORE_SHEET_TRICKS_COLUMN_WIDTH := 94.0
const SCORE_SHEET_SCORE_COLUMN_WIDTH := 114.0
const SCORE_SHEET_PLAYER_GROUP_WIDTH := 316.0
const ROUND_RESULTS_PANEL_MIN_WIDTH := 420.0
const ROUND_RESULTS_PANEL_MAX_WIDTH := 760.0
const ROUND_RESULTS_PANEL_HORIZONTAL_PADDING := 56.0
const ROUND_RESULTS_PANEL_TOP := 270.0
const ROUND_RESULTS_PANEL_FIXED_HEIGHT := 92.0
const ROUND_RESULTS_PANEL_ROW_HEIGHT := 26.0
const NETWORK_NEXT_ROUND_AUTO_START_SECONDS := 30.0
const INACTIVITY_AUTO_TURN_DELAY_SECONDS := 90.0
const AUTO_TURN_DURATION_SECONDS := 45.0
const LAST_CARD_AUTO_PLAY_DELAY_SECONDS := 5.0
const REACTION_DISPLAY_DURATION := 1.25
const SOUNDPAD_BUBBLE_DISPLAY_DURATION := 1.6
const CHAT_NOTIFICATION_DISPLAY_DURATION := 1.5
const STICKER_FLY_DURATION := 0.62
const STICKER_HOLD_DURATION := 6.0
const AVATAR_ACTION_HIDE_DELAY_SECONDS := 1.8
const STICKER_PICKER_IDLE_CLOSE_SECONDS := 5.0
const SOCIAL_ACTION_USE_LIMIT := 3
const SOCIAL_ACTION_COOLDOWN_SECONDS := 120.0
const CHAT_LOCAL_SEND_COOLDOWN_MILLISECONDS := 800
const CHAT_VISIBLE_MESSAGE_LIMIT := 40
const BUILT_IN_AVATAR_COUNT := 4
const CUSTOM_AVATAR_INDEX := BUILT_IN_AVATAR_COUNT
const HUMAN_AVATAR_COUNT := BUILT_IN_AVATAR_COUNT + 1
const GAME_VERSION := "0.6.15"
# Внутренний просмотр отчётов доступен только при запуске из редактора и может
# быть дополнительно отключён этим переключателем. Создание отчёта игроком не зависит от него.
const PERSISTENT_SETTINGS_PATH := "user://project_joker_settings.cfg"
const AUDIO_DEFAULTS_VERSION := 1
const SESSION_SAVE_PATH := "user://project_joker_session.save"
const SESSION_SAVE_VERSION := 1
const CUSTOM_PROFILE_AVATAR_PATH := "user://project_joker_profile_avatar.png"
const BUG_REPORT_FORMAT_VERSION := 1
const BUG_REPORT_DIRECTORY_PATH := "user://ProjectJokerReports"
const BUG_REPORT_FILE_EXTENSION := "pjreport"
const BUG_REPORT_TIMELINE_LIMIT := 8
const UNDO_REQUESTS_PER_DECISION_LIMIT := 2
const LOCAL_UNDO_VOTE_INTERVAL_SECONDS := 0.28
const LOCAL_UNDO_VOTE_RESULT_HOLD_SECONDS := 0.45
const FIRST_TURN_ROLL_BOT_REROLL_DELAY_SECONDS := 1.8
const TURN_REMINDER_DELAY_SECONDS := 10.0
const UNSET_SCORE_DISPLAY := -2147483648
const SUPPORTED_INTERFACE_LOCALES := ["uk", "en", "pl", "be", "kz", "ru"]
const INTERFACE_LOCALE_NAMES := {
	"uk": "Українська",
	"en": "English",
	"pl": "Polski",
	"be": "Беларуская",
	"kz": "Қазақша",
	"ru": "Русский · прототип",
}
const TABLE_FELT_NAMES := ["Классическое зелёное", "Синее", "Бордовое"]
const TABLE_SURROUND_NAMES := ["Тёмно-зелёный", "Тёмный орех", "Светлый дуб", "Тёмный клуб", "Тёплая ткань"]
const MENU_BACKGROUND_THEME_NAMES := ["Автоматически по времени", "Постоянный день", "Постоянный вечер", "Ночной город"]
const MENU_UI_THEME_NAMES := ["Классический изумруд", "Ночной город · синий"]
const MENU_BUTTON_STYLE_NAMES := ["Классические кнопки", "Объёмные кнопки"]
const TABLE_SURROUND_SHADER_CODE := """
shader_type canvas_item;
render_mode unshaded;

uniform vec4 base_color : source_color = vec4(0.008, 0.05, 0.032, 1.0);
uniform int pattern_kind = 0;

float hash(vec2 point) {
	return fract(sin(dot(point, vec2(127.1, 311.7))) * 43758.5453);
}

void fragment() {
	vec2 point = UV;
	float detail = 0.0;
	if (pattern_kind == 1) {
		float grain = sin(point.y * 190.0 + sin(point.x * 23.0) * 5.0);
		float pores = hash(floor(point * vec2(95.0, 280.0))) - 0.5;
		detail = grain * 0.055 + pores * 0.025;
	} else if (pattern_kind == 2) {
		float threads = sin(point.x * 540.0) * sin(point.y * 420.0);
		detail = threads * 0.022;
	} else if (pattern_kind == 3) {
		float club_glow = 1.0 - smoothstep(0.0, 0.72, distance(point, vec2(0.5)));
		detail = club_glow * 0.055 - 0.025;
	}
	float vignette = 1.0 - smoothstep(0.18, 0.78, distance(point, vec2(0.5)));
	vec3 color = base_color.rgb * (0.88 + vignette * 0.12 + detail);
	COLOR = vec4(color, base_color.a);
}
"""
const AVATAR_TURN_GLOW_SHADER_CODE := """
shader_type canvas_item;
render_mode unshaded;

float rounded_box_sdf(vec2 point, vec2 half_size, float radius) {
	vec2 offset = abs(point) - half_size + vec2(radius);
	return length(max(offset, vec2(0.0))) + min(max(offset.x, offset.y), 0.0) - radius;
}

void fragment() {
	vec2 point = (UV - vec2(0.5)) * 2.0;
	float frame_distance = rounded_box_sdf(point, vec2(0.84), 0.15);
	float ring = 1.0 - smoothstep(0.025, 0.065, abs(frame_distance));
	float halo = 1.0 - smoothstep(0.055, 0.19, abs(frame_distance));
	float angle = (atan(point.y, point.x) + PI) / TAU;
	float sweep = pow(max(cos((angle - TIME * 0.32) * TAU), 0.0), 18.0);
	float sparkle = pow(max(cos((angle + TIME * 0.18) * TAU * 3.0), 0.0), 28.0);
	float pulse = 0.84 + 0.16 * sin(TIME * 4.2);
	vec3 deep_gold = vec3(1.0, 0.48, 0.04);
	vec3 pale_gold = vec3(1.0, 0.98, 0.68);
	vec3 color = mix(deep_gold, pale_gold, clamp(sweep + sparkle * 0.45, 0.0, 1.0));
	float alpha = clamp(
		ring * (0.64 + sweep * 0.78 + sparkle * 0.34)
		+ halo * (0.08 + sweep * 0.18),
		0.0,
		1.0
	) * pulse;
	COLOR = vec4(color, alpha);
}
"""
const SOCIAL_EMOJI_SHINE_SHADER_CODE := """
shader_type canvas_item;
render_mode unshaded;

uniform float shine_progress = -0.5;

void fragment() {
	vec4 source = texture(TEXTURE, UV);
	float diagonal = UV.x + UV.y;
	float shine = 1.0 - smoothstep(0.0, 0.11, abs(diagonal - shine_progress));
	vec3 lit_color = source.rgb + vec3(0.34, 0.29, 0.18) * shine * source.a;
	COLOR = vec4(lit_color, source.a);
}
"""
const JOKER_CELEBRATION_GLOW_SHADER_CODE := """
shader_type canvas_item;
render_mode unshaded;

void fragment() {
	vec2 point = UV - vec2(0.5);
	float radius = length(point);
	float halo = 1.0 - smoothstep(0.08, 0.5, radius);
	float angle = atan(point.y, point.x);
	float rays = pow(max(cos(angle * 10.0 - TIME * 2.4), 0.0), 10.0);
	float pulse = 0.82 + 0.18 * sin(TIME * 6.0);
	float alpha = (halo * 0.34 + halo * rays * 0.28) * pulse;
	COLOR = vec4(1.0, 0.66, 0.12, alpha);
}
"""
const FLUENT_EMOJI_TEXTURE_PATHS := {
	"😄": "res://Assets/Social/FluentEmoji3D/beaming_face_with_smiling_eyes_3d.png",
	"😂": "res://Assets/Social/FluentEmoji3D/face_with_tears_of_joy_3d.png",
	"🤣": "res://Assets/Social/FluentEmoji3D/rolling_on_the_floor_laughing_3d.png",
	"😍": "res://Assets/Social/FluentEmoji3D/smiling_face_with_heart-eyes_3d.png",
	"😘": "res://Assets/Social/FluentEmoji3D/face_blowing_a_kiss_3d.png",
	"😎": "res://Assets/Social/FluentEmoji3D/smiling_face_with_sunglasses_3d.png",
	"🤔": "res://Assets/Social/FluentEmoji3D/thinking_face_3d.png",
	"👏": "res://Assets/Social/FluentEmoji3D/clapping_hands_3d_default.png",
	"😮": "res://Assets/Social/FluentEmoji3D/face_with_open_mouth_3d.png",
	"😢": "res://Assets/Social/FluentEmoji3D/crying_face_3d.png",
	"😡": "res://Assets/Social/FluentEmoji3D/pouting_face_3d.png",
	"🤬": "res://Assets/Social/FluentEmoji3D/face_with_symbols_on_mouth_3d.png",
	"😈": "res://Assets/Social/FluentEmoji3D/smiling_face_with_horns_3d.png",
	"🤡": "res://Assets/Social/FluentEmoji3D/clown_face_3d.png",
	"🤦": "res://Assets/Social/FluentEmoji3D/person_facepalming_3d_default.png",
	"🤷": "res://Assets/Social/FluentEmoji3D/person_shrugging_3d_default.png",
	"👍": "res://Assets/Social/FluentEmoji3D/thumbs_up_3d_default.png",
	"👎": "res://Assets/Social/FluentEmoji3D/thumbs_down_3d_default.png",
	"🔥": "res://Assets/Social/FluentEmoji3D/fire_3d.png",
	"🖕": "res://Assets/Social/FluentEmoji3D/middle_finger_3d_default.png",
	"🍫": "res://Assets/Social/FluentEmoji3D/chocolate_bar_3d.png",
	"☕": "res://Assets/Social/FluentEmoji3D/hot_beverage_3d.png",
	"🍺": "res://Assets/Social/FluentEmoji3D/beer_mug_3d.png",
	"💋": "res://Assets/Social/FluentEmoji3D/kiss_mark_3d.png",
	"♥": "res://Assets/Social/FluentEmoji3D/red_heart_3d.png",
	"🌹": "res://Assets/Social/FluentEmoji3D/rose_3d.png",
	"🍰": "res://Assets/Social/FluentEmoji3D/shortcake_3d.png",
	"🧸": "res://Assets/Social/FluentEmoji3D/teddy_bear_3d.png",
	"🏆": "res://Assets/Social/FluentEmoji3D/trophy_3d.png",
	"💩": "res://Assets/Social/FluentEmoji3D/pile_of_poo_3d.png"
}


enum HandSortMode {
	BY_SUIT,
	TRUMPS_LEFT
}


enum BotDifficulty {
	EASY,
	NORMAL,
	HARD
}


enum SoundEffect {
	DEAL,
	CARD,
	TRICK,
	TURN_START,
	TURN_REMINDER,
	TURN_REMINDER_URGENT
}


enum SocialAction {
	REACTION,
	STICKER,
	SOUNDPAD
}


enum UndoVoteState {
	NONE,
	APPROVED,
	REJECTED
}


enum TableFeltTheme {
	GREEN,
	BLUE,
	BURGUNDY
}


enum TableSurroundTheme {
	DARK_GREEN,
	DARK_WALNUT,
	LIGHT_OAK,
	DARK_CLUB,
	WARM_FABRIC
}


enum MenuBackgroundTheme {
	AUTO,
	DAY,
	EVENING,
	NIGHT_CITY,
}


enum MenuUiThemeStyle {
	CLASSIC_EMERALD,
	NIGHT_CITY_BLUE,
}


enum MenuButtonStyle {
	CLASSIC,
	LUXURY_BEVELED,
}


enum OnlineHubTab {
	OPEN_TABLES,
	CREATE_ROOM,
	MY_GAMES
}


@onready var phase_label: Label = %PhaseLabel
@onready var trump_label: RichTextLabel = %TrumpLabel
@onready var background: ColorRect = %Background
@onready var players_container: Control = %PlayersContainer
@onready var table_panel: PanelContainer = %TablePanel
@onready var deck_visual: Control = %DeckVisual
@onready var table_label: Label = %TableLabel
@onready var trick_slots: Control = %TrickSlots
@onready var action_label: Label = %ActionLabel
@onready var round_history_toggle_button: Button = %RoundHistoryToggleButton
@onready var round_history_panel: PanelContainer = %RoundHistoryPanel
@onready var round_history_scroll: ScrollContainer = %RoundHistoryScroll
@onready var score_sheet_scroll: ScrollContainer = %ScoreSheetScroll
@onready var history_label: RichTextLabel = %HistoryLabel
@onready var music_player_panel: PanelContainer = %MusicPlayerPanel
@onready var music_track_label: Label = %MusicTrackLabel
@onready var music_previous_button: Button = %MusicPreviousButton
@onready var music_play_pause_button: Button = %MusicPlayPauseButton
@onready var music_next_button: Button = %MusicNextButton
@onready var music_playlist_button: Button = %MusicPlaylistButton
@onready var music_add_button: Button = %MusicAddButton
@onready var round_results_panel: PanelContainer = %RoundResultsPanel
@onready var round_results_title_panel: PanelContainer = %RoundResultsTitlePanel
@onready var round_results_title: Label = %RoundResultsTitle
@onready var round_results_label: RichTextLabel = %RoundResultsLabel
@onready var first_turn_roll_panel: PanelContainer = %FirstTurnRollPanel
@onready var first_turn_roll_title: Label = %FirstTurnRollTitle
@onready var first_turn_roll_subtitle: Label = %FirstTurnRollSubtitle
@onready var first_turn_roll_grid: GridContainer = %FirstTurnRollGrid
@onready var first_turn_roll_status: Label = %FirstTurnRollStatus
@onready var first_turn_roll_button: Button = %FirstTurnRollButton
@onready var bid_controls: GridContainer = %BidControls
@onready var joker_controls: GridContainer = %JokerControls
@onready var hand_container: HBoxContainer = %HandContainer
@onready var hand_sort_by_suit_button: Button = %HandSortBySuitButton
@onready var hand_sort_trumps_left_button: Button = %HandSortTrumpsLeftButton
@onready var undo_button: Button = %UndoButton
@onready var score_sheet_toggle_button: Button = %ScoreSheetToggleButton
@onready var score_sheet_panel: PanelContainer = %ScoreSheetPanel
@onready var score_sheet_title: Label = %ScoreSheetTitle
@onready var score_sheet_grid: GridContainer = %ScoreSheetGrid
@onready var final_results_label: Label = %FinalResultsLabel
@onready var next_round_button: Button = %NextRoundButton
@onready var pause_menu_button: Button = %PauseMenuButton
@onready var table_margin: MarginContainer = $Margin
@onready var table_header: HBoxContainer = $Margin/TablePanel/TableContent/Header
@onready var hand_header: HBoxContainer = $Margin/TablePanel/TableContent/HandHeader


var game := Game.new(PLAYER_NAMES)
var steam_bridge: RefCounted = SteamBridge.new()
var steam_lobby_status_label: Label
var steam_lobby_details_label: Label
var steam_lobby_members_label: Label
var steam_lobby_bot_difficulty_selector: OptionButton
var steam_lobby_history_mode_selector: OptionButton
var steam_lobby_team_selector: OptionButton
var steam_lobby_team_name_edit: LineEdit
var steam_lobby_team_name_button: Button
var steam_lobby_kick_controls: VBoxContainer
var steam_p2p_status_label: Label
var steam_reconnect_controls: VBoxContainer
var steam_lobby_create_button: Button
var steam_lobby_invite_button: Button
var steam_lobby_ready_button: Button
var steam_p2p_prepare_button: Button
var steam_p2p_prepare_with_bots_button: Button
var steam_p2p_start_round_button: Button
var steam_p2p_open_table_button: Button
var steam_lobby_leave_button: Button
var online_hub_tab: OnlineHubTab = OnlineHubTab.OPEN_TABLES
var online_hub_is_open := false
var online_lobby_visibility_selector: OptionButton
var online_match_mode_selector: OptionButton
var online_team_one_name_edit: LineEdit
var online_friend_room_code_edit: LineEdit
var online_friend_room_password_edit: LineEdit
var online_invite_feedback := ""
var active_online_lobby_id := 0
var active_online_host_steam_id := 0
var active_online_match_started := false
var pending_online_reconnect := false
var player_labels: Array[Label] = []
var player_stats_labels: Array[RichTextLabel] = []
var player_score_labels: Array[Label] = []
var player_panels: Array[PanelContainer] = []
var avatar_badges: Array[PanelContainer] = []
var avatar_images: Array[TextureRect] = []
var avatar_labels: Array[Label] = []
var avatar_turn_labels: Array[Label] = []
var avatar_turn_glows: Array[ColorRect] = []
var avatar_action_trays: Array[HBoxContainer] = []
var avatar_action_tray_tweens: Dictionary = {}
var avatar_action_hide_generations: Dictionary = {}
var avatar_mute_buttons: Array[Button] = []
var avatar_gift_buttons: Array[Button] = []
var avatar_soundpad_indicators: Array[TextureRect] = []
var avatar_turn_timer_indicators: Array[TurnTimerIndicator] = []
var avatar_mute_hovered_slots: Dictionary = {}
var muted_network_player_indices: Dictionary = {}
var soundpad_active_indicator_counts: Dictionary = {}
var turn_timer_indicator: TurnTimerIndicator
var social_controls_container: VBoxContainer
var reaction_toggle_button: Button
var reaction_picker: PanelContainer
var reaction_bubble: PanelContainer
var reaction_bubble_label: Label
var reaction_bubble_image: TextureRect
var reaction_bubble_shadow: TextureRect
var reaction_bubble_tween: Tween
var sticker_toggle_button: Button
var sticker_picker: PanelContainer
var sticker_picker_title: Label
var sticker_picker_close_button: Button
var sticker_picker_content: VBoxContainer
var sticker_picker_auto_close_timer: Timer
var sticker_selected_target_index := -1
var sticker_flyers: Array[PanelContainer] = []
var sticker_flyer_labels: Array[Label] = []
var sticker_flyer_images: Array[TextureRect] = []
var sticker_flyer_shadows: Array[TextureRect] = []
var sticker_flyer_tweens: Dictionary = {}
var social_emoji_texture_cache: Dictionary = {}
var joker_celebration: Control
var joker_celebration_glow: ColorRect
var joker_celebration_shadow: TextureRect
var joker_celebration_image: TextureRect
var joker_celebration_sparkles: Array[Label] = []
var joker_celebration_tween: Tween
var soundpad_toggle_button: Button
var soundpad_picker: PanelContainer
var soundpad_picker_title: Label
var soundpad_picker_back_button: Button
var soundpad_picker_content: VBoxContainer
var soundpad_sounds: Array[Dictionary] = []
var soundpad_selected_category_id := ""
var soundpad_bubble: PanelContainer
var soundpad_bubble_icon: TextureRect
var soundpad_bubble_tween: Tween
var chat_toggle_button: Button
var chat_panel: PanelContainer
var chat_messages_scroll: ScrollContainer
var chat_messages_container: VBoxContainer
var chat_input: LineEdit
var chat_send_button: Button
var chat_status_label: Label
var chat_notification_badge: PanelContainer
var chat_notification_tween: Tween
var network_chat_messages: Array[Dictionary] = []
var chat_unread_count := 0
var chat_next_send_milliseconds := 0
var network_chat_was_available := false
var trick_card_views: Array[CardView] = []
var bot_card_back_holders: Array[Control] = []
var deck_back_panels: Array[PanelContainer] = []
var deck_trump_panel: PanelContainer
var deck_trump_artwork: TextureRect
var deck_trump_label: Label
var deck_caption_label: Label
var dealer_marker: PanelContainer
var lead_marker: PanelContainer
var undo_vote_badges: Array[PanelContainer] = []
var undo_vote_labels: Array[Label] = []
var undo_vote_states: Array[int] = []
var pending_joker_card: Card
var pending_joker_suit := -1
var local_premove_candidate: Card
var local_premove_card: Card
var local_premove_round_number := -1
var local_premove_tricks_played := -1
var network_premove_candidate_key := ""
var network_premove_card_key := ""
var network_premove_card_label := ""
var network_premove_round_number := -1
var network_premove_tricks_played := -1
var network_premove_submission_scheduled := false
var last_trick_text := "Взятка ещё не началась"
var action_text := "Подготовка партии"
var recent_actions := PackedStringArray()
var normal_round_index := 0
var dark_round_index := -1
var no_trump_round_index := -1
var golden_round_index := -1
var misere_round_index := -1
var is_processing_automatic_actions := false
var is_trick_presentation_active := false
var pending_play_presentation := false
var pending_card_animation_player_index := -1
var pending_trick_winner_player_index := -1
var show_last_completed_trick := false
var test_checkpoints: Array[Dictionary] = []
var pending_test_checkpoint: Dictionary = {}
var undo_requests_for_current_decision := 0
var is_undo_vote_in_progress := false
var round_history: Array[Dictionary] = []
var is_score_sheet_visible := false
var is_round_history_visible := false
var session_save_path := SESSION_SAVE_PATH
var bot_random := RandomNumberGenerator.new()
var hand_sort_mode: HandSortMode = HandSortMode.BY_SUIT
var player_panel_style: StyleBoxFlat
var human_player_panel_style: StyleBoxFlat
var active_player_panel_style: StyleBoxFlat
var active_human_player_panel_style: StyleBoxFlat
var card_back_style: StyleBoxFlat
var deck_trump_card_style: StyleBoxFlat
var dealer_marker_style: StyleBoxFlat
var lead_marker_style: StyleBoxFlat
var avatar_badge_style: StyleBoxFlat
var active_avatar_badge_style: StyleBoxFlat
var undo_vote_approved_style: StyleBoxFlat
var undo_vote_rejected_style: StyleBoxFlat
var menu_overlay: Control
var menu_background_art: TextureRect
var menu_background_effects: Control
var menu_backdrop: ColorRect
var menu_panel: PanelContainer
var menu_margin: MarginContainer
var menu_scroll: ScrollContainer
var menu_scroll_content_margin: MarginContainer
var menu_content: VBoxContainer
var menu_heading_font: Font
var menu_button_font: Font
var menu_body_font: Font
var card_deck_preview_container: HBoxContainer
var table_theme_preview_surround: PanelContainer
var table_theme_preview_felt: Panel
var settings_sound_volume_value_label: Label
var settings_music_volume_value_label: Label
var local_table_outer: Panel
var local_table_cloth: Panel
var network_table_backdrop: ColorRect
var network_table_surface: Panel
var bot_speed_index := 1
var card_deck_style := CardArtworkResource.DEFAULT_DECK_STYLE
var table_felt_theme: TableFeltTheme = TableFeltTheme.GREEN
var table_surround_theme: TableSurroundTheme = TableSurroundTheme.DARK_GREEN
var menu_background_theme: MenuBackgroundTheme = MenuBackgroundTheme.AUTO
var menu_ui_theme: MenuUiThemeStyle = MenuUiThemeStyle.CLASSIC_EMERALD
var menu_button_style: MenuButtonStyle = MenuButtonStyle.LUXURY_BEVELED
var menu_panel_half_width := 370.0
var menu_panel_last_content_height := -1.0
var menu_panel_last_viewport_height := -1.0
var match_history_mode := NetworkHost.HistoryMode.FULL
var local_match_mode := SteamBridge.MATCH_MODE_CLASSIC
var bot_difficulty: BotDifficulty = BotDifficulty.NORMAL
var tutorial_enabled := false
var auto_turn_enabled := false
var interface_locale := "en"
var interface_locale_was_chosen := false
var persistent_settings_writes_enabled := true
var persistent_settings_path := PERSISTENT_SETTINGS_PATH
var turn_timer_active := false
var turn_timer_remaining := AUTO_TURN_DURATION_SECONDS
var social_action_uses: Dictionary = {
	SocialAction.REACTION: 0,
	SocialAction.STICKER: 0,
	SocialAction.SOUNDPAD: 0
}
var social_action_cooldown_until: Dictionary = {
	SocialAction.REACTION: 0,
	SocialAction.STICKER: 0,
	SocialAction.SOUNDPAD: 0
}
var sound_volume_index := 3
var sound_volume_percent := 100
var music_volume_index := 3
var music_volume_percent := 100
var music_track_index := 0
var music_is_paused := false
var music_player_hidden := false
var music_playback_position := 0.0
var music_repeat_enabled := false
var music_shuffle_enabled := false
var music_playlist_page := 0
var music_playlist_search_query := ""
var is_pause_menu_open := false
var configured_player_names: Array[String] = ["Андрей", "Rhysand", "Azriel", "Cassian"]
var configured_avatar_indices: Array[int] = [0, 1, 2, 3]
var custom_profile_avatar_path := ""
var network_avatar_texture_cache: Dictionary = {}
var new_game_name_inputs: Array[LineEdit] = []
var new_game_bot_avatar_selectors: Array[OptionButton] = []
var new_game_match_mode_selector: OptionButton
var new_game_bot_difficulty_selector: OptionButton
var new_game_history_mode_selector: OptionButton
var profile_name_input: LineEdit
var profile_avatar_selector: OptionButton
var profile_avatar_status_label: Label
var profile_avatar_preview: TextureRect
var profile_avatar_preview_placeholder: Label
var profile_avatar_file_dialog: FileDialog
var pending_profile_avatar_path := ""
var bug_report_file_dialog: FileDialog
var bug_report_description_input: TextEdit
var bug_report_status_label: Label
var is_bug_report_review_mode := false
var bug_report_timeline: Array[Dictionary] = []
var bug_report_review_timeline: Array[Dictionary] = []
var bug_report_review_index := -1
var bug_report_review_description := ""
var report_restore_player_names: Array[String] = []
var report_restore_avatar_indices: Array[int] = []
var report_restore_bot_difficulty: BotDifficulty = BotDifficulty.NORMAL
var profile_music_status_label: Label
var profile_music_playlist_container: VBoxContainer
var profile_music_file_dialog: FileDialog
var is_music_file_dialog_opened_from_table := false
var last_music_import_status := ""
var sound_players: Array[AudioStreamPlayer] = []
var sound_streams: Dictionary = {}
var next_sound_player_index := 0
var soundpad_players: Array[AudioStreamPlayer] = []
var next_soundpad_player_index := 0
var background_music_player: AudioStreamPlayer
var background_music_streams: Array[AudioStreamWAV] = []
var custom_music_paths: Array[String] = []
var available_custom_music_paths: Array[String] = []
var loaded_custom_music_path := ""
var custom_music_stream: AudioStream
var music_controls_popup: PopupPanel
var music_popup_volume_title: Label
var music_popup_volume_label: Label
var music_popup_volume_slider: HSlider
var music_popup_repeat_button: Button
var music_popup_shuffle_button: Button
var music_popup_folder_button: Button
var music_popup_clear_button: Button
var music_popup_import_label: Label
var music_popup_playlist_title: Label
var music_popup_search_input: LineEdit
var music_popup_previous_page_button: Button
var music_popup_next_page_button: Button
var music_popup_page_label: Label
var music_popup_playlist_container: VBoxContainer
var round_results_countdown_border: RoundResultsCountdownBorder
var score_sheet_backdrop: ColorRect
var score_sheet_close_button: Button
var tutorial_panel: PanelContainer
var tutorial_title_label: Label
var tutorial_text_label: Label
var tutorial_disable_button: Button
var local_statistics: Dictionary = {
	"completed_games": 0,
	"wins": 0,
	"second_places": 0,
	"third_places": 0,
	"fourth_places": 0,
	"best_score": 0,
	"has_best_score": false,
	"last_place": 0,
	"last_score": 0,
	"last_exact_orders": 0,
	"last_shared_place": false,
	"season_key": "",
	"season_games": 0,
	"season_wins": 0,
	"season_losses": 0,
	"season_mvp": 0,
	"season_points": 0.0,
	"season_total_games": 0
}
var game_statistics_recorded_for_current_session := false
var statistics_return_to_final_menu := false
var statistics_return_to_profile := false
var loopback_network_test
var steam_p2p_match
var remote_enet_match
var remote_lan_test_host := ""
var remote_lan_saved_host := ""
var remote_account_id := ""
var remote_account_device_token := ""
var remote_account_recovery_code := ""
var account_id_input: LineEdit
var account_recovery_input: LineEdit
var account_status_label: Label
var account_menu_is_open := false
var remote_enet_session_token := ""
var remote_enet_saved_lobby_id := 0
var remote_enet_lobby_is_open := false
var remote_room_name_edit: LineEdit
var remote_room_private_toggle: CheckButton
var remote_room_password_edit: LineEdit
var remote_room_game_type_selector: OptionButton
var remote_room_match_mode_selector: OptionButton
var remote_room_fill_bots_toggle: CheckButton
var remote_room_bot_difficulty_selector: OptionButton
var remote_lobby_match_mode_selector: OptionButton
var remote_lobby_game_type_selector: OptionButton
var remote_lobby_fill_bots_toggle: CheckButton
var remote_lobby_bot_difficulty_selector: OptionButton
var remote_join_password_edit: LineEdit
var remote_join_pending_room_id := 0
var remote_enet_table_presentation := false
var remote_enet_main_table_presentation := false
var loopback_network_status_label: Label
var loopback_network_start_round_button: Button
var loopback_network_start_joker_round_button: Button
var loopback_network_start_response_joker_round_button: Button
var loopback_network_private_hand_label: Label
var loopback_network_action_controls: VBoxContainer
var loopback_network_joker_selection_open := false
var loopback_network_pending_joker_suit := -1
var loopback_network_is_technical_presentation := true
var steam_p2p_table_presentation := false
var steam_p2p_main_table_presentation := false
var network_round_result_key := ""
var network_round_finish_presentation_key := ""
var network_round_finish_presentation_active := false
var network_round_countdown_result_key := ""
var network_round_countdown_remaining_seconds := 0.0
var network_round_countdown_active := false
var network_visual_round_number := -1
var network_collected_trick_key := ""
var network_public_event_stream_key := ""
var network_last_public_event_id := -1
var network_card_event_queue: Array[Dictionary] = []
var network_card_play_presentation_active := false
var network_table_state_reset_id := -1
var network_table_view: Control
var network_table_title_label: Label
var network_table_round_label: Label
var network_table_info_label: Label
var network_table_info_panel: PanelContainer
var network_table_history_label: RichTextLabel
var network_table_deck_label: Label
var network_table_deck_visual: Control
var network_table_trump_card_view: CardView
var network_table_deck_back_panels: Array[PanelContainer] = []
var network_table_trick_label: Label
var network_table_joker_label: Label
var network_table_trick_layer: Control
var network_table_hand_container: HBoxContainer
var network_table_action_panel: PanelContainer
var network_table_action_controls: VBoxContainer
var network_table_close_button: Button
var network_table_player_panels: Array[PanelContainer] = []
var network_table_player_name_labels: Array[Label] = []
var network_table_player_stats_labels: Array[RichTextLabel] = []
var network_table_player_score_labels: Array[Label] = []
var network_table_avatar_panels: Array[PanelContainer] = []
var network_table_avatar_images: Array[TextureRect] = []
var network_table_avatar_symbols: Array[Label] = []
var local_first_turn_roll_active := false
var local_first_turn_roll_round := 0
var local_first_turn_roll_contenders: Array[int] = []
var local_first_turn_roll_values: Array[int] = []
var local_first_turn_roll_winner_index := -1
var local_first_turn_roll_random := RandomNumberGenerator.new()
var local_first_turn_roll_generation := 0
var turn_reminder_decision_key := ""
var turn_reminder_elapsed_seconds := 0.0
var turn_reminder_was_played := false
var turn_reminder_play_count := 0
var turn_reminder_next_sound_seconds := TURN_REMINDER_DELAY_SECONDS
var displayed_player_scores: Array[int] = []
var player_score_tweens: Dictionary = {}
var stage_announcement_overlay: Control
var stage_announcement_backdrop: ColorRect
var stage_announcement_panel: PanelContainer
var stage_announcement_stage_label: Label
var stage_announcement_title_label: Label
var stage_announcement_subtitle_label: Label
var stage_announcement_top_line: ColorRect
var stage_announcement_bottom_line: ColorRect
var stage_announcement_tween: Tween
var last_announced_round_type := -1
var last_announced_round_number := -1
var mobile_table_layout := false
var mobile_top_bar: PanelContainer
var mobile_bottom_dock: PanelContainer
var mobile_bid_popup: PanelContainer
var mobile_bid_menu_button: Button
var mobile_sort_button: Button
var mobile_bid_selection_open := false
var mobile_avatar_action_slot := -1
var mobile_player_profile: PanelContainer
var avatar_profile_buttons: Array[Button] = []
var mobile_reading_page := false
var mobile_settings_page := false
var mobile_settings_pages: RefCounted
var mobile_menu_touch_scroll: Node
var mobile_compact_menu := false
var mobile_avatar_picker: PanelContainer
var mobile_avatar_picker_applies_profile := false
var mobile_hand_input: Control
var mobile_premove_hint: Label
var history_touch_scroll: Node
var results_touch_scroll: Node
var score_sheet_touch_scroll: Node


func _ready() -> void:
	mobile_table_layout = OS.has_feature("android") or OS.has_feature("ios")
	bot_random.randomize()
	steam_bridge.lobby_status_changed.connect(_refresh_steam_lobby_status)
	steam_bridge.lobby_joined_successfully.connect(_on_steam_lobby_joined_successfully)
	steam_bridge.lobby_browser_updated.connect(_on_steam_lobby_browser_updated)
	_run_joker_rule_checks()
	_run_score_rule_checks()
	_run_dark_round_checks()
	_run_no_trump_round_checks()
	_run_no_bid_round_checks()
	_run_bot_rule_checks()
	_run_hand_sort_checks()
	_run_round_history_checks()
	_run_session_save_checks()
	_run_network_snapshot_checks()
	_run_local_match_host_checks()
	_run_network_special_round_checks()
	_load_persistent_settings()
	CardArtworkResource.set_deck_style(card_deck_style)
	_create_table_visual_styles()
	_apply_minimal_scrollbar_style(round_history_scroll)
	_apply_minimal_scrollbar_style(score_sheet_scroll)
	_create_score_sheet_overlay()
	_create_table_surface()
	_create_player_panels()
	_create_player_avatar_badges()
	_create_joker_celebration_effect()
	_create_trick_slots()
	_create_bot_card_backs()
	_create_deck_visual()
	_create_table_markers()
	_create_social_controls_container()
	_create_reaction_controls()
	_create_sticker_controls()
	_create_soundpad_controls()
	_create_chat_controls()
	_create_sound_players()
	_create_background_music_player()
	music_player_panel.reparent(self)
	# Внизу слева плеер пересекался с длинным выбором условий Джокера.
	# Переносим его в свободную зону справа от истории раздачи.
	_set_control_layout(music_player_panel, 0.0, 0.0, 0.0, 0.0, 316.0, 54.0, 592.0, 132.0)
	music_player_panel.z_index = 90
	_create_tutorial_panel()
	_apply_mobile_table_layout()
	# The remote table is a full-screen Control at z=95. Keep the shared roll
	# dialog above it on desktop too, otherwise the table swallows the PC click
	# while Android waits forever for that player's roll.
	first_turn_roll_panel.z_as_relative = false
	first_turn_roll_panel.z_index = 110
	_create_music_controls_popup()
	_create_profile_avatar_file_dialog()
	_create_bug_report_file_dialog()
	_create_profile_music_file_dialog()
	joker_controls.reparent(self)
	_create_main_menu()
	menu_overlay.visibility_changed.connect(_refresh_social_overlay_visibility)
	score_sheet_panel.visibility_changed.connect(_refresh_social_overlay_visibility)
	first_turn_roll_panel.visibility_changed.connect(_refresh_social_overlay_visibility)
	_create_stage_announcement_overlay()
	loopback_network_test = LoopbackNetwork.new()
	loopback_network_test.status_changed.connect(_refresh_loopback_network_status)
	loopback_network_test.public_table_event_received.connect(_on_network_public_table_event_received)
	loopback_network_test.player_snapshot_received.connect(_on_network_player_snapshot_received)
	add_child(loopback_network_test)
	steam_p2p_match = SteamP2PMatch.new()
	steam_p2p_match.name = "SteamP2PMatch"
	steam_p2p_match.status_changed.connect(_refresh_steam_p2p_status)
	steam_p2p_match.public_table_event_received.connect(_on_network_public_table_event_received)
	steam_p2p_match.player_snapshot_received.connect(_on_network_player_snapshot_received)
	add_child(steam_p2p_match)
	remote_enet_match = RemoteEnetMatchResource.new()
	remote_enet_match.name = "RemoteEnetMatch"
	remote_enet_match.status_changed.connect(_refresh_remote_enet_status)
	remote_enet_match.public_table_event_received.connect(_on_network_public_table_event_received)
	remote_enet_match.player_snapshot_received.connect(_on_network_player_snapshot_received)
	remote_enet_match.session_token_changed.connect(_on_remote_enet_session_token_changed)
	remote_enet_match.account_state_changed.connect(_on_remote_account_state_changed)
	remote_enet_match.directory_changed.connect(_on_remote_enet_directory_changed)
	remote_enet_match.room_state_changed.connect(_refresh_remote_enet_status)
	remote_enet_match.room_joined.connect(_on_remote_enet_room_joined)
	remote_enet_match.room_left.connect(_on_remote_enet_room_left)
	add_child(remote_enet_match)
	_create_network_table_view()
	joker_controls.z_index = 80
	joker_controls.mouse_filter = Control.MOUSE_FILTER_PASS
	undo_button.pressed.connect(_on_undo_pressed)
	score_sheet_toggle_button.pressed.connect(_on_score_sheet_toggle_pressed)
	round_history_toggle_button.pressed.connect(_on_round_history_toggle_pressed)
	hand_sort_by_suit_button.pressed.connect(_on_hand_sort_by_suit_pressed)
	hand_sort_trumps_left_button.pressed.connect(_on_hand_sort_trumps_left_pressed)
	music_previous_button.pressed.connect(_on_music_previous_pressed)
	music_play_pause_button.pressed.connect(_on_music_play_pause_pressed)
	music_next_button.pressed.connect(_on_music_next_pressed)
	music_playlist_button.pressed.connect(_on_music_playlist_pressed)
	music_add_button.pressed.connect(_on_music_add_pressed)
	next_round_button.pressed.connect(_on_next_round_pressed)
	round_results_panel.resized.connect(_queue_round_results_action_layout)
	round_results_label.resized.connect(_queue_round_results_action_layout)
	next_round_button.z_index = 11
	round_results_panel.minimum_size_changed.connect(_queue_round_results_action_layout)
	first_turn_roll_button.pressed.connect(_on_first_turn_roll_action_pressed)
	pause_menu_button.pressed.connect(_on_pause_menu_pressed)
	if _is_loopback_network_client_launch():
		if _is_loopback_network_party_client_launch():
			_show_network_party_lobby()
		else:
			_show_loopback_network_test_menu()
		call_deferred("_start_loopback_network_client_from_launch")
	elif steam_bridge.has_lobby_join_request_from_launch():
		steam_bridge.initialize_for_diagnostics()
		steam_bridge.join_lobby_from_launch()
		_show_steam_lobby_menu()
	else:
		_show_main_menu()
	call_deferred("_show_studio_splash")


func _show_studio_splash() -> void:
	var overlay := Control.new()
	overlay.name = "StudioSplash"
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.z_index = 1000
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(overlay)

	var background := ColorRect.new()
	background.color = Color(0.0039, 0.0118, 0.0902, 1.0)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(background)

	var logo := TextureRect.new()
	logo.texture = load(STUDIO_SPLASH_TEXTURE_PATH)
	logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	logo.name = "FullscreenStudioArtwork"
	logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	logo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(logo)

	var tween := create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_interval(1.65)
	tween.tween_property(overlay, "modulate:a", 0.0, 0.42).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	tween.tween_callback(overlay.queue_free)


func _apply_mobile_table_layout() -> void:
	if not mobile_table_layout:
		return
	_create_mobile_table_chrome()

	# Мобильная версия собрана вертикальными слоями: статус, стол,
	# локальный игрок, рука и постоянный нижний док.
	table_margin.offset_left = 6.0
	table_margin.offset_top = 6.0
	table_margin.offset_right = -6.0
	table_margin.offset_bottom = -6.0
	for margin_name in [&"margin_left", &"margin_top", &"margin_right", &"margin_bottom"]:
		table_margin.add_theme_constant_override(margin_name, 4)

	table_header.add_theme_constant_override("separation", 12)
	table_header.alignment = BoxContainer.ALIGNMENT_CENTER
	table_header.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var title_label := table_header.get_node_or_null("Title") as Label
	if title_label != null:
		title_label.visible = false
	phase_label.custom_minimum_size = Vector2(0.0, 42.0)
	phase_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phase_label.clip_text = true
	phase_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	phase_label.add_theme_font_size_override("font_size", 19)
	trump_label.custom_minimum_size = Vector2(0.0, 42.0)
	trump_label.add_theme_font_size_override("normal_font_size", 18)
	trump_label.add_theme_font_override("normal_font", ThemeDB.fallback_font)
	trump_label.add_theme_font_override("bold_font", ThemeDB.fallback_font)
	var mobile_top_text_color := Color(0.075, 0.085, 0.07, 1.0)
	phase_label.add_theme_color_override("font_color", mobile_top_text_color)
	trump_label.add_theme_color_override("default_color", mobile_top_text_color)
	trump_label.add_theme_color_override("font_color", mobile_top_text_color)
	for top_button in [music_previous_button, music_play_pause_button, music_next_button, music_playlist_button]:
		top_button.add_theme_color_override("font_color", mobile_top_text_color)
		top_button.add_theme_color_override("font_hover_color", Color(0.42, 0.24, 0.06, 1.0))
		top_button.add_theme_color_override("font_pressed_color", Color(0.65, 0.32, 0.04, 1.0))
	for header_button in [round_history_toggle_button, score_sheet_toggle_button, pause_menu_button]:
		_apply_compact_table_action_button_style(header_button, 52.0)
		header_button.custom_minimum_size = Vector2(0.0, 52.0)
		header_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		header_button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		header_button.add_theme_font_size_override("font_size", 18)
	score_sheet_toggle_button.text = _get_score_sheet_button_text()

	_set_control_layout(round_history_panel, 0.0, 0.0, 0.0, 0.0, 12.0, 80.0, 380.0, 330.0)
	round_history_panel.z_index = 96
	history_label.add_theme_font_size_override("normal_font_size", 26)
	is_round_history_visible = false
	round_history_panel.visible = false

	# На телефоне музыка продолжает автоматически крутить три встроенные темы,
	# но отдельный плеер больше не занимает верхнюю панель.
	music_player_panel.visible = false
	round_history_toggle_button.size_flags_vertical = Control.SIZE_SHRINK_CENTER

	_set_control_layout(local_table_outer, 0.0, 0.0, 1.0, 0.0, 110.0, 92.0, -110.0, 754.0)
	players_container.z_index = 0
	trick_slots.z_index = 10
	hand_container.z_index = 70
	player_panels[HUMAN_PLAYER_INDEX].z_as_relative = false
	player_panels[HUMAN_PLAYER_INDEX].z_index = 80
	avatar_badges[HUMAN_PLAYER_INDEX].z_as_relative = false
	avatar_badges[HUMAN_PLAYER_INDEX].z_index = 81
	_set_control_layout(deck_visual, 1.0, 0.0, 1.0, 0.0, -430.0, 112.0, -250.0, 312.0)
	_set_control_layout(table_label, 0.5, 0.0, 0.5, 0.0, -390.0, 220.0, 390.0, 240.0)
	table_label.add_theme_font_size_override("font_size", 18)
	table_label.visible = false
	action_label.add_theme_font_size_override("font_size", 19)
	first_turn_roll_panel.z_index = 110
	PhoneTable.rect(first_turn_roll_panel, Rect2(get_viewport_rect().size.x * 0.5 - 720, 170, 1440, 720))
	first_turn_roll_title.add_theme_font_size_override("font_size", 52)
	first_turn_roll_subtitle.add_theme_font_size_override("font_size", 30)
	first_turn_roll_status.add_theme_font_size_override("font_size", 30)
	first_turn_roll_button.custom_minimum_size.y = 92
	first_turn_roll_button.add_theme_font_size_override("font_size", 32)
	first_turn_roll_grid.add_theme_constant_override("h_separation", 18)

	hand_header.visible = false
	for hand_button in [hand_sort_by_suit_button, hand_sort_trumps_left_button, undo_button]:
		hand_button.custom_minimum_size = Vector2(0.0, 52.0)
		hand_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		hand_button.add_theme_font_size_override("font_size", 17)
	_set_control_layout(hand_container, 0.0, 1.0, 1.0, 1.0, 74.0, -230.0, -74.0, -10.0)
	hand_container.add_theme_constant_override("separation", 4)
	_set_control_layout(next_round_button, 0.5, 1.0, 0.5, 1.0, -210.0, -490.0, 210.0, -426.0)
	next_round_button.custom_minimum_size = Vector2(460.0, 84.0)
	next_round_button.add_theme_font_size_override("font_size", 26)
	round_results_title.add_theme_font_size_override("font_size", 28)
	# The countdown is a child of the results overlay, never above menus.
	round_results_countdown_border.z_index = 1
	round_results_title_panel.custom_minimum_size.y = 52.0
	for font_kind in ["normal_font_size", "bold_font_size", "italics_font_size", "bold_italics_font_size"]:
		round_results_label.add_theme_font_size_override(font_kind, 24)
	round_results_label.add_theme_constant_override("line_separation", 6)
	round_results_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_position_action_label_for_table_mode(false)

	for player_index in player_panels.size():
		_place_player_panel(player_panels[player_index], player_index)
		_place_player_avatar_badge(avatar_badges[player_index], player_index)
	for slot_index in trick_card_views.size():
		_place_trick_slot(trick_card_views[slot_index], slot_index)
	for holder_index in bot_card_back_holders.size():
		_place_bot_card_back_holder(bot_card_back_holders[holder_index], holder_index + 1)
	_refresh_table_markers()
	_refresh_mobile_action_dock()
	_create_mobile_hand_input()
	_create_mobile_readonly_scroll_inputs()
	_configure_mobile_touch_controls()
	_configure_mobile_avatar_actions()
	PhoneTable.apply(self)
	call_deferred("_relayout_phone_table")
	if not resized.is_connected(_queue_phone_table_layout):
		resized.connect(_queue_phone_table_layout)
	call_deferred("_align_social_controls_to_local_player_panel")


func _queue_phone_table_layout() -> void:
	if mobile_table_layout:
		call_deferred("_relayout_phone_table")


func _relayout_phone_table() -> void:
	if mobile_table_layout and is_node_ready():
		PhoneTable.apply(self)
		_refresh_ui()


func _configure_mobile_avatar_actions() -> void:
	if not mobile_table_layout:
		return
	for slot in range(avatar_profile_buttons.size(), avatar_badges.size()):
		var badge := avatar_badges[slot]
		badge.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		badge.gui_input.connect(func(event: InputEvent):
			if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
				_on_mobile_avatar_pressed(slot)
		)
		var tray := avatar_action_trays[slot]
		tray.z_as_relative = false
		tray.z_index = 96
		tray.add_theme_constant_override("separation", 8)
		var profile := Button.new()
		profile.name = "PlayerProfileButton"
		profile.icon = load("res://Assets/UI/player_profile.svg")
		profile.tooltip_text = tr("Профиль")
		_apply_bare_social_icon_button_style(profile)
		profile.pressed.connect(_show_mobile_player_profile.bind(slot))
		tray.add_child(profile)
		tray.move_child(profile, 0)
		avatar_profile_buttons.append(profile)
		avatar_gift_buttons[slot].hide()
		avatar_gift_buttons[slot].mouse_filter = Control.MOUSE_FILTER_IGNORE
		_set_mobile_avatar_mute_icon(avatar_mute_buttons[slot], false)
		for button in [profile, avatar_mute_buttons[slot]]:
			button.expand_icon = true
			button.add_theme_constant_override("icon_max_width", 42)
			button.custom_minimum_size = Vector2(76, 68)
			button.add_theme_font_size_override("font_size", 32)
		tray.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
		tray.size = Vector2(160, 68)
		if is_instance_valid(mobile_hand_input):
			mobile_hand_input.pointer_blockers.append(tray)


func _set_mobile_avatar_mute_icon(button: Button, muted: bool) -> void:
	if not mobile_table_layout:
		return
	button.text = ""
	button.icon = load("res://Assets/UI/soundbar_muted.svg" if muted else "res://Assets/UI/soundbar_speaker.svg")
	button.expand_icon = true
	button.add_theme_constant_override("icon_max_width", 42)


func _on_mobile_avatar_pressed(slot: int) -> void:
	if not mobile_table_layout or menu_overlay.visible:
		return
	if slot == 0:
		_close_mobile_avatar_actions()
		_open_mobile_avatar_picker(true)
		return
	# Local opponents are bots and intentionally have no player profile.
	if not _is_steam_p2p_main_table_active():
		_close_mobile_avatar_actions()
		return
	_close_sticker_picker()
	_close_mobile_bid_fan()
	reaction_picker.hide()
	soundpad_picker.hide()
	_close_mobile_player_profile()
	mobile_avatar_action_slot = -1 if mobile_avatar_action_slot == slot else slot
	for index in avatar_action_trays.size():
		_set_avatar_action_tray_visible(index, index == mobile_avatar_action_slot)
	_refresh_tutorial_panel()


func _close_mobile_avatar_actions() -> void:
	mobile_avatar_action_slot = -1
	call_deferred("_refresh_tutorial_panel")
	for slot in avatar_action_trays.size():
		_set_avatar_action_tray_visible(slot, false)


func _set_mobile_avatar_tray(slot: int, show_actions: bool) -> void:
	var tray := avatar_action_trays[slot]
	var was_visible := tray.visible
	tray.set_meta("actions_requested_visible", show_actions)
	tray.visible = show_actions
	for child in tray.get_children():
		child.visible = show_actions and child != avatar_gift_buttons[slot]
	if not show_actions:
		return
	var width := 160.0
	var height := 68.0
	var badge_size := avatar_badges[slot].size
	var below_panel := maxf(badge_size.y, player_panels[slot].get_global_rect().end.y - avatar_badges[slot].global_position.y) + 12.0
	tray.position = Vector2(-width - 18.0, (badge_size.y - height) * 0.5) if slot == 2 else Vector2(badge_size.x - width if slot == 3 else 0.0, below_panel)
	tray.size = Vector2(width, height)
	if not was_visible:
		_fade_in_mobile_popup(tray)


func _show_mobile_player_profile(slot: int) -> void:
	if not _is_steam_p2p_main_table_active():
		return
	_close_mobile_avatar_actions()
	_close_mobile_player_profile()
	var player_name := game.players[slot].display_name if slot < game.players.size() else tr("Игрок %d") % (slot + 1)
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		var player_index := _network_player_for_slot(slot, int(snapshot.get("recipient_player_index", 0)), snapshot)
		player_name = str((_get_network_players_by_index(snapshot).get(player_index, {}) as Dictionary).get("display_name", player_name))
	mobile_player_profile = PanelContainer.new()
	mobile_player_profile.name = "MobilePlayerProfile"
	mobile_player_profile.z_index = 95
	mobile_player_profile.add_theme_stylebox_override("panel", _create_luxury_menu_panel_style())
	add_child(mobile_player_profile)
	_set_control_layout(mobile_player_profile, 0.5, 0.5, 0.5, 0.5, -320, -270, 320, 270)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 14)
	mobile_player_profile.add_child(content)
	var title := Label.new()
	title.text = player_name
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_font_size_override("font_size", 32)
	content.add_child(title)
	var preview := TextureRect.new()
	preview.texture = avatar_images[slot].texture
	preview.custom_minimum_size = Vector2(256, 256)
	preview.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	content.add_child(preview)
	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 16)
	content.add_child(actions)
	var mute := Button.new()
	mute.name = "ProfileMuteButton"
	mute.icon = avatar_mute_buttons[slot].icon
	mute.expand_icon = true
	mute.add_theme_constant_override("icon_max_width", 42)
	mute.tooltip_text = avatar_mute_buttons[slot].tooltip_text
	mute.custom_minimum_size = Vector2(92, 84)
	mute.add_theme_font_size_override("font_size", 32)
	_apply_bare_social_icon_button_style(mute)
	mute.pressed.connect(func():
		_on_avatar_mute_button_pressed(slot)
		mute.icon = avatar_mute_buttons[slot].icon
		mute.tooltip_text = avatar_mute_buttons[slot].tooltip_text
	)
	actions.add_child(mute)
	var close := _create_menu_button("Назад", _close_mobile_player_profile)
	close.custom_minimum_size = Vector2(300, 84)
	close.add_theme_font_size_override("font_size", 24)
	close.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	content.add_child(close)
	_fade_in_mobile_popup(mobile_player_profile)
	_refresh_tutorial_panel()


func _close_mobile_player_profile() -> void:
	if is_instance_valid(mobile_player_profile):
		mobile_player_profile.hide()
		mobile_player_profile.queue_free()
	mobile_player_profile = null
	call_deferred("_refresh_tutorial_panel")


func _position_mobile_gift_picker() -> void:
	if not mobile_table_layout or not is_instance_valid(sticker_picker):
		return
	var popup_size := Vector2(620, 276 if sticker_selected_target_index >= 0 else 224)
	var rail_rect := sticker_toggle_button.get_global_rect()
	var point := Vector2(rail_rect.position.x - popup_size.x - 12.0, rail_rect.get_center().y - popup_size.y * 0.5)
	var parent := sticker_picker.get_parent() as Control
	point = parent.get_global_transform_with_canvas().affine_inverse() * point
	point.x = clampf(point.x, PhoneTable.SAFE_LEFT + 12.0, parent.size.x - popup_size.x - 168.0)
	point.y = clampf(point.y, 108.0, parent.size.y - popup_size.y - 18.0)
	_set_control_layout(sticker_picker, 0, 0, 0, 0, point.x, point.y, point.x + popup_size.x, point.y + popup_size.y)


func _input(event: InputEvent) -> void:
	var press_position := Vector2(-1, -1)
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		press_position = event.position
	elif event is InputEventScreenTouch and event.pressed:
		press_position = event.position
	if press_position.x < 0:
		return
	# The remote table is a separate full-screen Control. Handle the roll action
	# before GUI dispatch so neither that layer nor a platform-specific touch-to-
	# mouse conversion can swallow the only action that advances the match.
	if (
		is_instance_valid(first_turn_roll_panel)
		and first_turn_roll_panel.visible
		and is_instance_valid(first_turn_roll_button)
		and first_turn_roll_button.visible
		and not first_turn_roll_button.disabled
		and first_turn_roll_button.get_global_rect().has_point(press_position)
	):
		_on_first_turn_roll_action_pressed()
		get_viewport().set_input_as_handled()
		return
	# The legacy remote table is also a full-screen STOP control. On Android its
	# dynamically created bid buttons can be visually present while the touch is
	# consumed by the table before Button receives it. Resolve the visible button
	# under the pointer here, just like the first-turn roll action above.
	if _try_activate_network_table_action_at_position(press_position):
		get_viewport().set_input_as_handled()
		return
	if not mobile_table_layout:
		return
	# Observe the press before GUI controls consume it. Closing a social popup
	# never marks the event handled, so the same tap can still select/play a card.
	var kept_open := false
	for popup in [reaction_picker, sticker_picker, soundpad_picker]:
		if is_instance_valid(popup) and popup.visible and popup.get_global_rect().has_point(press_position):
			kept_open = true
	for toggle in [reaction_toggle_button, sticker_toggle_button, soundpad_toggle_button, chat_toggle_button]:
		if is_instance_valid(toggle) and toggle.visible and toggle.get_global_rect().has_point(press_position):
			kept_open = true
	if not kept_open:
		reaction_picker.hide()
		soundpad_picker.hide()
		_close_sticker_picker()
	if mobile_avatar_action_slot >= 0:
		_close_mobile_avatar_actions()


func _try_activate_network_table_action_at_position(press_position: Vector2) -> bool:
	if (
		not is_instance_valid(network_table_view)
		or not network_table_view.visible
		or not is_instance_valid(network_table_action_controls)
		or not network_table_action_controls.is_visible_in_tree()
	):
		return false
	var button := _find_enabled_button_at_position(network_table_action_controls, press_position)
	if button == null:
		return false
	button.pressed.emit()
	return true


func _find_enabled_button_at_position(node: Node, press_position: Vector2) -> Button:
	for child in node.get_children():
		if child is Button:
			var button := child as Button
			if button.is_visible_in_tree() and not button.disabled and button.get_global_rect().has_point(press_position):
				return button
		var nested_button := _find_enabled_button_at_position(child, press_position)
		if nested_button != null:
			return nested_button
	return null


func _mobile_settings() -> RefCounted:
	if mobile_settings_pages == null:
		mobile_settings_pages = preload("res://Scripts/ui/MobileSettingsPages.gd").new(self)
	return mobile_settings_pages


func _ensure_mobile_menu_touch_scroll() -> void:
	if is_instance_valid(mobile_menu_touch_scroll):
		return
	mobile_menu_touch_scroll = preload("res://Scripts/ui/TouchChoiceScroll.gd").new()
	mobile_menu_touch_scroll.name = "MobileMenuTouchScroll"
	add_child(mobile_menu_touch_scroll)
	mobile_menu_touch_scroll.configure(menu_scroll, func(): return menu_overlay.visible and (mobile_reading_page or mobile_settings_page))


func _begin_mobile_reading_page() -> void:
	if not mobile_table_layout:
		return
	mobile_reading_page = true
	_ensure_mobile_menu_touch_scroll()


func _position_mobile_dock_buttons() -> void:
	if mobile_table_layout:
		PhoneTable.dock(self)



func _configure_mobile_touch_controls() -> void:
	if not mobile_table_layout:
		return
	# Keep the left actions outside the nine-card hand; undo sits above sorting.
	_set_control_layout(mobile_bottom_dock, 0.0, 1.0, 1.0, 1.0, 24.0, -180.0, -24.0, -6.0)
	_position_mobile_dock_buttons()
	_set_control_layout(hand_container, 0.0, 1.0, 1.0, 1.0, 404.0, -230.0, -264.0, -10.0)
	_set_control_layout(tutorial_panel, 0.0, 1.0, 0.0, 1.0, 40.0, -580.0, 635.0, -274.0)
	tutorial_title_label.add_theme_font_size_override("font_size", 30)
	tutorial_text_label.add_theme_font_size_override("font_size", 25)
	tutorial_text_label.custom_minimum_size.y = 133.0
	tutorial_disable_button.add_theme_font_size_override("font_size", 25)
	tutorial_disable_button.custom_minimum_size.y = 54.0
	if not reaction_picker.has_meta("mobile_scroll"):
		var grid := reaction_picker.get_child(0) as GridContainer
		var scroll := ScrollContainer.new()
		scroll.name = "MobileReactionScroll"
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
		reaction_picker.add_child(scroll)
		grid.reparent(scroll)
		grid.columns = 3
		grid.add_theme_constant_override("h_separation", 8)
		grid.add_theme_constant_override("v_separation", 8)
		for button in grid.get_children():
			button.custom_minimum_size = Vector2(112.0, 84.0)
			button.add_theme_font_size_override("font_size", 48)
			button.add_theme_constant_override("icon_max_width", 68)
		reaction_picker.set_meta("mobile_scroll", true)
		var touch_scroll := preload("res://Scripts/ui/TouchChoiceScroll.gd").new()
		touch_scroll.name = "ReactionChoiceTouchScroll"
		scroll.add_child(touch_scroll)
		touch_scroll.configure(scroll, func(): return not menu_overlay.visible and not is_score_sheet_visible)
		_apply_minimal_scrollbar_style(scroll)
	_set_control_layout(reaction_picker, 0.5, 1.0, 0.5, 1.0, 360.0, -560.0, 760.0, -230.0)


func _create_mobile_hand_input() -> void:
	if not mobile_table_layout or is_instance_valid(mobile_hand_input):
		return
	mobile_hand_input = MobileHandInputResource.new()
	mobile_hand_input.name = "MobileHandInput"
	add_child(mobile_hand_input)
	mobile_hand_input.configure(hand_container, _can_use_mobile_hand_input, _get_mobile_hand_input_scope, _get_mobile_card_drop_rect, _get_mobile_card_drop_hint_rect)
	mobile_hand_input.drop_label.visibility_changed.connect(_refresh_mobile_premove_hint)
	mobile_hand_input.card_confirmed.connect(_on_mobile_hand_card_confirmed)
	mobile_hand_input.pointer_blockers.assign([chat_panel, round_history_panel])
	for child in hand_container.get_children():
		if child is CardView:
			_configure_mobile_hand_card(child)


func _configure_mobile_hand_card(view: CardView, card_key := "") -> void:
	if not mobile_table_layout:
		return
	view.set_mobile_input_managed(true)
	if not view.status_label.text.is_empty():
		view.status_label.add_theme_font_size_override("font_size", 18)
	view.set_meta("mobile_card_key", card_key if not card_key.is_empty() else str(view.displayed_card.get_instance_id()))


func _can_use_mobile_hand_input() -> bool:
	if not mobile_table_layout or is_bug_report_review_mode or is_score_sheet_visible or is_undo_vote_in_progress:
		return false
	if is_instance_valid(chat_panel) and chat_panel.visible and is_instance_valid(chat_input) and chat_input.has_focus():
		return false
	for overlay in [menu_overlay, mobile_avatar_picker, mobile_player_profile, first_turn_roll_panel, score_sheet_panel, stage_announcement_overlay]:
		if is_instance_valid(overlay) and overlay.visible:
			return false
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		var round_data: Dictionary = snapshot.get("round", {})
		return int(round_data.get("state", Round.State.SETUP)) == Round.State.PLAYING and not loopback_network_joker_selection_open and not network_round_finish_presentation_active and not bool((snapshot.get("undo_state", {}) as Dictionary).get("pending", false))
	return pending_joker_card == null and not is_trick_presentation_active and (_is_human_turn() or _can_prepare_local_premove())


func _get_mobile_hand_input_scope() -> String:
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		var round_data: Dictionary = snapshot.get("round", {})
		return "network:%d:%d" % [int(round_data.get("number", -1)), int(round_data.get("tricks_played", -1))]
	return "local:%d:%d:%d" % [game.get_instance_id(), game.current_round.number, game.current_round.tricks_played]


func _create_mobile_readonly_scroll_inputs() -> void:
	if is_instance_valid(history_touch_scroll):
		return
	var scroll_script := preload("res://Scripts/ui/TouchScrollInput.gd")
	history_touch_scroll = scroll_script.new()
	history_touch_scroll.name = "HistoryTouchScroll"
	add_child(history_touch_scroll)
	history_touch_scroll.configure(round_history_scroll, func(): return not menu_overlay.visible and not is_score_sheet_visible)
	history_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	results_touch_scroll = scroll_script.new()
	results_touch_scroll.name = "ResultsTouchScroll"
	add_child(results_touch_scroll)
	results_touch_scroll.configure(round_results_label, func(): return not menu_overlay.visible and not is_score_sheet_visible)
	score_sheet_touch_scroll = scroll_script.new()
	score_sheet_touch_scroll.name = "ScoreSheetTouchScroll"
	add_child(score_sheet_touch_scroll)
	score_sheet_touch_scroll.configure(score_sheet_scroll, func(): return is_score_sheet_visible and not menu_overlay.visible, true)
	score_sheet_scroll.mouse_filter = Control.MOUSE_FILTER_STOP
	score_sheet_grid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_premove_hint = Label.new()
	mobile_premove_hint.name = "MobilePremoveHint"
	mobile_premove_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_premove_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	mobile_premove_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	mobile_premove_hint.add_theme_font_size_override("font_size", 20)
	mobile_premove_hint.add_theme_color_override("font_color", Color(1.0, 0.88, 0.55))
	mobile_premove_hint.add_theme_color_override("font_shadow_color", Color.BLACK)
	mobile_premove_hint.add_theme_constant_override("shadow_offset_x", 1)
	mobile_premove_hint.add_theme_constant_override("shadow_offset_y", 1)
	mobile_premove_hint.z_index = 82
	mobile_premove_hint.visible = false
	add_child(mobile_premove_hint)
	mobile_premove_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_set_control_layout(mobile_premove_hint, 0.5, 1.0, 0.5, 1.0, -310.0, -536.0, 310.0, -472.0)


func _refresh_mobile_premove_hint() -> void:
	if not is_instance_valid(mobile_premove_hint):
		return
	var available := false
	if _can_use_mobile_hand_input():
		if _is_steam_p2p_main_table_active():
			var snapshot := _get_network_main_snapshot()
			var round_data: Dictionary = snapshot.get("round", {})
			var active_trick: Dictionary = snapshot.get("active_trick", {})
			available = _can_prepare_network_premove(snapshot, round_data, active_trick, int(snapshot.get("recipient_player_index", -1)), _get_network_table_active_player_index(round_data, active_trick))
		else:
			available = _can_prepare_local_premove()
	mobile_premove_hint.text = tr("MOBILE_PREMOVE_HINT")
	mobile_premove_hint.visible = available and not (is_instance_valid(mobile_hand_input) and mobile_hand_input.drop_label.visible)


func _get_mobile_card_drop_rect() -> Rect2:
	var left := player_panels[1].get_global_rect().end.x + 18.0
	var right := player_panels[3].global_position.x - 18.0
	var top := player_panels[2].get_global_rect().end.y + 28.0
	var bottom := player_panels[0].global_position.y - 24.0
	return Rect2(left, top, maxf(1.0, right - left), maxf(1.0, bottom - top))


func _get_mobile_card_drop_hint_rect() -> Rect2:
	var action_rect := action_label.get_global_rect()
	return Rect2(action_rect.position.x, action_rect.position.y - 44, action_rect.size.x, 42)



func _on_mobile_hand_card_confirmed(card: Card, card_key: String) -> void:
	if not _can_use_mobile_hand_input() or card == null:
		return
	# Social pickers are non-modal: a card gesture closes them and continues.
	reaction_picker.hide()
	soundpad_picker.hide()
	_close_sticker_picker()
	if not _can_use_mobile_hand_input():
		return
	if _is_steam_p2p_main_table_active():
		if not _is_network_table_card_rule_available(card_key, card.is_joker):
			return
		# The gesture already provided confirmation for a premove.
		if network_premove_card_key != card_key:
			network_premove_candidate_key = card_key
		if card.is_joker:
			_on_network_table_joker_pressed(card, card_key)
		else:
			_on_network_table_card_pressed(card, card_key)
		return
	if card not in game.players[HUMAN_PLAYER_INDEX].hand or not _is_card_available_to_human(card):
		return
	if not _is_human_turn() and local_premove_card != card:
		local_premove_candidate = card
	_on_card_pressed(card)


func _get_score_sheet_button_text() -> String:
	var label := tr("SCORE_SHEET_ICON")
	# The clipboard emoji reserves blank space on Android fonts.
	return label.trim_prefix("📋").strip_edges() if mobile_table_layout else label


func _create_mobile_table_chrome() -> void:
	if not mobile_table_layout or is_instance_valid(mobile_top_bar):
		return

	mobile_top_bar = PanelContainer.new()
	mobile_top_bar.name = "MobileTopBar"
	mobile_top_bar.z_index = 90
	mobile_top_bar.mouse_filter = Control.MOUSE_FILTER_STOP
	_set_control_layout(mobile_top_bar, 0.0, 0.0, 1.0, 0.0, 20.0, 8.0, -20.0, 102.0)
	var top_style := _create_flat_style(Color(0.965, 0.95, 0.89, 0.99), Color(0.55, 0.37, 0.14, 0.94), 2, 12, 4)
	top_style.content_margin_left = 12.0
	top_style.content_margin_right = 12.0
	top_style.content_margin_top = 7.0
	top_style.content_margin_bottom = 7.0
	mobile_top_bar.add_theme_stylebox_override("panel", top_style)
	add_child(mobile_top_bar)

	var top_row := Control.new()
	top_row.name = "MobileTopRow"
	top_row.custom_minimum_size.y = 84.0
	mobile_top_bar.add_child(top_row)
	round_history_toggle_button.reparent(top_row)
	music_player_panel.visible = false
	table_header.reparent(top_row)
	phase_label.reparent(top_row)
	score_sheet_toggle_button.reparent(top_row)
	pause_menu_button.reparent(top_row)
	top_row.resized.connect(_queue_mobile_top_bar_layout)
	for button in [round_history_toggle_button, score_sheet_toggle_button, pause_menu_button]:
		button.minimum_size_changed.connect(_queue_mobile_top_bar_layout)
	_queue_mobile_top_bar_layout()

	mobile_bottom_dock = PanelContainer.new()
	mobile_bottom_dock.name = "MobileBottomDock"
	mobile_bottom_dock.z_index = 92
	mobile_bottom_dock.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(mobile_bottom_dock, 0.0, 1.0, 1.0, 1.0, 24.0, -76.0, -24.0, -6.0)
	var dock_style := StyleBoxEmpty.new()
	mobile_bottom_dock.add_theme_stylebox_override("panel", dock_style)
	add_child(mobile_bottom_dock)

	var dock_row := Control.new()
	dock_row.name = "MobileBottomRow"
	dock_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_bottom_dock.add_child(dock_row)
	hand_sort_by_suit_button.reparent(dock_row)
	hand_sort_by_suit_button.custom_minimum_size = Vector2(180.0, 50.0)
	hand_sort_by_suit_button.add_theme_font_size_override("font_size", 16)
	hand_sort_trumps_left_button.reparent(dock_row)
	hand_sort_trumps_left_button.custom_minimum_size = Vector2(190.0, 50.0)
	hand_sort_trumps_left_button.add_theme_font_size_override("font_size", 16)
	var mobile_dock_spacer := Control.new()
	mobile_dock_spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_dock_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dock_row.add_child(mobile_dock_spacer)

	mobile_bid_menu_button = Button.new()
	mobile_bid_menu_button.name = "MobileBidMenuButton"
	mobile_bid_menu_button.visible = false
	mobile_bid_menu_button.disabled = true
	mobile_bid_menu_button.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mobile_bid_menu_button.custom_minimum_size = Vector2.ZERO
	dock_row.add_child(mobile_bid_menu_button)
	undo_button.reparent(dock_row)
	undo_button.custom_minimum_size = Vector2(240.0, 52.0)
	undo_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER

	mobile_bid_popup = CornerBidFanResource.new()
	mobile_bid_popup.name = "MobileBidPopup"
	mobile_bid_popup.visible = false
	mobile_bid_popup.z_as_relative = false
	mobile_bid_popup.z_index = 96
	mobile_bid_popup.mouse_filter = Control.MOUSE_FILTER_STOP
	_set_control_layout(mobile_bid_popup, 0.5, 1.0, 0.5, 1.0, -505.0, -680.0, 505.0, -454.0)
	var popup_style := _create_flat_style(Color(0.008, 0.09, 0.055, 0.985), Color(0.94, 0.69, 0.20, 0.98), 3, 18, 10)
	popup_style.content_margin_left = 18.0
	popup_style.content_margin_right = 18.0
	popup_style.content_margin_top = 12.0
	popup_style.content_margin_bottom = 14.0
	mobile_bid_popup.add_theme_stylebox_override("panel", popup_style)
	add_child(mobile_bid_popup)

	var bid_popup_content := VBoxContainer.new()
	bid_popup_content.visible = true
	bid_popup_content.alignment = BoxContainer.ALIGNMENT_CENTER
	bid_popup_content.add_theme_constant_override("separation", 10)
	mobile_bid_popup.add_child(bid_popup_content)
	var bid_title := Label.new()
	bid_title.name = "BidTitle"
	bid_title.text = tr("MOBILE_BID_CHOOSE")
	bid_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bid_title.add_theme_font_size_override("font_size", 28)
	bid_title.add_theme_color_override("font_color", Color(1.0, 0.86, 0.48, 1.0))
	bid_popup_content.add_child(bid_title)
	bid_controls.reparent(bid_popup_content)
	bid_controls.columns = 7
	bid_controls.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	bid_controls.add_theme_constant_override("h_separation", 10)
	bid_controls.add_theme_constant_override("v_separation", 10)


func _queue_mobile_top_bar_layout() -> void:
	call_deferred("_position_mobile_top_bar_content")


func _position_mobile_top_bar_content() -> void:
	if not mobile_table_layout or not is_instance_valid(mobile_top_bar):
		return
	var row := mobile_top_bar.get_node("MobileTopRow") as Control
	var width := row.size.x
	var history_size := round_history_toggle_button.get_combined_minimum_size()
	var menu_size := pause_menu_button.get_combined_minimum_size()
	var score_size := score_sheet_toggle_button.get_combined_minimum_size()
	var menu_left := width - menu_size.x
	var score_left := menu_left - 10.0 - score_size.x
	_set_control_layout(round_history_toggle_button, 0.0, 0.5, 0.0, 0.5, PhoneTable.SAFE_LEFT, -history_size.y / 2.0, PhoneTable.SAFE_LEFT + history_size.x, history_size.y / 2.0)
	_set_control_layout(pause_menu_button, 0.0, 0.5, 0.0, 0.5, menu_left, -menu_size.y / 2.0, width, menu_size.y / 2.0)
	_set_control_layout(score_sheet_toggle_button, 0.0, 0.5, 0.0, 0.5, score_left, -score_size.y / 2.0, menu_left - 10.0, score_size.y / 2.0)
	# The phase owns a symmetric area around the table center. Neither the
	# trump text nor differently sized translated buttons can move it.
	var phase_half_width := minf(width * 0.18, minf(width / 2.0 - history_size.x - 12.0, score_left - width / 2.0 - 12.0))
	phase_half_width = maxf(1.0, phase_half_width)
	_set_control_layout(phase_label, 0.5, 0.5, 0.5, 0.5, -phase_half_width, -21.0, phase_half_width, 21.0)
	var trump_left := width / 2.0 + phase_half_width + 12.0
	_set_control_layout(table_header, 0.0, 0.5, 0.0, 0.5, trump_left, -21.0, maxf(trump_left + 1.0, score_left - 10.0), 21.0)
	trump_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL


func _on_mobile_sort_pressed() -> void:
	if is_bug_report_review_mode or is_processing_automatic_actions:
		return
	hand_sort_mode = (
		HandSortMode.TRUMPS_LEFT
		if hand_sort_mode == HandSortMode.BY_SUIT
		else HandSortMode.BY_SUIT
	)
	_save_current_session()
	_refresh_ui()


func _on_mobile_bid_menu_pressed() -> void:
	# Kept for compatibility with old saved UI actions. Bids now appear directly
	# on the table whenever the local player may choose one.
	_refresh_mobile_action_dock()


func _close_mobile_bid_fan() -> void:
	mobile_bid_selection_open = false
	if is_instance_valid(mobile_bid_popup):
		mobile_bid_popup.hide()


func _refresh_mobile_action_dock() -> void:
	if not mobile_table_layout or not is_instance_valid(mobile_bid_popup):
		return
	_position_mobile_dock_buttons()
	var action_count := bid_controls.get_child_count()
	var has_actions := action_count > 0 and not is_score_sheet_visible
	if is_instance_valid(mobile_bid_menu_button):
		mobile_bid_menu_button.hide()
		mobile_bid_menu_button.disabled = true
	mobile_bid_selection_open = has_actions
	var bid_title := mobile_bid_popup.find_child("BidTitle", true, false) as Label
	if is_instance_valid(bid_title):
		var only_numeric_buttons := has_actions
		for child in bid_controls.get_children():
			if not child is Button or not (child as Button).text.is_valid_int():
				only_numeric_buttons = false
				break
		bid_title.visible = only_numeric_buttons
	_position_mobile_bid_popup()
	mobile_bid_popup.visible = has_actions

func _position_mobile_bid_popup() -> void:
	if not is_instance_valid(mobile_bid_popup):
		return
	mobile_bid_popup.configure(bid_controls)
	var viewport_size := get_viewport_rect().size
	var tray_size := mobile_bid_popup.get_combined_minimum_size()
	var tray_width := clampf(tray_size.x, 320.0, viewport_size.x - PhoneTable.SAFE_LEFT * 2.0 - 48.0)
	var tray_height := tray_size.y
	var bottom_offset := -454.0
	_set_control_layout(
		mobile_bid_popup,
		0.5,
		1.0,
		0.5,
		1.0,
		-tray_width * 0.5,
		bottom_offset - tray_height,
		tray_width * 0.5,
		bottom_offset
	)

func _create_table_visual_styles() -> void:
	_apply_surround_theme_to_rect(background)
	table_panel.add_theme_stylebox_override(
		"panel",
		_create_flat_style(_get_felt_color().darkened(0.48), Color(0.265, 0.145, 0.058, 1.0), 8, 16, 8)
	)
	player_panel_style = _create_flat_style(Color(0.028, 0.073, 0.052, 0.96), Color(0.38, 0.255, 0.11, 0.86), 1, 10, 3)
	human_player_panel_style = player_panel_style
	active_player_panel_style = _create_flat_style(Color(0.105, 0.12, 0.052, 0.98), Color(0.95, 0.75, 0.28, 1.0), 3, 10, 7)
	active_human_player_panel_style = active_player_panel_style
	card_back_style = _create_flat_style(Color(0.045, 0.11, 0.22, 1.0), Color(0.8, 0.62, 0.25, 1.0), 2, 6, 2)
	deck_trump_card_style = _create_flat_style(Color(0.92, 0.9, 0.76, 1.0), Color(0.88, 0.68, 0.24, 1.0), 2, 8, 3)
	dealer_marker_style = _create_flat_style(Color(0.33, 0.2, 0.07, 1.0), Color(0.96, 0.77, 0.31, 1.0), 2, 18, 3)
	lead_marker_style = _create_flat_style(Color(0.055, 0.2, 0.13, 1.0), Color(0.64, 0.86, 0.52, 1.0), 1, 8, 2)
	avatar_badge_style = _create_flat_style(Color(0.04, 0.1, 0.07, 1.0), Color(0.75, 0.58, 0.2, 1.0), 2, 6, 2)
	active_avatar_badge_style = _create_flat_style(Color(0.12, 0.14, 0.045, 1.0), Color(1.0, 0.82, 0.24, 1.0), 5, 10, 12)
	undo_vote_approved_style = _create_flat_style(Color(0.05, 0.34, 0.14, 0.98), Color(0.62, 0.94, 0.46, 1.0), 2, 14, 2)
	undo_vote_rejected_style = _create_flat_style(Color(0.36, 0.07, 0.06, 0.98), Color(1.0, 0.52, 0.42, 1.0), 2, 14, 2)
	music_player_panel.add_theme_stylebox_override("panel", _create_flat_style(Color(0.012, 0.055, 0.034, 0.94), Color(0.38, 0.255, 0.11, 0.0), 0, 6, 0))
	var round_results_style := _create_flat_style(Color(0.018, 0.08, 0.052, 0.97), Color(0.38, 0.255, 0.11, 0.78), 1, 10, 3)
	round_results_style.content_margin_left = 12.0
	round_results_style.content_margin_top = 12.0
	round_results_style.content_margin_right = 12.0
	round_results_style.content_margin_bottom = 20.0
	round_results_panel.add_theme_stylebox_override("panel", round_results_style)
	round_results_countdown_border = RoundResultsCountdownBorderResource.new()
	round_results_countdown_border.name = "RoundResultsCountdownBorder"
	round_results_countdown_border.visible = false
	round_results_countdown_border.z_index = 20
	round_results_panel.add_child(round_results_countdown_border)
	var round_results_title_style := _create_flat_style(Color(0.15, 0.105, 0.035, 0.96), Color(0.86, 0.64, 0.2, 0.92), 1, 7, 1)
	round_results_title_style.content_margin_left = 8.0
	round_results_title_style.content_margin_right = 8.0
	round_results_title_panel.add_theme_stylebox_override("panel", round_results_title_style)
	var round_history_style := _create_flat_style(Color(0.965, 0.95, 0.89, 0.98), Color(0.45, 0.31, 0.12, 0.9), 2, 10, 3)
	round_history_style.content_margin_left = 10.0
	round_history_style.content_margin_top = 8.0
	round_history_style.content_margin_right = 10.0
	round_history_style.content_margin_bottom = 8.0
	round_history_panel.add_theme_stylebox_override("panel", round_history_style)
	history_label.add_theme_color_override("default_color", Color(0.08, 0.09, 0.075, 1.0))
	history_label.add_theme_color_override("font_color", Color(0.08, 0.09, 0.075, 1.0))
	var first_turn_roll_style := _create_flat_style(Color(0.012, 0.065, 0.04, 0.99), Color(0.91, 0.67, 0.2, 0.96), 2, 14, 8)
	first_turn_roll_style.content_margin_left = 24.0
	first_turn_roll_style.content_margin_top = 20.0
	first_turn_roll_style.content_margin_right = 24.0
	first_turn_roll_style.content_margin_bottom = 20.0
	first_turn_roll_panel.add_theme_stylebox_override("panel", first_turn_roll_style)
	_apply_table_action_button_style(first_turn_roll_button)
	_apply_table_text_button_style(round_history_toggle_button)
	_apply_table_text_button_style(score_sheet_toggle_button)
	_apply_table_text_button_style(pause_menu_button)
	_apply_compact_table_action_button_style(hand_sort_by_suit_button, 34.0)
	_apply_compact_table_action_button_style(hand_sort_trumps_left_button, 34.0)
	_apply_compact_table_action_button_style(undo_button, 34.0)
	_apply_table_action_button_style(next_round_button)
	next_round_button.add_theme_font_size_override("font_size", 18)


func _create_table_surface() -> void:
	# Первый тестовый вариант стола: форму можно позднее заменить на квадратную,
	# не меняя расположение игроков и игровую логику.
	local_table_outer = Panel.new()
	local_table_outer.name = "OvalTableOuter"
	local_table_outer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var outer_table_style := _create_flat_style(_get_table_rim_color(), Color(0.6, 0.39, 0.13, 1.0), 7, 286, 10)
	outer_table_style.corner_detail = 64
	local_table_outer.add_theme_stylebox_override("panel", outer_table_style)
	_set_control_layout(local_table_outer, 0.5, 0.0, 0.5, 0.0, -660.0, 150.0, 660.0, 710.0)
	players_container.add_child(local_table_outer)

	local_table_cloth = Panel.new()
	local_table_cloth.name = "OvalTableCloth"
	local_table_cloth.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var inner_table_style := _create_flat_style(_get_felt_color(), _get_felt_border_color(), 3, 266, 0)
	inner_table_style.corner_detail = 64
	local_table_cloth.add_theme_stylebox_override("panel", inner_table_style)
	local_table_cloth.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	local_table_cloth.offset_left = 18.0
	local_table_cloth.offset_top = 18.0
	local_table_cloth.offset_right = -18.0
	local_table_cloth.offset_bottom = -18.0
	local_table_outer.add_child(local_table_cloth)


func _get_felt_color(theme: int = table_felt_theme) -> Color:
	match clampi(theme, TableFeltTheme.GREEN, TableFeltTheme.BURGUNDY):
		TableFeltTheme.BLUE:
			return Color(0.035, 0.19, 0.34, 1.0)
		TableFeltTheme.BURGUNDY:
			return Color(0.31, 0.055, 0.085, 1.0)
		_:
			return Color(0.035, 0.255, 0.145, 1.0)


func _get_felt_border_color(theme: int = table_felt_theme) -> Color:
	match clampi(theme, TableFeltTheme.GREEN, TableFeltTheme.BURGUNDY):
		TableFeltTheme.BLUE:
			return Color(0.57, 0.76, 0.9, 0.76)
		TableFeltTheme.BURGUNDY:
			return Color(0.91, 0.67, 0.62, 0.76)
		_:
			return Color(0.74, 0.84, 0.66, 0.72)


func _get_surround_color(theme: int = table_surround_theme) -> Color:
	match clampi(theme, TableSurroundTheme.DARK_GREEN, TableSurroundTheme.WARM_FABRIC):
		TableSurroundTheme.DARK_WALNUT:
			return Color(0.115, 0.062, 0.028, 1.0)
		TableSurroundTheme.LIGHT_OAK:
			return Color(0.34, 0.205, 0.095, 1.0)
		TableSurroundTheme.DARK_CLUB:
			return Color(0.025, 0.024, 0.038, 1.0)
		TableSurroundTheme.WARM_FABRIC:
			return Color(0.19, 0.105, 0.075, 1.0)
		_:
			return Color(0.008, 0.05, 0.032, 1.0)


func _get_surround_pattern(theme: int = table_surround_theme) -> int:
	match clampi(theme, TableSurroundTheme.DARK_GREEN, TableSurroundTheme.WARM_FABRIC):
		TableSurroundTheme.DARK_WALNUT, TableSurroundTheme.LIGHT_OAK:
			return 1
		TableSurroundTheme.WARM_FABRIC:
			return 2
		TableSurroundTheme.DARK_CLUB:
			return 3
		_:
			return 0


func _get_table_rim_color() -> Color:
	if table_surround_theme == TableSurroundTheme.LIGHT_OAK:
		return Color(0.31, 0.165, 0.06, 1.0)
	return Color(0.115, 0.062, 0.028, 1.0)


func _apply_surround_theme_to_rect(rect: ColorRect) -> void:
	if not is_instance_valid(rect):
		return
	rect.color = Color.WHITE
	var shader := Shader.new()
	shader.code = TABLE_SURROUND_SHADER_CODE
	var material := ShaderMaterial.new()
	material.shader = shader
	material.set_shader_parameter("base_color", _get_surround_color())
	material.set_shader_parameter("pattern_kind", _get_surround_pattern())
	rect.material = material


func _apply_table_theme() -> void:
	_apply_surround_theme_to_rect(background)
	_apply_surround_theme_to_rect(network_table_backdrop)
	table_panel.add_theme_stylebox_override(
		"panel",
		_create_flat_style(_get_felt_color().darkened(0.48), Color(0.265, 0.145, 0.058, 1.0), 8, 16, 8)
	)
	if is_instance_valid(local_table_outer):
		var outer_style := _create_flat_style(_get_table_rim_color(), Color(0.6, 0.39, 0.13, 1.0), 7, 286, 10)
		outer_style.corner_detail = 64
		local_table_outer.add_theme_stylebox_override("panel", outer_style)
	if is_instance_valid(local_table_cloth):
		var cloth_style := _create_flat_style(_get_felt_color(), _get_felt_border_color(), 3, 266, 0)
		cloth_style.corner_detail = 64
		local_table_cloth.add_theme_stylebox_override("panel", cloth_style)
	if is_instance_valid(network_table_surface):
		network_table_surface.add_theme_stylebox_override(
			"panel",
			_create_flat_style(_get_felt_color().darkened(0.12), _get_table_rim_color().lightened(0.24), 8, 250, 10)
		)
	_refresh_table_theme_preview()


func _create_score_sheet_overlay() -> void:
	score_sheet_backdrop = ColorRect.new()
	score_sheet_backdrop.name = "ScoreSheetBackdrop"
	score_sheet_backdrop.color = Color(0.002, 0.012, 0.008, 0.74)
	score_sheet_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	score_sheet_backdrop.z_index = 110
	score_sheet_backdrop.visible = false
	score_sheet_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	score_sheet_backdrop.gui_input.connect(_on_score_sheet_backdrop_gui_input)
	add_child(score_sheet_backdrop)

	# Расписка открывается отдельным плотным окном поверх стола,
	# чтобы таблицу можно было спокойно прочитать в любой момент партии.
	score_sheet_panel.reparent(self)
	score_sheet_panel.z_index = 111
	var score_sheet_style: StyleBoxFlat = _create_flat_style(Color(0.012, 0.07, 0.045, 1.0), Color(0.78, 0.62, 0.24, 1.0), 3, 14, 10)
	score_sheet_style.content_margin_left = 24.0
	score_sheet_style.content_margin_top = 20.0
	score_sheet_style.content_margin_right = 24.0
	score_sheet_style.content_margin_bottom = 20.0
	score_sheet_panel.add_theme_stylebox_override("panel", score_sheet_style)
	_set_control_layout(score_sheet_panel, 0.5, 0.5, 0.5, 0.5, -780.0, -450.0, 780.0, 450.0)

	score_sheet_close_button = Button.new()
	score_sheet_close_button.name = "ScoreSheetCloseButton"
	score_sheet_close_button.text = "×"
	score_sheet_close_button.tooltip_text = "Закрыть расписку"
	score_sheet_close_button.custom_minimum_size = Vector2(44.0, 44.0)
	score_sheet_close_button.add_theme_font_size_override("font_size", 30)
	score_sheet_close_button.add_theme_color_override("font_color", Color(0.82, 0.9, 0.82, 1.0))
	score_sheet_close_button.add_theme_color_override("font_hover_color", Color(1.0, 0.84, 0.38, 1.0))
	score_sheet_close_button.add_theme_color_override("font_pressed_color", Color(0.98, 0.66, 0.28, 1.0))
	score_sheet_close_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	score_sheet_close_button.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
	score_sheet_close_button.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	score_sheet_close_button.z_index = 112
	score_sheet_close_button.visible = false
	_set_control_layout(score_sheet_close_button, 0.5, 0.5, 0.5, 0.5, 704.0, -438.0, 748.0, -394.0)
	score_sheet_close_button.pressed.connect(_on_score_sheet_toggle_pressed)
	add_child(score_sheet_close_button)


func _create_flat_style(
	background_color: Color,
	border_color: Color,
	border_width: int,
	corner_radius: int,
	shadow_size: int
) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background_color
	style.border_color = border_color
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(corner_radius)
	style.shadow_color = Color(0.0, 0.0, 0.0, 0.45)
	style.shadow_size = shadow_size
	style.shadow_offset = Vector2(0, 2)
	return style


func _apply_minimal_scrollbar_style(scroll_container: ScrollContainer, use_menu_palette := false) -> void:
	if not is_instance_valid(scroll_container):
		return
	var palette := (
		_get_menu_palette()
		if use_menu_palette
		else MenuUiThemeResource.palette(MenuUiThemeStyle.CLASSIC_EMERALD)
	)
	var transparent_track: Color = palette.panel_deep
	transparent_track.a = 0.46
	var focused_track: Color = palette.panel
	focused_track.a = 0.68
	var track := _create_flat_style(transparent_track, Color(palette.border, 0.24), 1, 4, 0)
	var track_focus := _create_flat_style(focused_track, Color(palette.border, 0.46), 1, 4, 0)
	var grabber := _create_flat_style(Color(palette.border, 0.78), Color(palette.border_bright, 0.84), 1, 4, 0)
	var grabber_hover := _create_flat_style(Color(palette.hover, 0.92), palette.border_bright, 1, 4, 2)
	var grabber_pressed := _create_flat_style(palette.border_bright, palette.glow, 1, 4, 1)
	for scroll_bar in [scroll_container.get_v_scroll_bar(), scroll_container.get_h_scroll_bar()]:
		if not is_instance_valid(scroll_bar):
			continue
		scroll_bar.custom_minimum_size = Vector2(7.0, 7.0)
		scroll_bar.add_theme_stylebox_override("scroll", track)
		scroll_bar.add_theme_stylebox_override("scroll_focus", track_focus)
		scroll_bar.add_theme_stylebox_override("grabber", grabber)
		scroll_bar.add_theme_stylebox_override("grabber_highlight", grabber_hover)
		scroll_bar.add_theme_stylebox_override("grabber_pressed", grabber_pressed)


func _apply_table_action_button_style(button: Button) -> void:
	button.add_theme_font_size_override("font_size", 17 if mobile_table_layout else 15)
	button.add_theme_color_override("font_color", Color(0.96, 0.97, 0.94, 1.0))
	button.add_theme_color_override("font_hover_color", Color(1.0, 0.94, 0.72, 1.0))
	button.add_theme_color_override("font_pressed_color", Color(1.0, 0.88, 0.48, 1.0))
	button.add_theme_color_override("font_disabled_color", Color(0.72, 0.74, 0.68, 0.82))
	var normal_style := _create_flat_style(Color(0.012, 0.02, 0.016, 0.98), Color(0.48, 0.35, 0.11, 0.96), 2, 6, 3)
	normal_style.content_margin_left = 10.0
	normal_style.content_margin_right = 10.0
	button.add_theme_stylebox_override("normal", normal_style)
	var hover_style := _create_flat_style(Color(0.09, 0.072, 0.025, 1.0), Color(0.98, 0.77, 0.28, 1.0), 2, 6, 5)
	hover_style.content_margin_left = 10.0
	hover_style.content_margin_right = 10.0
	button.add_theme_stylebox_override("hover", hover_style)
	var pressed_style := _create_flat_style(Color(0.18, 0.125, 0.028, 1.0), Color(1.0, 0.83, 0.33, 1.0), 2, 6, 2)
	pressed_style.content_margin_left = 10.0
	pressed_style.content_margin_right = 10.0
	button.add_theme_stylebox_override("pressed", pressed_style)
	var disabled_style := _create_flat_style(Color(0.022, 0.028, 0.022, 0.94), Color(0.36, 0.29, 0.12, 0.7), 1, 6, 0)
	disabled_style.content_margin_left = 10.0
	disabled_style.content_margin_right = 10.0
	button.add_theme_stylebox_override("disabled", disabled_style)


func _apply_compact_table_action_button_style(button: Button, minimum_height: float) -> void:
	_apply_table_action_button_style(button)
	button.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 14)
	button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	button.custom_minimum_size = Vector2(button.custom_minimum_size.x, minimum_height)
	for style_name in [&"normal", &"hover", &"pressed", &"disabled"]:
		var style := button.get_theme_stylebox(style_name) as StyleBoxFlat
		if style == null:
			continue
		style.content_margin_left = 8.0
		style.content_margin_right = 8.0


func _apply_table_text_button_style(button: Button) -> void:
	button.add_theme_font_size_override("font_size", 18 if mobile_table_layout else 16)
	button.add_theme_color_override("font_color", Color(0.84, 0.91, 0.84, 1.0))
	button.add_theme_color_override("font_hover_color", Color(1.0, 0.84, 0.38, 1.0))
	button.add_theme_color_override("font_pressed_color", Color(0.98, 0.66, 0.28, 1.0))
	button.add_theme_color_override("font_disabled_color", Color(0.5, 0.58, 0.52, 0.75))
	button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("disabled", StyleBoxEmpty.new())
	button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())


func _create_stage_announcement_overlay() -> void:
	stage_announcement_overlay = Control.new()
	stage_announcement_overlay.name = "StageAnnouncementOverlay"
	stage_announcement_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_announcement_overlay.z_index = 95
	stage_announcement_overlay.visible = false
	stage_announcement_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(stage_announcement_overlay)

	stage_announcement_backdrop = ColorRect.new()
	stage_announcement_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_announcement_backdrop.color = Color(0.005, 0.012, 0.009, 0.0)
	stage_announcement_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	stage_announcement_overlay.add_child(stage_announcement_backdrop)

	stage_announcement_panel = PanelContainer.new()
	stage_announcement_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_announcement_panel.pivot_offset = Vector2(430.0, 132.0)
	_set_control_layout(
		stage_announcement_panel,
		0.5,
		0.5,
		0.5,
		0.5,
		-430.0,
		-132.0,
		430.0,
		132.0
	)
	stage_announcement_overlay.add_child(stage_announcement_panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 46)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_right", 46)
	margin.add_theme_constant_override("margin_bottom", 24)
	stage_announcement_panel.add_child(margin)

	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 8)
	margin.add_child(content)

	stage_announcement_top_line = ColorRect.new()
	stage_announcement_top_line.custom_minimum_size = Vector2(0.0, 2.0)
	stage_announcement_top_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(stage_announcement_top_line)

	stage_announcement_stage_label = Label.new()
	stage_announcement_stage_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stage_announcement_stage_label.add_theme_font_override("font", MenuUiThemeResource.body_font())
	stage_announcement_stage_label.add_theme_font_size_override("font_size", 18)
	stage_announcement_stage_label.add_theme_constant_override("outline_size", 5)
	stage_announcement_stage_label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0, 0.86))
	content.add_child(stage_announcement_stage_label)

	stage_announcement_title_label = Label.new()
	stage_announcement_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stage_announcement_title_label.add_theme_font_override("font", MenuUiThemeResource.heading_font())
	stage_announcement_title_label.add_theme_font_size_override("font_size", 52)
	stage_announcement_title_label.add_theme_constant_override("outline_size", 10)
	stage_announcement_title_label.add_theme_constant_override("shadow_offset_x", 0)
	stage_announcement_title_label.add_theme_constant_override("shadow_offset_y", 5)
	stage_announcement_title_label.add_theme_color_override("font_outline_color", Color(0.025, 0.015, 0.005, 0.96))
	stage_announcement_title_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.8))
	content.add_child(stage_announcement_title_label)

	stage_announcement_subtitle_label = Label.new()
	stage_announcement_subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stage_announcement_subtitle_label.add_theme_font_override("font", MenuUiThemeResource.body_font())
	stage_announcement_subtitle_label.add_theme_font_size_override("font_size", 19)
	stage_announcement_subtitle_label.add_theme_constant_override("outline_size", 5)
	stage_announcement_subtitle_label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0, 0.88))
	content.add_child(stage_announcement_subtitle_label)

	stage_announcement_bottom_line = ColorRect.new()
	stage_announcement_bottom_line.custom_minimum_size = Vector2(0.0, 2.0)
	stage_announcement_bottom_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(stage_announcement_bottom_line)


func _show_stage_announcement_if_needed(round_type: int, round_number: int, match_mode: String = FourPlayerSchedule.CLASSIC) -> void:
	if round_number <= 0 or not is_instance_valid(stage_announcement_overlay):
		return
	if round_number < last_announced_round_number:
		last_announced_round_type = -1
		last_announced_round_number = -1
	var stage_changed := round_type != last_announced_round_type
	last_announced_round_type = round_type
	last_announced_round_number = round_number
	# Only announce the first deal of a special stage, never a resumed
	# mid-stage deal or the ordinary deals at the beginning of a party.
	if stage_changed and round_number == _get_stage_first_round_number(round_type, match_mode):
		_show_stage_announcement(round_type)


func _get_stage_first_round_number(round_type: int, match_mode: String = FourPlayerSchedule.CLASSIC) -> int:
	if round_type == Round.RoundType.NORMAL:
		return -1
	if WideSchedule.accepts(match_mode) or DuelSchedule.is_duel(match_mode) or TrioSchedule.is_trio(match_mode):
		var plan_source = WideSchedule if WideSchedule.accepts(match_mode) else (DuelSchedule if DuelSchedule.is_duel(match_mode) else TrioSchedule)
		for number in range(1, plan_source.round_count(match_mode) + 1):
			if int(plan_source.round_plan(match_mode, number).get("round_type", -1)) == round_type:
				return number
		return -1
	return FourPlayerSchedule.stage_start(match_mode, round_type)


func _show_stage_announcement(round_type: int) -> void:
	var stage_number := _get_stage_number(round_type)
	var title_key := "STAGE_NORMAL_TITLE"
	var subtitle_key := "STAGE_NORMAL_SUBTITLE"
	var accent := Color(0.92, 0.7, 0.25, 1.0)
	var panel_tint := Color(0.018, 0.09, 0.057, 0.97)
	match round_type:
		Round.RoundType.DARK:
			title_key = "STAGE_DARK_TITLE"
			subtitle_key = "STAGE_DARK_SUBTITLE"
			accent = Color(0.68, 0.48, 0.96, 1.0)
			panel_tint = Color(0.045, 0.025, 0.09, 0.98)
		Round.RoundType.NO_TRUMP:
			title_key = "STAGE_NO_TRUMP_TITLE"
			subtitle_key = "STAGE_NO_TRUMP_SUBTITLE"
			accent = Color(0.58, 0.8, 1.0, 1.0)
			panel_tint = Color(0.018, 0.055, 0.095, 0.98)
		Round.RoundType.GOLDEN:
			title_key = "STAGE_GOLDEN_TITLE"
			subtitle_key = "STAGE_GOLDEN_SUBTITLE"
			accent = Color(1.0, 0.76, 0.18, 1.0)
			panel_tint = Color(0.12, 0.068, 0.008, 0.98)
		Round.RoundType.MISERE:
			title_key = "STAGE_MISERE_TITLE"
			subtitle_key = "STAGE_MISERE_SUBTITLE"
			accent = Color(0.98, 0.29, 0.25, 1.0)
			panel_tint = Color(0.11, 0.018, 0.02, 0.98)

	var stage_label_template := tr("STAGE_ANNOUNCEMENT_LABEL")
	stage_announcement_stage_label.text = (
		stage_label_template % stage_number
		if "%d" in stage_label_template
		else "%s %d" % [stage_label_template, stage_number]
	)
	stage_announcement_title_label.text = tr(title_key)
	stage_announcement_subtitle_label.text = tr(subtitle_key)
	stage_announcement_stage_label.add_theme_color_override("font_color", Color(accent, 0.94))
	stage_announcement_title_label.add_theme_color_override("font_color", Color(1.0, 0.91, 0.68, 1.0))
	stage_announcement_subtitle_label.add_theme_color_override("font_color", Color(0.9, 0.91, 0.84, 0.96))
	stage_announcement_top_line.color = accent
	stage_announcement_bottom_line.color = accent
	var panel_style := _create_flat_style(panel_tint, accent, 2, 16, 18)
	panel_style.content_margin_left = 10.0
	panel_style.content_margin_top = 8.0
	panel_style.content_margin_right = 10.0
	panel_style.content_margin_bottom = 8.0
	stage_announcement_panel.add_theme_stylebox_override("panel", panel_style)

	if is_instance_valid(stage_announcement_tween):
		stage_announcement_tween.kill()
	stage_announcement_overlay.visible = true
	stage_announcement_backdrop.color = Color(0.005, 0.012, 0.009, 0.0)
	stage_announcement_panel.modulate = Color(1.0, 1.0, 1.0, 0.0)
	stage_announcement_panel.scale = Vector2(0.72, 0.72)
	stage_announcement_tween = create_tween()
	stage_announcement_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	stage_announcement_tween.tween_property(stage_announcement_backdrop, "color:a", 0.64, 0.24)
	stage_announcement_tween.parallel().tween_property(stage_announcement_panel, "modulate:a", 1.0, 0.2)
	stage_announcement_tween.parallel().tween_property(stage_announcement_panel, "scale", Vector2(1.055, 1.055), 0.34).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	stage_announcement_tween.tween_property(stage_announcement_panel, "scale", Vector2.ONE, 0.12).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	stage_announcement_tween.tween_interval(1.55)
	stage_announcement_tween.tween_property(stage_announcement_panel, "modulate:a", 0.0, 0.34)
	stage_announcement_tween.parallel().tween_property(stage_announcement_backdrop, "color:a", 0.0, 0.4)
	stage_announcement_tween.tween_callback(func() -> void:
		stage_announcement_overlay.visible = false
	)


func _get_stage_number(round_type: int) -> int:
	match round_type:
		Round.RoundType.DARK:
			return 2
		Round.RoundType.NO_TRUMP:
			return 3
		Round.RoundType.GOLDEN:
			return 4
		Round.RoundType.MISERE:
			return 5
	return 1


func _get_menu_palette() -> Dictionary:
	return MenuUiThemeResource.palette(menu_ui_theme)


func _refresh_menu_ui_theme() -> void:
	menu_heading_font = MenuUiThemeResource.heading_font()
	menu_body_font = MenuUiThemeResource.body_font()
	menu_button_font = MenuUiThemeResource.button_font(menu_ui_theme)
	if is_instance_valid(menu_overlay):
		menu_overlay.theme = _create_luxury_menu_theme()
	if is_instance_valid(menu_panel):
		menu_panel.add_theme_stylebox_override("panel", _create_luxury_menu_panel_style())
	if is_instance_valid(menu_scroll):
		_apply_minimal_scrollbar_style(menu_scroll, true)
	_refresh_menu_presentation()


func _create_main_menu() -> void:
	menu_overlay = Control.new()
	menu_overlay.name = "MainMenuOverlay"
	_set_control_layout(menu_overlay, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
	menu_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	menu_overlay.z_index = 100
	menu_heading_font = MenuUiThemeResource.heading_font()
	menu_body_font = MenuUiThemeResource.body_font()
	menu_button_font = MenuUiThemeResource.button_font(menu_ui_theme)
	menu_overlay.theme = _create_luxury_menu_theme()
	add_child(menu_overlay)

	menu_background_art = TextureRect.new()
	menu_background_art.name = "MenuBackgroundArt"
	menu_background_art.texture = load(_get_menu_background_texture_path())
	menu_background_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	menu_background_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	menu_background_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	menu_background_art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	menu_overlay.add_child(menu_background_art)

	menu_background_effects = MenuBackgroundEffectsResource.new()
	menu_background_effects.name = "MenuBackgroundEffects"
	menu_background_effects.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	menu_overlay.add_child(menu_background_effects)
	_refresh_menu_background()

	menu_backdrop = ColorRect.new()
	menu_backdrop.color = Color(_get_menu_palette().backdrop, 0.28)
	menu_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	menu_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	menu_backdrop.gui_input.connect(_on_menu_backdrop_gui_input)
	menu_overlay.add_child(menu_backdrop)

	menu_panel = PanelContainer.new()
	menu_panel.name = "MenuPanel"
	_set_control_layout(menu_panel, 0.5, 0.5, 0.5, 0.5, -340.0, -350.0, 340.0, 350.0)
	menu_panel.add_theme_stylebox_override("panel", _create_luxury_menu_panel_style())
	menu_overlay.add_child(menu_panel)

	menu_margin = MarginContainer.new()
	menu_margin.add_theme_constant_override("margin_left", 34)
	menu_margin.add_theme_constant_override("margin_top", 28)
	menu_margin.add_theme_constant_override("margin_right", 34)
	menu_margin.add_theme_constant_override("margin_bottom", 24)
	menu_panel.add_child(menu_margin)

	menu_scroll = ScrollContainer.new()
	menu_scroll.name = "MenuScroll"
	menu_scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	menu_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	menu_margin.add_child(menu_scroll)

	menu_scroll_content_margin = MarginContainer.new()
	menu_scroll_content_margin.name = "MenuScrollContentMargin"
	menu_scroll_content_margin.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_scroll_content_margin.size_flags_vertical = Control.SIZE_EXPAND_FILL
	menu_scroll_content_margin.add_theme_constant_override("margin_left", 18)
	menu_scroll_content_margin.add_theme_constant_override("margin_right", 18)
	menu_scroll.add_child(menu_scroll_content_margin)

	menu_content = VBoxContainer.new()
	menu_content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_content.add_theme_constant_override("separation", 8)
	menu_scroll_content_margin.add_child(menu_content)
	_apply_minimal_scrollbar_style(menu_scroll, true)
	_refresh_menu_presentation()


func _create_luxury_menu_theme() -> Theme:
	var palette := _get_menu_palette()
	var theme := Theme.new()
	theme.default_font = menu_body_font
	theme.default_font_size = 16
	for button_type in ["Button", "OptionButton", "CheckButton", "MenuButton"]:
		theme.set_font("font", button_type, menu_button_font)
		theme.set_color("font_color", button_type, palette.button_text)
		theme.set_color("font_hover_color", button_type, palette.glow)
		theme.set_color("font_pressed_color", button_type, palette.border_bright)
		theme.set_color("font_disabled_color", button_type, palette.disabled)
	for text_type in ["Label", "RichTextLabel", "LineEdit", "TextEdit"]:
		theme.set_font("font", text_type, menu_body_font)
	theme.set_font("normal_font", "RichTextLabel", menu_body_font)
	theme.set_font("bold_font", "RichTextLabel", menu_button_font)
	theme.set_color("font_color", "Label", palette.text)
	theme.set_color("default_color", "RichTextLabel", palette.text)
	theme.set_font("font", "PopupMenu", menu_body_font)
	theme.set_color("font_color", "PopupMenu", palette.text)
	theme.set_color("font_hover_color", "PopupMenu", palette.glow)

	var input_normal := _create_flat_style(Color(palette.field, 0.97), Color(palette.border, 0.86), 2, 6, 2)
	input_normal.content_margin_left = 14.0
	input_normal.content_margin_right = 14.0
	var input_focus := _create_flat_style(Color(palette.button_hover, 0.98), palette.border_bright, 2, 6, 5)
	input_focus.content_margin_left = 14.0
	input_focus.content_margin_right = 14.0
	for type_name in ["LineEdit", "TextEdit"]:
		theme.set_stylebox("normal", type_name, input_normal)
		theme.set_stylebox("focus", type_name, input_focus)
		theme.set_color("font_color", type_name, palette.text)
		theme.set_color("font_placeholder_color", type_name, Color(palette.secondary, 0.78))

	theme.set_stylebox("normal", "OptionButton", input_normal)
	theme.set_stylebox("hover", "OptionButton", input_focus)
	theme.set_stylebox("pressed", "OptionButton", input_focus)
	theme.set_color("font_color", "OptionButton", palette.text)
	theme.set_color("font_hover_color", "OptionButton", palette.glow)
	return theme


func _create_luxury_menu_panel_style() -> StyleBoxFlat:
	var palette := _get_menu_palette()
	var style := _create_flat_style(Color(palette.panel_deep, 0.94), Color(palette.border, 0.96), 3, 10, 22)
	style.border_width_top = 4
	style.border_width_bottom = 4
	style.shadow_color = Color(0.0, 0.0, 0.0, 0.78)
	style.shadow_offset = Vector2(0.0, 8.0)
	style.content_margin_left = 2.0
	style.content_margin_top = 2.0
	style.content_margin_right = 2.0
	style.content_margin_bottom = 2.0
	return style


func _refresh_menu_presentation(wide := false, compact_main := false) -> void:
	if not is_instance_valid(menu_panel):
		return
	menu_panel_half_width = minf(800.0, (get_viewport_rect().size.x - 64.0) * 0.5) if mobile_reading_page else (610.0 if wide or mobile_table_layout else 370.0)
	var half_height := 420.0 if wide else 305.0 if compact_main else 390.0
	_set_control_layout(menu_panel, 0.5, 0.5, 0.5, 0.5, -menu_panel_half_width, -half_height, menu_panel_half_width, half_height)
	menu_panel.add_theme_stylebox_override("panel", _create_luxury_menu_panel_style())
	_queue_menu_panel_fit()
	if is_instance_valid(menu_background_art):
		menu_background_art.visible = not is_pause_menu_open
		if menu_background_art.visible:
			_refresh_menu_background()
	if is_instance_valid(menu_background_effects):
		menu_background_effects.visible = not is_pause_menu_open
	if is_instance_valid(menu_backdrop):
		var palette := _get_menu_palette()
		menu_backdrop.material = _create_menu_backdrop_material() if is_pause_menu_open else null
		var background_dim_alpha := 0.18 if _get_effective_menu_background_theme() == MenuBackgroundTheme.NIGHT_CITY else 0.28
		menu_backdrop.color = Color(palette.backdrop, background_dim_alpha) if not is_pause_menu_open else Color(palette.panel_deep, 0.98)


func _queue_menu_panel_fit() -> void:
	menu_panel_last_content_height = -1.0
	menu_panel_last_viewport_height = -1.0


func _fit_menu_panel_to_content() -> void:
	if not is_instance_valid(menu_panel) or not is_instance_valid(menu_content):
		return
	var viewport_height := get_viewport_rect().size.y
	var maximum_height := viewport_height - 32.0 if mobile_reading_page else minf(980.0, viewport_height - 64.0)
	if mobile_reading_page:
		menu_panel_half_width = minf(800.0, (get_viewport_rect().size.x - 64.0) * 0.5)
	var vertical_margins := 62.0
	if is_instance_valid(menu_margin):
		vertical_margins = float(
			menu_margin.get_theme_constant("margin_top")
			+ menu_margin.get_theme_constant("margin_bottom")
			+ 10
		)
	var content_height := menu_content.get_combined_minimum_size().y
	menu_panel_last_content_height = content_height
	menu_panel_last_viewport_height = viewport_height
	var desired_height := maximum_height if mobile_reading_page else clampf(content_height + vertical_margins, 250.0, maximum_height)
	var half_height := desired_height * 0.5
	_set_control_layout(
		menu_panel,
		0.5,
		0.5,
		0.5,
		0.5,
		-menu_panel_half_width,
		-half_height,
		menu_panel_half_width,
		half_height
	)


func _update_menu_panel_fit_if_needed() -> void:
	if (
		not is_instance_valid(menu_overlay)
		or not menu_overlay.visible
		or not is_instance_valid(menu_content)
	):
		return
	var content_height := menu_content.get_combined_minimum_size().y
	var viewport_height := get_viewport_rect().size.y
	if (
		not is_equal_approx(content_height, menu_panel_last_content_height)
		or not is_equal_approx(viewport_height, menu_panel_last_viewport_height)
	):
		_fit_menu_panel_to_content()


func _get_menu_background_texture_path() -> String:
	match _get_effective_menu_background_theme():
		MenuBackgroundTheme.DAY:
			return MENU_BACKGROUND_DAY_TEXTURE_PATH
		MenuBackgroundTheme.NIGHT_CITY:
			return MENU_BACKGROUND_NIGHT_CITY_TEXTURE_PATH
		_:
			return MENU_BACKGROUND_NIGHT_TEXTURE_PATH


func _get_effective_menu_background_theme() -> MenuBackgroundTheme:
	if menu_background_theme != MenuBackgroundTheme.AUTO:
		return menu_background_theme
	var date_time := Time.get_datetime_dict_from_system()
	var hour := int(date_time.get("hour", 12))
	return (
		MenuBackgroundTheme.DAY
		if hour >= MENU_DAY_START_HOUR and hour < MENU_NIGHT_START_HOUR
		else MenuBackgroundTheme.EVENING
	)


func _refresh_menu_background() -> void:
	var effective_theme := _get_effective_menu_background_theme()
	if is_instance_valid(menu_background_art):
		menu_background_art.texture = load(_get_menu_background_texture_path())
	if is_instance_valid(menu_background_effects):
		var effect_kind: int = MenuBackgroundEffectsResource.BackgroundKind.EVENING
		if effective_theme == MenuBackgroundTheme.DAY:
			effect_kind = MenuBackgroundEffectsResource.BackgroundKind.DAY
		elif effective_theme == MenuBackgroundTheme.NIGHT_CITY:
			effect_kind = MenuBackgroundEffectsResource.BackgroundKind.NIGHT_CITY
		menu_background_effects.set_background_kind(effect_kind)
	if is_instance_valid(menu_backdrop) and not is_pause_menu_open:
		var palette := _get_menu_palette()
		var dim_alpha := 0.18 if effective_theme == MenuBackgroundTheme.NIGHT_CITY else 0.28
		menu_backdrop.color = Color(palette.backdrop, dim_alpha)


func _show_main_menu() -> void:
	is_pause_menu_open = false
	_stop_background_music()
	menu_overlay.visible = true
	_refresh_music_player()
	_build_main_menu_content()


func _hide_main_menu() -> void:
	menu_overlay.visible = false
	_start_background_music()
	_refresh_music_player()


func _create_menu_backdrop_material() -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = """
		shader_type canvas_item;

		uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

		void fragment() {
			vec4 table = textureLod(screen_texture, SCREEN_UV, 3.0);
			vec3 overlay = vec3(0.006, 0.055, 0.034);
			COLOR = vec4(mix(table.rgb, overlay, 0.72), 1.0);
		}
	"""
	var material := ShaderMaterial.new()
	material.shader = shader
	return material


func _on_menu_backdrop_gui_input(event: InputEvent) -> void:
	if not is_pause_menu_open or is_bug_report_review_mode:
		return

	var mouse_button_event: InputEventMouseButton = event as InputEventMouseButton
	if mouse_button_event != null and mouse_button_event.button_index == MOUSE_BUTTON_LEFT and mouse_button_event.pressed:
		_resume_current_game()


func _build_main_menu_content() -> void:
	online_hub_is_open = false
	account_menu_is_open = false
	_clear_children(menu_content)
	if mobile_table_layout:
		_build_mobile_main_menu_content()
		return
	_refresh_menu_presentation(false, true)
	_add_menu_title("PROJECT JOKER", "")
	_add_menu_spacer(2.0)
	if _has_saved_session():
		_add_menu_button(tr("MENU_CONTINUE"), _on_continue_saved_game_pressed)
	_add_menu_button(tr("MENU_NEW_BOTS"), _show_new_game_setup)
	_add_menu_button(tr("MENU_ONLINE"), _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, true))
	_add_menu_button(tr("MENU_TUTORIAL"), _show_tutorial_menu)
	_add_menu_button(tr("MENU_PROFILE"), _show_profile_menu)
	_add_menu_button(tr("MENU_STATISTICS"), _show_statistics_menu)
	_add_menu_button(tr("MENU_SETTINGS"), _show_settings_menu)
	_add_menu_button(tr("MENU_QUIT"), _on_quit_pressed)


func _build_mobile_main_menu_content() -> void:
	_refresh_menu_presentation(true)

	if OS.has_feature("android"):
		var exit_row := HBoxContainer.new()
		exit_row.alignment = BoxContainer.ALIGNMENT_END
		menu_content.add_child(exit_row)
		var exit_button := _create_menu_button("×", _on_quit_pressed)
		exit_button.name = "MobileMainExitButton"
		exit_button.tooltip_text = tr("MENU_QUIT")
		exit_button.custom_minimum_size = Vector2(76.0, 68.0)
		exit_button.add_theme_font_size_override("font_size", 34)
		PhoneTable.action_style(exit_button)
		exit_row.add_child(exit_button)

	_add_menu_title("PROJECT JOKER", "")
	_add_menu_spacer(6.0)

	var tile_rows := VBoxContainer.new()
	tile_rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tile_rows.add_theme_constant_override("separation", 18)
	menu_content.add_child(tile_rows)

	var first_row := HBoxContainer.new()
	first_row.alignment = BoxContainer.ALIGNMENT_CENTER
	first_row.add_theme_constant_override("separation", 18)
	tile_rows.add_child(first_row)
	if _has_saved_session():
		_add_mobile_main_menu_tile(first_row, tr("MENU_CONTINUE"), _on_continue_saved_game_pressed)
	_add_mobile_main_menu_tile(first_row, tr("MENU_NEW_BOTS"), _show_new_game_setup)
	_add_mobile_main_menu_tile(first_row, tr("MENU_ONLINE"), _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, true))

	var second_row := HBoxContainer.new()
	second_row.alignment = BoxContainer.ALIGNMENT_CENTER
	second_row.add_theme_constant_override("separation", 18)
	tile_rows.add_child(second_row)
	_add_mobile_main_menu_tile(second_row, tr("MENU_TUTORIAL"), _show_tutorial_menu)
	_add_mobile_main_menu_tile(second_row, tr("MENU_PROFILE"), _show_profile_menu)
	_add_mobile_main_menu_tile(second_row, tr("MENU_SETTINGS"), _show_settings_menu)
	_queue_menu_panel_fit()


func _add_mobile_main_menu_tile(parent: Container, label_text: String, callback: Callable) -> void:
	var button := _create_menu_button(label_text, callback)
	_apply_mobile_menu_tile_style(button)
	parent.add_child(button)


func _apply_mobile_menu_tile_style(button: Button) -> void:
	button.text = button.text.to_upper()
	button.custom_minimum_size = Vector2(255.0, 162.0) if mobile_compact_menu else Vector2(300.0, 190.0)
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", 20 if mobile_compact_menu else 24)
	button.set_meta("mobile_compact_tile", mobile_compact_menu)
	button.set_meta("mobile_menu_tile", true)
	if mobile_reading_page or mobile_settings_page:
		button.custom_minimum_size = Vector2(270, 96)
		button.add_theme_font_size_override("font_size", 28)
		button.set_meta("mobile_small_action_tile", true)
	_apply_beveled_menu_button_style(button, false)


func _get_build_version_text() -> String:
	return tr("BUILD_PLAYER") % GAME_VERSION


func _show_developer_tools_menu() -> void:
	online_hub_is_open = false
	_clear_children(menu_content)
	_add_menu_title("Инструменты разработчика", "Локальные проверки, отчёты и подготовка Steam — эти пункты не войдут в публичное меню")
	_add_menu_spacer(14.0)
	_add_menu_button("Загрузить отчёт", _open_bug_report_file_dialog)
	_add_menu_button("Сетевая партия (локально)", _show_network_party_lobby, true)
	_add_menu_button("Локальная сеть (тест)", _show_loopback_network_test_menu)
	_add_menu_button("Steam · диагностика", _show_steam_diagnostics_menu)
	_add_menu_button("Steam-комната (тест)", _show_steam_lobby_menu)
	_add_menu_spacer(10.0)
	_add_menu_button("Назад", _build_main_menu_content)


func _show_online_hub(tab: int = OnlineHubTab.OPEN_TABLES, request_refresh := false) -> void:
	is_pause_menu_open = false
	account_menu_is_open = false
	online_hub_is_open = true
	online_hub_tab = clampi(tab, OnlineHubTab.OPEN_TABLES, OnlineHubTab.MY_GAMES)
	menu_overlay.visible = true
	_clear_children(menu_content)
	_refresh_menu_presentation(true)
	_add_menu_title("Играть по сети", "Единые комнаты Project Joker для телефонов и компьютеров")
	_add_menu_spacer(10.0)
	_add_online_hub_tabs()
	_add_menu_spacer(12.0)

	match online_hub_tab:
		OnlineHubTab.CREATE_ROOM:
			_build_online_friends_tab()
		OnlineHubTab.MY_GAMES:
			_build_online_my_games_tab()
		_:
			_build_online_open_tables_tab()

	_add_menu_spacer(14.0)
	_add_menu_button("Назад", _build_main_menu_content)
	if request_refresh and online_hub_tab == OnlineHubTab.OPEN_TABLES:
		if remote_enet_match == null or not remote_enet_match.is_running():
			call_deferred("_on_connect_remote_enet_pressed")
		else:
			call_deferred("_on_refresh_remote_lobbies_pressed")


func _add_online_hub_tabs() -> void:
	var tabs := GridContainer.new()
	tabs.columns = 3
	tabs.add_theme_constant_override("h_separation", 10)
	tabs.add_theme_constant_override("v_separation", 10)
	tabs.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_content.add_child(tabs)
	var tab_labels := ["Комнаты", "Друзья", "Моя игра"]
	for tab_index in tab_labels.size():
		var button := _create_menu_button(
			tab_labels[tab_index],
			_show_online_hub.bind(tab_index, tab_index == OnlineHubTab.OPEN_TABLES),
			tab_index == online_hub_tab
		)
		button.name = "OnlineHubTab%d" % tab_index
		button.custom_minimum_size = Vector2(220.0, 72.0) if not mobile_table_layout else Vector2(260.0, 82.0)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.add_theme_font_size_override("font_size", 18 if not mobile_table_layout else 21)
		button.disabled = tab_index == online_hub_tab
		_apply_beveled_menu_button_style(button, tab_index == online_hub_tab)
		tabs.add_child(button)


func _build_online_open_tables_tab() -> void:
	_add_menu_label("Сервер Project Joker", 20, Color(0.97, 0.86, 0.55, 1.0))
	var remote_status := tr("Сервер ещё не подключён.")
	if remote_enet_match != null:
		remote_status = str(remote_enet_match.status_text)
	_add_menu_label(remote_status, 15, Color(0.72, 0.9, 0.62, 1.0))
	if _is_lan_test_build() and (remote_enet_match == null or not remote_enet_match.is_running()):
		var host_edit := LineEdit.new()
		host_edit.name = "RemoteLanTestHost"
		host_edit.placeholder_text = tr("REMOTE_LAN_TEST_ADDRESS")
		host_edit.text = remote_lan_test_host
		host_edit.max_length = 15
		host_edit.custom_minimum_size.y = 52.0
		host_edit.text_changed.connect(func(value: String): remote_lan_test_host = value.strip_edges())
		menu_content.add_child(host_edit)
	var action_grid := _create_online_action_grid()
	if remote_enet_match == null or not remote_enet_match.is_running():
		_add_online_action_tile(action_grid, "Подключиться к серверу", _on_connect_remote_enet_pressed, true)
	else:
		_add_online_action_tile(action_grid, "Обновить список", _on_refresh_remote_lobbies_pressed)
		_add_online_action_tile(action_grid, "Создать комнату", _show_remote_create_lobby_menu, true)
		if remote_enet_match.is_in_room():
			_add_online_action_tile(action_grid, "Вернуться в текущую комнату", _show_remote_enet_lobby, true)
		elif remote_enet_saved_lobby_id > 0 and not remote_enet_session_token.is_empty():
			_add_online_action_tile(action_grid, "Переподключиться к сохранённой комнате", _on_reconnect_saved_remote_lobby_pressed, true)
		_add_menu_spacer(8.0)
		_add_menu_label("Комнаты", 19, Color(0.97, 0.86, 0.55, 1.0))
		var remote_lobbies: Array[Dictionary] = remote_enet_match.get_lobbies()
		if not remote_enet_match.directory_ready:
			_add_menu_label("Получаем список комнат…", 14, Color(0.72, 0.85, 0.76, 1.0))
		elif remote_lobbies.is_empty():
			_add_menu_label("Комнат пока нет. Создай первую и дождись игроков.", 14, Color(0.72, 0.85, 0.76, 1.0))
		else:
			var remote_grid := _create_remote_lobby_cards_grid()
			for summary in remote_lobbies:
				_add_remote_lobby_card(summary, remote_grid)


func _create_online_action_grid() -> GridContainer:
	var grid := GridContainer.new()
	grid.columns = 2 if mobile_table_layout else 3
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	menu_content.add_child(grid)
	return grid


func _add_online_action_tile(parent: Container, label_text: String, callback: Callable, emphasized := false) -> Button:
	var button := _create_menu_button(label_text, callback, emphasized)
	button.custom_minimum_size = Vector2(280.0, 86.0) if mobile_table_layout else Vector2(230.0, 74.0)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", 20 if mobile_table_layout else 17)
	_apply_beveled_menu_button_style(button, emphasized)
	parent.add_child(button)
	return button


func _create_remote_lobby_cards_grid() -> GridContainer:
	var grid := GridContainer.new()
	# Landscape phones have enough horizontal room for three compact cards. Two
	# rows then expose six rooms at once without shrinking the useful text.
	grid.columns = 3
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 10 if mobile_table_layout else 12)
	grid.add_theme_constant_override("v_separation", 8 if mobile_table_layout else 12)
	menu_content.add_child(grid)
	return grid


func _add_remote_lobby_card(summary: Dictionary, parent: Container) -> void:
	var room_id := int(summary.get("room_id", 0))
	if room_id <= 0:
		return
	var is_private := bool(summary.get("is_private", false))
	var state := str(summary.get("state", "waiting"))
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(230.0, 128.0) if mobile_table_layout else Vector2(300.0, 148.0)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override("panel", _create_flat_style(Color(0.018, 0.105, 0.072, 0.96), Color(0.72, 0.5, 0.16, 1.0), 2, 12, 3))
	parent.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 3 if mobile_table_layout else 5)
	card.add_child(content)
	var title := Label.new()
	title.text = ("%s  " % ("🔒" if is_private else "🌐")) + str(summary.get("room_name", tr("Комната %d") % room_id))
	title.add_theme_font_override("font", menu_heading_font)
	title.add_theme_font_size_override("font_size", 20 if mobile_table_layout else 19)
	title.add_theme_color_override("font_color", Color(0.98, 0.84, 0.52, 1.0))
	title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	content.add_child(title)
	var state_text := tr("идёт партия") if state == "playing" else tr("завершена") if state == "finished" else tr("ожидает игроков")
	var game_type_text := tr("Рейтинг") if str(summary.get("game_type", "casual")) == "ranked" else tr("Обычная")
	var room_mode := str(summary.get("match_mode", ""))
	if _remote_mode_is_casual_only(room_mode):
		game_type_text = _remote_alternate_mode_label(room_mode)
	var details := Label.new()
	details.text = "%s · %s · %d/%d\n%s: %s" % [
		game_type_text,
		state_text,
		int(summary.get("member_count", 0)),
		int(summary.get("member_limit", 4)),
		tr("Хост"),
		str(summary.get("host_name", "—"))
	]
	details.add_theme_font_size_override("font_size", 16 if mobile_table_layout else 14)
	details.add_theme_color_override("font_color", Color(0.84, 0.88, 0.78, 1.0))
	content.add_child(details)
	var is_saved_room := room_id == remote_enet_saved_lobby_id and (not remote_enet_session_token.is_empty() or not remote_account_id.is_empty())
	var button_text := tr("Переподключиться") if state == "playing" and is_saved_room else tr("Ввести пароль") if is_private else tr("Войти")
	var button := _create_menu_button(button_text, _on_remote_lobby_card_pressed.bind(room_id, is_private), is_saved_room)
	button.custom_minimum_size = Vector2(190.0 if mobile_table_layout else 170.0, 36.0 if mobile_table_layout else 38.0)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", 17 if mobile_table_layout else 15)
	button.disabled = state == "finished" or (state == "playing" and not is_saved_room)
	var button_row := HBoxContainer.new()
	button_row.alignment = BoxContainer.ALIGNMENT_CENTER
	button_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button_row.add_child(button)
	content.add_child(button_row)


func _is_lan_test_build() -> bool:
	return OS.has_feature("turbo_lan_test") or OS.has_feature("trio_lan_test") or OS.has_feature("duel_lan_test") or OS.has_feature("wide_lan_test")


func _validated_lan_host(value: String) -> String:
	var host := value.strip_edges()
	if not host.is_valid_ip_address() or ":" in host:
		return ""
	var parts := host.split(".")
	var first := int(parts[0])
	var second := int(parts[1])
	return host if first == 10 or (first == 172 and second >= 16 and second <= 31) or (first == 192 and second == 168) else ""


func _get_remote_game_server_host() -> String:
	return _validated_lan_host(remote_lan_test_host) if _is_lan_test_build() else REMOTE_GAME_SERVER_HOST


func _prepare_remote_game_server_host() -> String:
	var host := _get_remote_game_server_host()
	if host.is_empty() or not _is_lan_test_build() or host == remote_lan_saved_host:
		return host
	# Room and device tokens belong to the selected test server, never to another address.
	remote_enet_session_token = ""
	remote_enet_saved_lobby_id = 0
	remote_account_id = ""
	remote_account_device_token = ""
	remote_account_recovery_code = ""
	remote_lan_saved_host = host
	_save_persistent_settings()
	return host


func _on_connect_remote_enet_pressed() -> void:
	var host := _prepare_remote_game_server_host()
	if host.is_empty():
		remote_enet_match._set_status(tr("REMOTE_LAN_TEST_ADDRESS"))
		return
	var return_tab := online_hub_tab if online_hub_is_open else OnlineHubTab.OPEN_TABLES
	remote_enet_lobby_is_open = false
	remote_enet_table_presentation = false
	remote_enet_main_table_presentation = false
	steam_p2p_table_presentation = false
	steam_p2p_main_table_presentation = false
	remote_enet_match.account_avatar_index = configured_avatar_indices[HUMAN_PLAYER_INDEX] if configured_avatar_indices[HUMAN_PLAYER_INDEX] < BUILT_IN_AVATAR_COUNT else 0
	remote_enet_match.start_client(
		host,
		REMOTE_GAME_SERVER_PORT,
		configured_player_names[HUMAN_PLAYER_INDEX],
		remote_enet_session_token,
		remote_enet_saved_lobby_id,
		remote_account_device_token,
		"",
		"",
		remote_account_id
	)
	_show_online_hub(return_tab, false)


func _on_refresh_remote_lobbies_pressed() -> void:
	if remote_enet_match != null:
		remote_enet_match.request_lobby_list()


func _on_remote_lobby_card_pressed(room_id: int, is_private: bool) -> void:
	if is_private and not (room_id == remote_enet_saved_lobby_id and (not remote_enet_session_token.is_empty() or not remote_account_id.is_empty())):
		_show_remote_password_prompt(room_id)
		return
	_join_remote_lobby(room_id, "")


func _join_remote_lobby(room_id: int, password: String) -> void:
	if remote_enet_match == null:
		return
	remote_enet_lobby_is_open = true
	remote_enet_table_presentation = true
	if remote_enet_match.join_lobby(room_id, password):
		_show_remote_enet_lobby()


func _on_reconnect_saved_remote_lobby_pressed() -> void:
	_join_remote_lobby(remote_enet_saved_lobby_id, "")


func _show_remote_password_prompt(room_id: int) -> void:
	remote_join_pending_room_id = room_id
	online_hub_is_open = false
	_clear_children(menu_content)
	_refresh_menu_presentation(true)
	_add_menu_title("Закрытая интернет-комната", "Введите пароль, установленный создателем комнаты")
	_add_menu_spacer(12.0)
	remote_join_password_edit = LineEdit.new()
	remote_join_password_edit.name = "RemoteJoinPasswordEdit"
	remote_join_password_edit.placeholder_text = tr("Пароль комнаты")
	remote_join_password_edit.secret = true
	remote_join_password_edit.max_length = 64
	remote_join_password_edit.custom_minimum_size = Vector2(0.0, 52.0)
	remote_join_password_edit.add_theme_font_size_override("font_size", 20)
	menu_content.add_child(remote_join_password_edit)
	_add_menu_spacer(10.0)
	var actions := _create_online_action_grid()
	_add_online_action_tile(actions, "Войти", _on_submit_remote_password_pressed, true)
	_add_online_action_tile(actions, "Назад к списку комнат", _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, false))


func _on_submit_remote_password_pressed() -> void:
	if not is_instance_valid(remote_join_password_edit):
		return
	var password := remote_join_password_edit.text
	if password.is_empty():
		remote_join_password_edit.placeholder_text = tr("Введите пароль")
		return
	_join_remote_lobby(remote_join_pending_room_id, password)


func _show_remote_create_lobby_menu() -> void:
	online_hub_is_open = false
	_clear_children(menu_content)
	_refresh_menu_presentation(true)
	_add_menu_title("Создать интернет-комнату", "Комната появится в общем списке на телефонах и компьютерах")
	_add_menu_spacer(10.0)
	_add_menu_label("Название комнаты", 17)
	remote_room_name_edit = LineEdit.new()
	remote_room_name_edit.name = "RemoteRoomNameEdit"
	remote_room_name_edit.placeholder_text = tr("Например: Вечерняя партия")
	remote_room_name_edit.text = tr("Стол %s") % configured_player_names[HUMAN_PLAYER_INDEX]
	remote_room_name_edit.max_length = 28
	remote_room_name_edit.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_name_edit.add_theme_font_size_override("font_size", 20)
	menu_content.add_child(remote_room_name_edit)
	remote_room_private_toggle = CheckButton.new()
	remote_room_private_toggle.name = "RemoteRoomPrivateToggle"
	remote_room_private_toggle.text = tr("Закрытая комната с паролем")
	remote_room_private_toggle.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_private_toggle.add_theme_font_size_override("font_size", 19)
	remote_room_private_toggle.toggled.connect(_on_remote_private_toggled)
	menu_content.add_child(remote_room_private_toggle)
	remote_room_password_edit = LineEdit.new()
	remote_room_password_edit.name = "RemoteRoomPasswordEdit"
	remote_room_password_edit.placeholder_text = tr("Пароль комнаты")
	remote_room_password_edit.secret = true
	remote_room_password_edit.max_length = 64
	remote_room_password_edit.editable = false
	remote_room_password_edit.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_password_edit.add_theme_font_size_override("font_size", 20)
	menu_content.add_child(remote_room_password_edit)
	_add_menu_label("Тип игры", 17)
	remote_room_game_type_selector = OptionButton.new()
	remote_room_game_type_selector.name = "RemoteRoomGameTypeSelector"
	remote_room_game_type_selector.add_item(tr("Обычная · замена ботом через 5 минут"), 0)
	remote_room_game_type_selector.add_item(tr("Рейтинговая · до 3 дней на возвращение"), 1)
	remote_room_game_type_selector.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_game_type_selector.add_theme_font_size_override("font_size", 19)
	remote_room_game_type_selector.item_selected.connect(_on_remote_room_game_type_selected)
	menu_content.add_child(remote_room_game_type_selector)
	_add_menu_label("Режим партии", 17)
	remote_room_match_mode_selector = OptionButton.new()
	remote_room_match_mode_selector.name = "RemoteRoomMatchModeSelector"
	remote_room_match_mode_selector.add_item(tr("Классическая · каждый за себя"), 0)
	remote_room_match_mode_selector.add_item(tr("Командная 2×2 · партнёры напротив"), 1)
	if remote_enet_match != null and remote_enet_match.server_supports_four_turbo:
		remote_room_match_mode_selector.add_item(tr("REMOTE_TURBO_MODE"), 2)
	if remote_enet_match != null and remote_enet_match.server_supports_four_extended:
		remote_room_match_mode_selector.add_item(tr("REMOTE_EXTENDED_MODE"), 3)
	if remote_enet_match != null and remote_enet_match.server_supports_trio_rooms:
		remote_room_match_mode_selector.add_item(_remote_alternate_mode_label(TrioSchedule.STANDARD), 4)
		remote_room_match_mode_selector.add_item(_remote_alternate_mode_label(TrioSchedule.TURBO), 5)
	if remote_enet_match != null and remote_enet_match.server_supports_duel_rooms:
		remote_room_match_mode_selector.add_item(_remote_alternate_mode_label(DuelSchedule.STANDARD), 6)
		remote_room_match_mode_selector.add_item(_remote_alternate_mode_label(DuelSchedule.TURBO), 7)
	if remote_enet_match != null and remote_enet_match.server_supports_wide_rooms:
		for mode in [WideSchedule.FIVE_STANDARD, WideSchedule.FIVE_TURBO, WideSchedule.SIX_STANDARD, WideSchedule.SIX_TURBO]:
			remote_room_match_mode_selector.add_item(_remote_alternate_mode_label(mode), _remote_alternate_mode_item_id(mode))
	remote_room_match_mode_selector.item_selected.connect(_on_remote_room_match_mode_selected)
	remote_room_match_mode_selector.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_match_mode_selector.add_theme_font_size_override("font_size", 19)
	menu_content.add_child(remote_room_match_mode_selector)
	remote_room_fill_bots_toggle = CheckButton.new()
	remote_room_fill_bots_toggle.name = "RemoteRoomFillBotsToggle"
	remote_room_fill_bots_toggle.text = tr("Заполнить свободные места ботами")
	remote_room_fill_bots_toggle.button_pressed = true
	remote_room_fill_bots_toggle.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_fill_bots_toggle.add_theme_font_size_override("font_size", 19)
	menu_content.add_child(remote_room_fill_bots_toggle)
	_add_menu_label("Сложность ботов", 17)
	remote_room_bot_difficulty_selector = OptionButton.new()
	remote_room_bot_difficulty_selector.name = "RemoteRoomBotDifficultySelector"
	remote_room_bot_difficulty_selector.add_item(tr("Лёгкая"), 0)
	remote_room_bot_difficulty_selector.add_item(tr("Обычная"), 1)
	remote_room_bot_difficulty_selector.add_item(tr("Сложная"), 2)
	remote_room_bot_difficulty_selector.select(1)
	remote_room_bot_difficulty_selector.custom_minimum_size = Vector2(0.0, 52.0)
	remote_room_bot_difficulty_selector.add_theme_font_size_override("font_size", 19)
	menu_content.add_child(remote_room_bot_difficulty_selector)
	_add_menu_label("Открытые и закрытые комнаты видны в списке. У закрытой комнаты отображается замок.", 14, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(10.0)
	var actions := _create_online_action_grid()
	_add_online_action_tile(actions, "Создать комнату", _on_create_remote_lobby_pressed, true)
	_add_online_action_tile(actions, "Назад к списку комнат", _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, false))


func _on_remote_private_toggled(enabled: bool) -> void:
	if is_instance_valid(remote_room_password_edit):
		remote_room_password_edit.editable = enabled
		if not enabled:
			remote_room_password_edit.text = ""


func _on_remote_room_match_mode_selected(_selected_index: int) -> void:
	if not is_instance_valid(remote_room_game_type_selector):
		return
	var casual_only := _remote_mode_is_casual_only(_get_remote_selected_mode(remote_room_match_mode_selector))
	if casual_only:
		remote_room_game_type_selector.select(0)
	remote_room_game_type_selector.set_item_disabled(1, casual_only)
	_on_remote_room_game_type_selected(remote_room_game_type_selector.selected)


func _get_remote_selected_mode(selector: OptionButton) -> String:
	if is_instance_valid(selector):
		match selector.get_selected_id():
			1: return FourPlayerSchedule.TEAMS
			2: return FourPlayerSchedule.TURBO
			3: return FourPlayerSchedule.EXTENDED
			4: return TrioSchedule.STANDARD
			5: return TrioSchedule.TURBO
			6: return DuelSchedule.STANDARD
			7: return DuelSchedule.TURBO
			8: return WideSchedule.FIVE_STANDARD
			9: return WideSchedule.FIVE_TURBO
			10: return WideSchedule.SIX_STANDARD
			11: return WideSchedule.SIX_TURBO
	return FourPlayerSchedule.CLASSIC


func _remote_mode_is_casual_only(mode: String) -> bool:
	return WideSchedule.accepts(mode) or DuelSchedule.is_duel(mode) or TrioSchedule.is_trio(mode) or FourPlayerSchedule.is_casual_only(mode)


func _remote_alternate_mode_item_id(mode: String) -> int:
	match mode:
		WideSchedule.FIVE_STANDARD: return 8
		WideSchedule.FIVE_TURBO: return 9
		WideSchedule.SIX_STANDARD: return 10
		WideSchedule.SIX_TURBO: return 11
		DuelSchedule.STANDARD: return 6
		DuelSchedule.TURBO: return 7
		TrioSchedule.STANDARD: return 4
		TrioSchedule.TURBO: return 5
		FourPlayerSchedule.EXTENDED: return 3
		_: return 2


func _remote_alternate_mode_label(mode: String) -> String:
	match mode:
		WideSchedule.FIVE_STANDARD: return tr("REMOTE_FIVE_STANDARD_MODE")
		WideSchedule.FIVE_TURBO: return tr("REMOTE_FIVE_TURBO_MODE")
		WideSchedule.SIX_STANDARD: return tr("REMOTE_SIX_STANDARD_MODE")
		WideSchedule.SIX_TURBO: return tr("REMOTE_SIX_TURBO_MODE")
	if mode == DuelSchedule.STANDARD:
		return tr("REMOTE_DUEL_STANDARD_MODE")
	if mode == DuelSchedule.TURBO:
		return tr("REMOTE_DUEL_TURBO_MODE")
	if mode == TrioSchedule.STANDARD:
		return tr("REMOTE_TRIO_STANDARD_MODE")
	if mode == TrioSchedule.TURBO:
		return tr("REMOTE_TRIO_TURBO_MODE")
	return tr("REMOTE_EXTENDED_MODE") if mode == FourPlayerSchedule.EXTENDED else tr("REMOTE_TURBO_MODE")


func _on_remote_room_game_type_selected(selected_index: int) -> void:
	var is_ranked := selected_index == 1
	if is_instance_valid(remote_room_fill_bots_toggle):
		remote_room_fill_bots_toggle.button_pressed = false if is_ranked else remote_room_fill_bots_toggle.button_pressed
		remote_room_fill_bots_toggle.disabled = is_ranked
	if is_instance_valid(remote_room_bot_difficulty_selector):
		remote_room_bot_difficulty_selector.disabled = is_ranked


func _on_create_remote_lobby_pressed() -> void:
	if remote_enet_match == null or not remote_enet_match.is_directory_connected():
		return
	var room_name := remote_room_name_edit.text if is_instance_valid(remote_room_name_edit) else ""
	var is_private := is_instance_valid(remote_room_private_toggle) and remote_room_private_toggle.button_pressed
	var password := remote_room_password_edit.text if is_instance_valid(remote_room_password_edit) else ""
	if is_private and password.is_empty():
		remote_room_password_edit.placeholder_text = tr("Введите пароль")
		return
	var match_mode := _get_remote_selected_mode(remote_room_match_mode_selector)
	var fill_with_bots := is_instance_valid(remote_room_fill_bots_toggle) and remote_room_fill_bots_toggle.button_pressed
	var bot_difficulty := remote_room_bot_difficulty_selector.get_selected_id() if is_instance_valid(remote_room_bot_difficulty_selector) else 1
	var game_type := "ranked" if is_instance_valid(remote_room_game_type_selector) and remote_room_game_type_selector.get_selected_id() == 1 else "casual"
	remote_enet_lobby_is_open = true
	remote_enet_table_presentation = true
	if remote_enet_match.create_lobby(room_name, is_private, password, match_mode, fill_with_bots, bot_difficulty, game_type):
		_show_remote_enet_lobby()


func _show_remote_enet_lobby() -> void:
	is_pause_menu_open = false
	remote_enet_main_table_presentation = false
	online_hub_is_open = false
	remote_enet_lobby_is_open = true
	remote_enet_table_presentation = true
	menu_overlay.visible = true
	_clear_children(menu_content)
	_refresh_menu_presentation(true)
	var room_title: String = str(remote_enet_match.current_room_name) if remote_enet_match != null and not remote_enet_match.current_room_name.is_empty() else tr("Интернет-комната")
	var privacy_text := tr("закрытая") if remote_enet_match != null and remote_enet_match.current_room_is_private else tr("открытая")
	var game_type_title := tr("рейтинговая") if remote_enet_match != null and remote_enet_match.current_room_game_type == "ranked" else tr("обычная")
	_add_menu_title(room_title, tr("Сервер Project Joker · %s · %s комната · код %d") % [game_type_title, privacy_text, remote_enet_match.current_room_id if remote_enet_match != null else 0])
	_add_menu_spacer(8.0)
	var status: String = tr("Подключение к комнате…") if remote_enet_match == null else str(remote_enet_match.status_text)
	_add_menu_label(status, 18, Color(0.82, 0.94, 0.76, 1.0))
	_add_menu_spacer(8.0)

	var seat_grid := GridContainer.new()
	seat_grid.name = "RemoteLobbySeatGrid"
	seat_grid.columns = 2
	seat_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	seat_grid.add_theme_constant_override("h_separation", 12)
	seat_grid.add_theme_constant_override("v_separation", 12)
	menu_content.add_child(seat_grid)
	if remote_enet_match != null:
		for seat in remote_enet_match.lobby_seats:
			_add_remote_room_seat_tile(seat_grid, seat)

	_add_menu_spacer(12.0)
	if remote_enet_match != null and not remote_enet_match.lobby_round_started:
		if remote_enet_match.is_host():
			_add_menu_label("Настройки владельца", 19, Color(0.97, 0.86, 0.55, 1.0))
			var settings_grid := GridContainer.new()
			settings_grid.columns = 2 if mobile_table_layout else 4
			settings_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			settings_grid.add_theme_constant_override("h_separation", 12)
			settings_grid.add_theme_constant_override("v_separation", 8)
			menu_content.add_child(settings_grid)
			remote_lobby_game_type_selector = OptionButton.new()
			remote_lobby_game_type_selector.name = "RemoteLobbyGameTypeSelector"
			remote_lobby_game_type_selector.add_item(tr("Обычная"), 0)
			remote_lobby_game_type_selector.add_item(tr("Рейтинговая"), 1)
			remote_lobby_game_type_selector.select(1 if remote_enet_match.current_room_game_type == "ranked" else 0)
			var room_mode: String = remote_enet_match.current_room_match_mode
			var casual_only := _remote_mode_is_casual_only(room_mode)
			remote_lobby_game_type_selector.disabled = casual_only
			remote_lobby_game_type_selector.custom_minimum_size = Vector2(260.0, 58.0)
			remote_lobby_game_type_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			remote_lobby_game_type_selector.add_theme_font_size_override("font_size", 18)
			settings_grid.add_child(remote_lobby_game_type_selector)
			remote_lobby_match_mode_selector = OptionButton.new()
			remote_lobby_match_mode_selector.name = "RemoteLobbyMatchModeSelector"
			remote_lobby_match_mode_selector.add_item(tr("Классическая"), 0)
			remote_lobby_match_mode_selector.add_item(tr("Командная 2×2"), 1)
			if casual_only:
				remote_lobby_match_mode_selector.add_item(_remote_alternate_mode_label(room_mode), _remote_alternate_mode_item_id(room_mode))
				remote_lobby_match_mode_selector.select(2)
				remote_lobby_match_mode_selector.disabled = true
			else:
				remote_lobby_match_mode_selector.select(1 if remote_enet_match.current_room_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2 else 0)
			remote_lobby_match_mode_selector.custom_minimum_size = Vector2(260.0, 58.0)
			remote_lobby_match_mode_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			remote_lobby_match_mode_selector.add_theme_font_size_override("font_size", 18)
			settings_grid.add_child(remote_lobby_match_mode_selector)
			remote_lobby_fill_bots_toggle = CheckButton.new()
			remote_lobby_fill_bots_toggle.name = "RemoteLobbyFillBotsToggle"
			remote_lobby_fill_bots_toggle.text = tr("Заполнить ботами")
			remote_lobby_fill_bots_toggle.button_pressed = remote_enet_match.current_room_fill_empty_seats_with_bots
			remote_lobby_fill_bots_toggle.disabled = remote_enet_match.current_room_game_type == "ranked"
			remote_lobby_fill_bots_toggle.custom_minimum_size = Vector2(260.0, 58.0)
			remote_lobby_fill_bots_toggle.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			remote_lobby_fill_bots_toggle.add_theme_font_size_override("font_size", 18)
			settings_grid.add_child(remote_lobby_fill_bots_toggle)
			remote_lobby_bot_difficulty_selector = OptionButton.new()
			remote_lobby_bot_difficulty_selector.name = "RemoteLobbyBotDifficultySelector"
			remote_lobby_bot_difficulty_selector.add_item(tr("Боты: лёгкие"), 0)
			remote_lobby_bot_difficulty_selector.add_item(tr("Боты: обычные"), 1)
			remote_lobby_bot_difficulty_selector.add_item(tr("Боты: сложные"), 2)
			remote_lobby_bot_difficulty_selector.select(remote_enet_match.current_room_bot_difficulty)
			remote_lobby_bot_difficulty_selector.disabled = remote_enet_match.current_room_game_type == "ranked"
			remote_lobby_bot_difficulty_selector.custom_minimum_size = Vector2(260.0, 58.0)
			remote_lobby_bot_difficulty_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			remote_lobby_bot_difficulty_selector.add_theme_font_size_override("font_size", 18)
			settings_grid.add_child(remote_lobby_bot_difficulty_selector)
			remote_lobby_match_mode_selector.item_selected.connect(_on_remote_lobby_settings_changed.unbind(1))
			remote_lobby_game_type_selector.item_selected.connect(_on_remote_lobby_settings_changed.unbind(1))
			remote_lobby_fill_bots_toggle.toggled.connect(_on_remote_lobby_settings_changed.unbind(1))
			remote_lobby_bot_difficulty_selector.item_selected.connect(_on_remote_lobby_settings_changed.unbind(1))
		else:
			var mode_text := tr("Командная 2×2") if remote_enet_match.current_room_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2 else tr("Классическая")
			if _remote_mode_is_casual_only(remote_enet_match.current_room_match_mode):
				mode_text = _remote_alternate_mode_label(remote_enet_match.current_room_match_mode)
			var game_type_text := tr("Рейтинговая") if remote_enet_match.current_room_game_type == "ranked" else tr("Обычная")
			var bots_text := tr("с ботами на свободных местах") if remote_enet_match.current_room_fill_empty_seats_with_bots else tr("только четыре игрока")
			_add_menu_label(tr("%s · режим: %s · %s") % [game_type_text, mode_text, bots_text], 17, Color(0.95, 0.89, 0.7, 1.0))

	_add_menu_spacer(12.0)
	var has_table: bool = remote_enet_match != null and (not remote_enet_match.get_test_table_snapshot().is_empty() or remote_enet_match.is_first_turn_roll_active())
	var actions := _create_online_action_grid()
	if remote_enet_match != null and remote_enet_match.lobby_round_started:
		var early_vote: Dictionary = remote_enet_match.early_reconnect_decision
		if bool(early_vote.get("available", false)):
			var required := int(early_vote.get("required_votes", 0))
			_add_online_action_tile(actions, tr("REMOTE_EARLY_VOTE_CANCEL") % [int(early_vote.get("cancel_votes", 0)), required], _on_remote_early_reconnect_vote.bind("cancel"))
			if bool(early_vote.get("allows_bot", false)):
				_add_online_action_tile(actions, tr("REMOTE_EARLY_VOTE_BOT") % [int(early_vote.get("bot_votes", 0)), required], _on_remote_early_reconnect_vote.bind("bot"))
		var open_table_button := _add_online_action_tile(actions, "Открыть игровой стол", _on_open_network_table_pressed, true)
		open_table_button.disabled = not has_table
		if remote_enet_match.is_host() and remote_enet_match.is_match_finished():
			_add_online_action_tile(actions, tr("Реванш · вернуться в комнату"), _on_remote_return_to_lobby_pressed, true)
	elif remote_enet_match != null and remote_enet_match.is_in_room():
		var ready_text := tr("Отменить готовность") if remote_enet_match.client_ready else tr("Я готов")
		var ready_button := _add_online_action_tile(actions, ready_text, _on_remote_ready_pressed, not remote_enet_match.client_ready)
		ready_button.disabled = not remote_enet_match.client_seat_confirmed
		if remote_enet_match.is_host():
			var start_button := _add_online_action_tile(actions, "Начать матч", _on_remote_start_match_pressed, true)
			start_button.disabled = not remote_enet_match.can_start_match()
	if remote_enet_match != null and remote_enet_match.is_in_room():
		_add_online_action_tile(actions, "Скопировать код комнаты", _on_copy_remote_room_code_pressed)
		_add_online_action_tile(actions, "Покинуть комнату", _on_leave_remote_lobby_pressed)
	_add_online_action_tile(actions, "Назад к списку комнат", _leave_remote_enet_lobby)
	_add_online_action_tile(actions, "Отключиться от сервера", _on_disconnect_remote_enet_pressed)


func _add_remote_room_seat_tile(parent: Container, seat: Dictionary) -> void:
	var player_index := int(seat.get("player_index", -1))
	var is_bot := bool(seat.get("is_bot", false))
	var is_host_seat := bool(seat.get("is_host", false))
	var is_you: bool = remote_enet_match != null and player_index == remote_enet_match.client_player_index
	var is_ready := bool(seat.get("ready", seat.get("confirmed", false)))
	var is_connected := bool(seat.get("connected", false))
	var is_reconnecting := bool(seat.get("reconnecting", false))
	var is_temporary_bot := bool(seat.get("is_temporary_bot", false))
	var is_forfeited := bool(seat.get("forfeited", false))
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(360.0, 112.0)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var border_color := Color(0.95, 0.72, 0.22, 1.0) if is_you else Color(0.3, 0.58, 0.4, 1.0)
	card.add_theme_stylebox_override("panel", _create_flat_style(Color(0.015, 0.095, 0.064, 0.98), border_color, 2, 12, 12))
	parent.add_child(card)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 4)
	card.add_child(content)
	var name_label := Label.new()
	var player_name := str(seat.get("display_name", tr("Свободное место")))
	var marks: Array[String] = []
	if is_host_seat:
		marks.append(tr("владелец"))
	if is_you:
		marks.append(tr("это ты"))
	if is_bot:
		marks.append(tr("бот"))
	name_label.text = tr("Место %d · %s") % [player_index + 1, player_name]
	if not marks.is_empty():
		name_label.text += " · " + ", ".join(marks)
	name_label.add_theme_font_override("font", menu_heading_font)
	name_label.add_theme_font_size_override("font_size", 18)
	name_label.add_theme_color_override("font_color", Color(0.98, 0.84, 0.52, 1.0))
	name_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(name_label)
	var state_label := Label.new()
	if is_forfeited:
		state_label.text = tr("Техническое поражение · место занял бот")
	elif is_reconnecting:
		var seconds_left := maxi(0, int(seat.get("reconnect_deadline_unix", 0)) - int(Time.get_unix_time_from_system()))
		state_label.text = tr("Ждём возвращения · осталось %s") % _format_reconnect_time_left(seconds_left)
	elif is_temporary_bot:
		state_label.text = tr("Временный бот играет · место сохранено")
	elif bool(seat.get("reserved_for_reconnect", false)):
		state_label.text = tr("Ждём переподключения")
	elif is_ready:
		state_label.text = tr("✓ Готов")
	elif is_connected:
		state_label.text = tr("Подключён · ещё не готов")
	else:
		state_label.text = tr("Свободно")
	if int(seat.get("team_id", -1)) >= 0:
		state_label.text += " · " + tr("Команда %d") % (int(seat.get("team_id", 0)) + 1)
	state_label.add_theme_font_size_override("font_size", 16)
	state_label.add_theme_color_override("font_color", Color(0.65, 0.94, 0.68, 1.0) if is_ready else Color(0.78, 0.82, 0.74, 1.0))
	content.add_child(state_label)


func _format_reconnect_time_left(seconds_left: int) -> String:
	if seconds_left >= 2 * 24 * 60 * 60:
		return tr("%d дн. %d ч.") % [seconds_left / (24 * 60 * 60), (seconds_left / (60 * 60)) % 24]
	if seconds_left >= 60 * 60:
		return tr("%d ч. %d мин.") % [seconds_left / (60 * 60), (seconds_left / 60) % 60]
	return tr("%d мин.") % maxi(1, ceili(float(seconds_left) / 60.0))


func _on_remote_ready_pressed() -> void:
	if remote_enet_match != null:
		remote_enet_match.set_ready(not remote_enet_match.client_ready)


func _on_remote_early_reconnect_vote(vote: String) -> void:
	if remote_enet_match != null:
		remote_enet_match.submit_early_reconnect_vote(vote)


func _on_remote_start_match_pressed() -> void:
	if remote_enet_match != null:
		remote_enet_match.start_match()


func _on_remote_return_to_lobby_pressed() -> void:
	if remote_enet_match == null or not remote_enet_match.return_finished_match_to_lobby():
		return
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	first_turn_roll_panel.visible = false
	_show_remote_enet_lobby()


func _on_remote_lobby_settings_changed() -> void:
	if remote_enet_match == null or not remote_enet_match.is_host():
		return
	var match_mode := _get_remote_selected_mode(remote_lobby_match_mode_selector)
	var fill_with_bots := is_instance_valid(remote_lobby_fill_bots_toggle) and remote_lobby_fill_bots_toggle.button_pressed
	var bot_difficulty := remote_lobby_bot_difficulty_selector.get_selected_id() if is_instance_valid(remote_lobby_bot_difficulty_selector) else 1
	var game_type := "ranked" if is_instance_valid(remote_lobby_game_type_selector) and remote_lobby_game_type_selector.get_selected_id() == 1 else "casual"
	remote_enet_match.update_room_settings(match_mode, fill_with_bots, bot_difficulty, game_type)

func _get_remote_enet_seats_text() -> String:
	if remote_enet_match == null or remote_enet_match.lobby_seats.is_empty():
		return tr("Места появятся после ответа сервера.")
	var lines: Array[String] = []
	for seat in remote_enet_match.lobby_seats:
		var player_index := int(seat.get("player_index", -1))
		var player_name := str(seat.get("display_name", tr("Игрок %d") % (player_index + 1)))
		var seat_state := tr("готов") if bool(seat.get("ready", seat.get("confirmed", false))) else tr("подключён") if bool(seat.get("connected", false)) else tr("свободно")
		if bool(seat.get("reconnecting", false)):
			seat_state = tr("переподключается")
		elif bool(seat.get("is_temporary_bot", false)):
			seat_state = tr("временный бот")
		elif bool(seat.get("reserved_for_reconnect", false)):
			seat_state = tr("ждём переподключения")
		var your_mark := " · " + tr("это ты") if player_index == remote_enet_match.client_player_index else ""
		lines.append("%s %d · %s · %s%s" % [tr("Место"), player_index + 1, player_name, seat_state, your_mark])
	return "
".join(lines)

func _on_leave_remote_lobby_pressed() -> void:
	if remote_enet_match != null:
		remote_enet_match.leave_lobby()


func _on_disconnect_remote_enet_pressed() -> void:
	remote_enet_lobby_is_open = false
	remote_enet_table_presentation = false
	remote_enet_main_table_presentation = false
	if remote_enet_match != null:
		remote_enet_match.stop()
	_show_online_hub(OnlineHubTab.OPEN_TABLES, false)


func _leave_remote_enet_lobby() -> void:
	remote_enet_lobby_is_open = false
	_show_online_hub(OnlineHubTab.OPEN_TABLES, false)


func _on_remote_enet_session_token_changed(token: String) -> void:
	remote_enet_session_token = token
	remote_enet_saved_lobby_id = remote_enet_match.saved_room_id if remote_enet_match != null else 0
	_save_persistent_settings()


func _on_remote_account_state_changed() -> void:
	if remote_enet_match == null:
		return
	var state: Dictionary = remote_enet_match.get_account_state()
	if bool(state.get("authenticated", false)):
		remote_account_id = str(state.get("account_id", remote_account_id))
		remote_account_device_token = str(state.get("device_token", remote_account_device_token))
		var active_room_id := maxi(0, int(state.get("active_room_id", 0)))
		if active_room_id > 0:
			remote_enet_saved_lobby_id = active_room_id
		var recovery_code := str(state.get("recovery_code", ""))
		if not recovery_code.is_empty():
			remote_account_recovery_code = recovery_code
		var server_name := str(state.get("display_name", "")).strip_edges()
		if not server_name.is_empty():
			configured_player_names[HUMAN_PLAYER_INDEX] = _sanitize_player_name(server_name, str(PLAYER_NAMES[HUMAN_PLAYER_INDEX]))
		var server_avatar_index := int(state.get("avatar_index", configured_avatar_indices[HUMAN_PLAYER_INDEX]))
		if server_avatar_index >= 0 and server_avatar_index < BUILT_IN_AVATAR_COUNT:
			configured_avatar_indices[HUMAN_PLAYER_INDEX] = server_avatar_index
		var xp_award_variant: Variant = state.get("last_xp_award", {})
		if xp_award_variant is Dictionary and not (xp_award_variant as Dictionary).is_empty():
			var xp_award: Dictionary = xp_award_variant
			action_text = "Получено %d XP: партия %d, победа %d, точные взятки %d.%s" % [
				int(xp_award.get("xp_awarded", 0)),
				int(xp_award.get("base_xp", 0)),
				int(xp_award.get("win_xp", 0)),
				int(xp_award.get("exact_tricks_xp", 0)),
				" Рейтинг: %+d." % int(xp_award.get("rating_delta", 0)) if str(xp_award.get("game_type", "casual")) == "ranked" else ""
			]
	_save_persistent_settings()
	if account_menu_is_open:
		call_deferred("_show_account_menu")


func _on_remote_enet_directory_changed() -> void:
	if online_hub_is_open:
		call_deferred("_show_online_hub", online_hub_tab, false)


func _on_remote_enet_room_joined() -> void:
	remote_enet_saved_lobby_id = remote_enet_match.current_room_id
	remote_enet_lobby_is_open = true
	remote_enet_table_presentation = true
	remote_enet_main_table_presentation = false
	_save_persistent_settings()
	call_deferred("_show_remote_enet_lobby")


func _on_remote_enet_room_left() -> void:
	remote_enet_session_token = ""
	remote_enet_saved_lobby_id = 0
	remote_enet_lobby_is_open = false
	remote_enet_table_presentation = false
	remote_enet_main_table_presentation = false
	_save_persistent_settings()
	call_deferred("_show_online_hub", OnlineHubTab.OPEN_TABLES, false)


func _refresh_remote_enet_status() -> void:
	if remote_enet_match != null and remote_enet_match.early_match_cancelled and (_is_remote_enet_main_table_active() or (remote_enet_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible)):
		_on_close_network_table_pressed()
		return
	if remote_enet_lobby_is_open and is_instance_valid(menu_overlay) and menu_overlay.visible and not _is_remote_enet_main_table_active():
		call_deferred("_show_remote_enet_lobby")
	elif online_hub_is_open:
		call_deferred("_show_online_hub", online_hub_tab, false)
	if _is_remote_enet_main_table_active():
		_refresh_network_main_table()
	elif remote_enet_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible:
		_refresh_network_table_view()


func _get_online_browser_status_text(browser_state: Dictionary) -> String:
	var status := str(browser_state.get("status", "Список комнат ещё не обновлялся."))
	if status.begins_with("Открытых комнат найдено:"):
		return tr("Открытых комнат найдено: %d. Комнат друзей: %d.") % [
			(browser_state.get("public_lobbies", []) as Array).size(),
			(browser_state.get("friend_lobbies", []) as Array).size(),
		]
	return tr(status)


func _create_online_lobby_cards_grid() -> GridContainer:
	var grid := GridContainer.new()
	grid.columns = 3
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	menu_content.add_child(grid)
	return grid


func _add_online_lobby_card(summary: Dictionary, is_friend_lobby: bool, parent: Container) -> void:
	var lobby_id := int(summary.get("lobby_id", 0))
	if lobby_id <= 0:
		return
	var match_state := str(summary.get("match_state", SteamBridge.LOBBY_STATE_WAITING))
	var host_name := str(summary.get("host_name", "")).strip_edges()
	if host_name.is_empty():
		host_name = tr("Steam-игрок")
	var state_text := tr("идёт партия") if match_state == SteamBridge.LOBBY_STATE_PLAYING else tr("ожидает игроков")
	var mode_text := "2×2" if str(summary.get("match_mode", SteamBridge.MATCH_MODE_CLASSIC)) == SteamBridge.MATCH_MODE_TEAMS_2V2 else tr("классика")
	var is_saved_match := lobby_id == active_online_lobby_id
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(340.0, 166.0)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.add_theme_stylebox_override(
		"panel",
		_create_flat_style(
			Color(0.004, 0.047, 0.034, 0.97),
			Color(0.82, 0.58, 0.2, 1.0) if is_saved_match else Color(0.43, 0.3, 0.12, 0.95),
			2,
			7,
			6
		)
	)
	parent.add_child(card)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 14)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_right", 14)
	margin.add_theme_constant_override("margin_bottom", 12)
	card.add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 7)
	margin.add_child(content)

	var title := Label.new()
	title.text = "%s%s" % ["★ " if is_saved_match else "", host_name]
	title.clip_text = true
	title.tooltip_text = host_name
	title.add_theme_font_override("font", menu_heading_font)
	title.add_theme_font_size_override("font_size", 20)
	title.add_theme_color_override("font_color", Color(0.98, 0.84, 0.52, 1.0))
	content.add_child(title)

	var source_text := tr("Друг: %s") % str(summary.get("friend_name", "—")) if is_friend_lobby else tr("Открытая комната")
	var source := Label.new()
	source.text = source_text
	source.add_theme_font_size_override("font_size", 13)
	source.add_theme_color_override("font_color", Color(0.63, 0.75, 0.67, 1.0))
	content.add_child(source)

	var details := Label.new()
	details.text = "%s  ·  %d/%d  ·  %s\n%s" % [
		mode_text,
		int(summary.get("member_count", 0)),
		int(summary.get("member_limit", 4)),
		state_text,
		_get_history_mode_label(int(summary.get("history_mode", NetworkHost.HistoryMode.FULL))),
	]
	details.add_theme_font_size_override("font_size", 14)
	details.add_theme_color_override("font_color", Color(0.84, 0.88, 0.78, 1.0))
	content.add_child(details)

	var button := _create_menu_button(
		tr("Переподключиться") if match_state == SteamBridge.LOBBY_STATE_PLAYING and is_saved_match else tr("Войти"),
		_on_join_online_lobby_pressed.bind(lobby_id, match_state == SteamBridge.LOBBY_STATE_PLAYING),
		is_saved_match
	)
	button.custom_minimum_size = Vector2(0.0, 38.0)
	button.add_theme_font_size_override("font_size", 16)
	button.disabled = match_state == SteamBridge.LOBBY_STATE_PLAYING and not is_saved_match
	button.tooltip_text = tr("Активная партия доступна только её первоначальным участникам.") if button.disabled else tr("Войти в Steam-комнату")
	content.add_child(button)


func _build_online_friends_tab() -> void:
	_add_menu_label("Друзья", 20, Color(0.97, 0.86, 0.55, 1.0))
	_add_menu_label(
		"Все приглашения ведут в те же серверные комнаты. Отдельной Steam-партии больше нет.",
		15,
		Color(0.72, 0.9, 0.62, 1.0)
	)

	var actions := _create_online_action_grid()
	if remote_enet_match == null or not remote_enet_match.is_running():
		_add_online_action_tile(actions, "Подключиться к серверу", _on_connect_remote_enet_pressed, true)
	elif remote_enet_match.is_in_room():
		_add_online_action_tile(actions, "Скопировать код комнаты", _on_copy_remote_room_code_pressed, true)
		_add_online_action_tile(actions, "Открыть текущую комнату", _show_remote_enet_lobby)
	else:
		_add_online_action_tile(actions, "Создать комнату для друзей", _show_remote_create_lobby_menu, true)
		_add_online_action_tile(actions, "Открыть список комнат", _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, true))

	_add_menu_spacer(12.0)
	_add_menu_label("Войти по коду комнаты", 18, Color(0.97, 0.86, 0.55, 1.0))
	var join_fields := GridContainer.new()
	join_fields.columns = 1 if mobile_table_layout else 2
	join_fields.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	join_fields.add_theme_constant_override("h_separation", 12)
	join_fields.add_theme_constant_override("v_separation", 10)
	menu_content.add_child(join_fields)

	online_friend_room_code_edit = LineEdit.new()
	online_friend_room_code_edit.name = "OnlineFriendRoomCodeEdit"
	online_friend_room_code_edit.placeholder_text = tr("Код комнаты")
	online_friend_room_code_edit.max_length = 12
	online_friend_room_code_edit.custom_minimum_size = Vector2(280.0, 56.0)
	online_friend_room_code_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	online_friend_room_code_edit.add_theme_font_size_override("font_size", 20)
	join_fields.add_child(online_friend_room_code_edit)

	online_friend_room_password_edit = LineEdit.new()
	online_friend_room_password_edit.name = "OnlineFriendRoomPasswordEdit"
	online_friend_room_password_edit.placeholder_text = tr("Пароль, если комната закрытая")
	online_friend_room_password_edit.secret = true
	online_friend_room_password_edit.max_length = 64
	online_friend_room_password_edit.custom_minimum_size = Vector2(280.0, 56.0)
	online_friend_room_password_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	online_friend_room_password_edit.add_theme_font_size_override("font_size", 20)
	join_fields.add_child(online_friend_room_password_edit)

	var join_actions := _create_online_action_grid()
	var join_button := _add_online_action_tile(join_actions, "Войти по коду", _on_join_friend_room_code_pressed, true)
	join_button.disabled = remote_enet_match == null or not remote_enet_match.is_directory_connected()
	if not online_invite_feedback.is_empty():
		_add_menu_label(online_invite_feedback, 15, Color(0.95, 0.82, 0.48, 1.0))

	_add_menu_spacer(12.0)
	_add_menu_label("Steam на ПК используется как дополнительный способ входа и приглашения. Сама партия всегда работает через сервер Project Joker и остаётся общей с телефоном.", 14, Color(0.72, 0.85, 0.76, 1.0))


func _on_copy_remote_room_code_pressed() -> void:
	if remote_enet_match == null or not remote_enet_match.is_in_room():
		online_invite_feedback = tr("Сначала войдите в комнату.")
		_show_online_hub(OnlineHubTab.CREATE_ROOM, false)
		return
	var room_id: int = int(remote_enet_match.current_room_id)
	DisplayServer.clipboard_set(str(room_id))
	online_invite_feedback = tr("Код комнаты %d скопирован.") % room_id
	_show_online_hub(OnlineHubTab.CREATE_ROOM, false)


func _on_join_friend_room_code_pressed() -> void:
	if remote_enet_match == null or not remote_enet_match.is_directory_connected():
		online_invite_feedback = tr("Сначала подключитесь к серверу.")
		_show_online_hub(OnlineHubTab.CREATE_ROOM, false)
		return
	var room_id := int(online_friend_room_code_edit.text.strip_edges()) if is_instance_valid(online_friend_room_code_edit) else 0
	if room_id <= 0:
		online_invite_feedback = tr("Введите корректный код комнаты.")
		_show_online_hub(OnlineHubTab.CREATE_ROOM, false)
		return
	var password := online_friend_room_password_edit.text if is_instance_valid(online_friend_room_password_edit) else ""
	online_invite_feedback = ""
	_join_remote_lobby(room_id, password)


func _build_online_create_room_tab() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var current_lobby_id := int(lobby_state.get("lobby_id", 0))
	if current_lobby_id > 0:
		_add_menu_label("Ты уже находишься в Steam-комнате.", 16, Color(0.72, 0.9, 0.62, 1.0))
		_add_menu_button("Вернуться в комнату", _show_steam_lobby_menu, true)
		return

	_add_menu_label("Кто сможет увидеть и открыть комнату", 17)
	online_lobby_visibility_selector = OptionButton.new()
	online_lobby_visibility_selector.name = "OnlineLobbyVisibilitySelector"
	online_lobby_visibility_selector.add_item(tr("Открытая — видна всем"), SteamBridge.LobbyVisibility.PUBLIC)
	online_lobby_visibility_selector.add_item(tr("Только для друзей"), SteamBridge.LobbyVisibility.FRIENDS_ONLY)
	online_lobby_visibility_selector.add_item(tr("По приглашению"), SteamBridge.LobbyVisibility.PRIVATE)
	online_lobby_visibility_selector.select(1)
	online_lobby_visibility_selector.custom_minimum_size = Vector2(0.0, 44.0)
	online_lobby_visibility_selector.add_theme_font_size_override("font_size", 17)
	menu_content.add_child(online_lobby_visibility_selector)
	_add_menu_label(
		"Открытая комната появится в общем списке. Комнату для друзей можно найти через друга или Steam. "
		+ "Комната по приглашению нигде не показывается. Пароль добавим позже, если после тестов он действительно понадобится.",
		14,
		Color(0.72, 0.85, 0.76, 1.0)
	)
	_add_menu_spacer(10.0)
	_add_menu_label("Режим партии", 17)
	online_match_mode_selector = OptionButton.new()
	online_match_mode_selector.name = "OnlineMatchModeSelector"
	online_match_mode_selector.add_item(tr("Классическая · каждый за себя"), 0)
	online_match_mode_selector.add_item(tr("Командная 2×2 · партнёры напротив"), 1)
	online_match_mode_selector.select(0)
	online_match_mode_selector.custom_minimum_size = Vector2(0.0, 44.0)
	online_match_mode_selector.add_theme_font_size_override("font_size", 17)
	menu_content.add_child(online_match_mode_selector)

	online_team_one_name_edit = LineEdit.new()
	online_team_one_name_edit.name = "OnlineTeamOneNameEdit"
	online_team_one_name_edit.placeholder_text = tr("Название команды хоста")
	online_team_one_name_edit.text = tr("Команда 1")
	online_team_one_name_edit.max_length = SteamBridge.TEAM_NAME_MAX_LENGTH
	online_team_one_name_edit.custom_minimum_size = Vector2(0.0, 42.0)
	online_team_one_name_edit.add_theme_font_size_override("font_size", 16)
	menu_content.add_child(online_team_one_name_edit)
	_add_menu_label(
		"В режиме 2×2 места 1 и 3 играют вместе против мест 2 и 4. Название второй команды задаст первый игрок, который её выберет.",
		14,
		Color(0.72, 0.85, 0.76, 1.0)
	)
	_add_menu_label("До 14 символов. Слово «команда» добавлять не нужно.", 13, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(10.0)
	_add_menu_button("Создать комнату", _on_create_online_lobby_pressed, true)


func _build_online_my_games_tab() -> void:
	_add_menu_label("Моя игра", 20, Color(0.97, 0.86, 0.55, 1.0))
	if remote_enet_match != null and remote_enet_match.is_in_room():
		var room_name: String = str(remote_enet_match.current_room_name)
		var privacy_text := tr("закрытая") if remote_enet_match.current_room_is_private else tr("открытая")
		_add_menu_label("%s · #%d · %s" % [room_name, remote_enet_match.current_room_id, privacy_text], 18, Color(0.95, 0.89, 0.7, 1.0))
		_add_menu_label(_get_remote_enet_seats_text(), 16, Color(0.84, 0.88, 0.78, 1.0))
		var actions := _create_online_action_grid()
		var has_table: bool = not remote_enet_match.get_test_table_snapshot().is_empty()
		var open_table_button := _add_online_action_tile(actions, "Открыть игровой стол", _on_open_network_table_pressed, true)
		open_table_button.disabled = not has_table
		_add_online_action_tile(actions, "Открыть комнату", _show_remote_enet_lobby)
		_add_online_action_tile(actions, "Скопировать код комнаты", _on_copy_remote_room_code_pressed)
		_add_online_action_tile(actions, "Покинуть комнату", _on_leave_remote_lobby_pressed)
		return

	if remote_enet_saved_lobby_id > 0 and (not remote_enet_session_token.is_empty() or not remote_account_id.is_empty()):
		_add_menu_label(
			tr("Сохранено место в комнате #%d. Можно вернуться после обрыва связи.") % remote_enet_saved_lobby_id,
			16,
			Color(0.95, 0.89, 0.7, 1.0)
		)
		var reconnect_actions := _create_online_action_grid()
		if remote_enet_match != null and remote_enet_match.is_directory_connected():
			_add_online_action_tile(reconnect_actions, "Переподключиться к партии", _on_reconnect_saved_remote_lobby_pressed, true)
		else:
			_add_online_action_tile(reconnect_actions, "Подключиться и вернуться", _on_connect_remote_enet_pressed, true)
		return

	_add_menu_label("Незавершённых сетевых партий пока нет.", 16, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_label("После входа в серверную комнату она появится здесь автоматически.", 14, Color(0.72, 0.85, 0.76, 1.0))
	var actions := _create_online_action_grid()
	_add_online_action_tile(actions, "Открыть список комнат", _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, true), true)
	if remote_enet_match == null or not remote_enet_match.is_running():
		_add_online_action_tile(actions, "Подключиться к серверу", _on_connect_remote_enet_pressed)


func _get_online_lobby_summary_text(summary: Dictionary) -> String:
	var lobby_id := int(summary.get("lobby_id", 0))
	var state_text := tr("идёт партия") if str(summary.get("match_state", "")) == SteamBridge.LOBBY_STATE_PLAYING else tr("ожидает игроков")
	var host_name := str(summary.get("host_name", "")).strip_edges()
	if host_name.is_empty():
		host_name = tr("неизвестен")
	var mode_text := "2×2" if str(summary.get("match_mode", SteamBridge.MATCH_MODE_CLASSIC)) == SteamBridge.MATCH_MODE_TEAMS_2V2 else tr("классика")
	return tr("Комната %d · %s · хост: %s · %s · участников %d/%d") % [
		lobby_id,
		mode_text,
		host_name,
		state_text,
		int(summary.get("member_count", 0)),
		int(summary.get("member_limit", 4)),
	]


func _request_online_lobby_browser() -> void:
	steam_bridge.request_lobby_browser()


func _on_steam_lobby_browser_updated() -> void:
	if not online_hub_is_open:
		return
	call_deferred("_show_online_hub", online_hub_tab, false)


func _on_create_online_lobby_pressed() -> void:
	var selected_visibility := SteamBridge.LobbyVisibility.FRIENDS_ONLY
	if is_instance_valid(online_lobby_visibility_selector):
		selected_visibility = online_lobby_visibility_selector.get_selected_id()
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	if not bool(lobby_state.get("initialized", false)):
		steam_bridge.initialize_for_diagnostics()
	var match_mode := SteamBridge.MATCH_MODE_CLASSIC
	if is_instance_valid(online_match_mode_selector) and online_match_mode_selector.get_selected_id() == 1:
		match_mode = SteamBridge.MATCH_MODE_TEAMS_2V2
	var team_one_name := online_team_one_name_edit.text if is_instance_valid(online_team_one_name_edit) else tr("Команда 1")
	steam_bridge.create_lobby(selected_visibility, match_mode, team_one_name)
	_show_steam_lobby_menu()


func _on_join_online_lobby_pressed(lobby_id: int, reconnect_to_match := false) -> void:
	if lobby_id <= 0:
		return
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	if not bool(lobby_state.get("initialized", false)):
		steam_bridge.initialize_for_diagnostics()
	pending_online_reconnect = reconnect_to_match
	steam_bridge.join_lobby(lobby_id, "списку комнат")
	_show_steam_lobby_menu()


func _on_return_to_current_online_game() -> void:
	if steam_p2p_match != null and steam_p2p_match.is_running():
		_on_open_steam_p2p_table_pressed()
		return
	_show_steam_lobby_menu()


func _forget_active_online_game() -> void:
	_clear_active_online_game_reference()
	_show_online_hub(OnlineHubTab.MY_GAMES)


func _clear_active_online_game_reference() -> void:
	active_online_lobby_id = 0
	active_online_host_steam_id = 0
	active_online_match_started = false
	pending_online_reconnect = false
	_save_persistent_settings()


func _remember_current_online_lobby() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var lobby_id := int(lobby_state.get("lobby_id", 0))
	if lobby_id <= 0:
		return
	active_online_lobby_id = lobby_id
	active_online_host_steam_id = int(lobby_state.get("lobby_owner", active_online_host_steam_id))
	if str(lobby_state.get("match_state", "")) == SteamBridge.LOBBY_STATE_PLAYING:
		active_online_match_started = true
	_save_persistent_settings()


func _attempt_pending_online_reconnect() -> void:
	if not pending_online_reconnect:
		return
	pending_online_reconnect = false
	if steam_p2p_match != null and steam_p2p_match.is_running():
		_on_open_steam_p2p_table_pressed()
		return
	_on_prepare_steam_p2p_pressed()
	if steam_p2p_match != null and steam_p2p_match.is_running():
		_on_open_steam_p2p_table_pressed()


func _show_steam_diagnostics_menu() -> void:
	online_hub_is_open = false
	_clear_children(menu_content)
	_add_menu_title("Steam · диагностика", "Безопасная проверка среды — без App ID, ключей, лобби и подключения игроков")
	_add_menu_spacer(12.0)

	var diagnostics: Dictionary = steam_bridge.get_diagnostics()
	var runtime_available := bool(diagnostics.get("runtime_available", false))
	var singleton_available := bool(diagnostics.get("singleton_available", false))
	var can_initialize := bool(diagnostics.get("can_initialize", false))
	var app_id_configured := bool(diagnostics.get("app_id_configured", false))
	var initialization_attempted := bool(diagnostics.get("initialization_attempted", false))
	var initialized := bool(diagnostics.get("initialized", false))
	var available_color := Color(0.72, 0.9, 0.62, 1.0)
	var waiting_color := Color(0.96, 0.78, 0.38, 1.0)
	var muted_color := Color(0.72, 0.85, 0.76, 1.0)

	_add_menu_label("GodotSteam: %s" % ("найден" if runtime_available else "не найден"), 18, available_color if runtime_available else waiting_color)
	_add_menu_label("Steam API: %s" % ("доступен" if singleton_available else "пока не инициализирован"), 16, available_color if singleton_available else muted_color)
	_add_menu_label("Метод инициализации: %s" % ("готов" if can_initialize else "недоступен"), 16, available_color if can_initialize else muted_color)
	_add_menu_label("Локальный App ID: %s" % ("найден" if app_id_configured else "ещё не задан"), 16, muted_color)
	if initialized:
		var persona_name := str(diagnostics.get("persona_name", ""))
		var active_app_id := int(diagnostics.get("active_app_id", 0))
		_add_menu_label("Steam-клиент: подключён", 16, available_color)
		_add_menu_label("Профиль Steam: %s · тестовый App ID: %d" % [persona_name if not persona_name.is_empty() else "без имени", active_app_id], 16, muted_color)
	elif initialization_attempted:
		var initialization_status := int(diagnostics.get("initialization_status", -1))
		var initialization_verbal := str(diagnostics.get("initialization_verbal", ""))
		_add_menu_label("Steam-клиент: не подтвердил подключение · код %d" % initialization_status, 16, waiting_color)
		if not initialization_verbal.is_empty():
			_add_menu_label(initialization_verbal, 15, muted_color)
	_add_menu_spacer(8.0)
	_add_menu_label(str(diagnostics.get("message", "Статус Steam не получен.")), 15, muted_color)
	_add_menu_spacer(16.0)
	_add_menu_label("Тест использует технический App ID 480 только на этом компьютере. Он не войдёт в экспорт, не создаёт лобби и не подключает других игроков.", 14, muted_color)
	_add_menu_spacer(16.0)
	if can_initialize and not initialized:
		_add_menu_button("Проверить Steam-клиент", _on_initialize_steam_diagnostics_pressed, true)
	_add_menu_button("Обновить статус", _show_steam_diagnostics_menu)
	_add_menu_button("Назад", _build_main_menu_content)


func _on_initialize_steam_diagnostics_pressed() -> void:
	steam_bridge.initialize_for_diagnostics()
	_show_steam_diagnostics_menu()


func _show_steam_lobby_menu() -> void:
	is_pause_menu_open = false
	online_hub_is_open = false
	menu_overlay.visible = true
	_clear_children(menu_content)
	var initial_lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var initial_visibility := str(initial_lobby_state.get("visibility_label", "только для друзей"))
	var initial_match_mode := str(initial_lobby_state.get("match_mode", SteamBridge.MATCH_MODE_CLASSIC))
	var initial_mode_label := tr("Командная 2×2") if initial_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2 else tr("Классическая")
	_add_menu_title("Steam-комната", tr("%s · четыре места · %s · свободные места можно заполнить ботами") % [initial_mode_label, tr(initial_visibility)])
	_add_menu_spacer(12.0)

	steam_lobby_status_label = Label.new()
	steam_lobby_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	steam_lobby_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	steam_lobby_status_label.add_theme_font_size_override("font_size", 18)
	steam_lobby_status_label.add_theme_color_override("font_color", Color(0.72, 0.9, 0.62, 1.0))
	menu_content.add_child(steam_lobby_status_label)

	steam_lobby_details_label = Label.new()
	steam_lobby_details_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	steam_lobby_details_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	steam_lobby_details_label.add_theme_font_size_override("font_size", 15)
	steam_lobby_details_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	menu_content.add_child(steam_lobby_details_label)

	steam_lobby_members_label = Label.new()
	steam_lobby_members_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	steam_lobby_members_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	steam_lobby_members_label.add_theme_font_size_override("font_size", 15)
	steam_lobby_members_label.add_theme_color_override("font_color", Color(0.86, 0.9, 0.82, 1.0))
	menu_content.add_child(steam_lobby_members_label)

	if initial_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2:
		var initial_team_names: Array = initial_lobby_state.get("team_names", ["Команда 1", "Команда 2"])
		_add_menu_label("Выбери команду", 16)
		steam_lobby_team_selector = OptionButton.new()
		steam_lobby_team_selector.name = "SteamLobbyTeamSelector"
		steam_lobby_team_selector.add_item(_localize_steam_team_name(str(initial_team_names[0])), 0)
		steam_lobby_team_selector.add_item(_localize_steam_team_name(str(initial_team_names[1])), 1)
		var initial_team_id := int(initial_lobby_state.get("local_team_id", -1))
		if initial_team_id >= 0:
			steam_lobby_team_selector.select(initial_team_id)
		steam_lobby_team_selector.custom_minimum_size = Vector2(0.0, 42.0)
		steam_lobby_team_selector.add_theme_font_size_override("font_size", 16)
		steam_lobby_team_selector.item_selected.connect(_on_steam_lobby_team_selected)
		menu_content.add_child(steam_lobby_team_selector)

		var team_name_row := HBoxContainer.new()
		team_name_row.add_theme_constant_override("separation", 8)
		menu_content.add_child(team_name_row)
		steam_lobby_team_name_edit = LineEdit.new()
		steam_lobby_team_name_edit.placeholder_text = tr("Название вашей команды")
		steam_lobby_team_name_edit.max_length = SteamBridge.TEAM_NAME_MAX_LENGTH
		steam_lobby_team_name_edit.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		steam_lobby_team_name_edit.custom_minimum_size = Vector2(0.0, 42.0)
		team_name_row.add_child(steam_lobby_team_name_edit)
		steam_lobby_team_name_button = _create_menu_button("Сохранить название", _on_save_steam_lobby_team_name_pressed, true)
		steam_lobby_team_name_button.custom_minimum_size = Vector2(190.0, 42.0)
		team_name_row.add_child(steam_lobby_team_name_button)
		_add_menu_label("До 14 символов. Слово «команда» добавлять не нужно.", 13, Color(0.72, 0.85, 0.76, 1.0))
		_add_menu_label("Хост называет команду мест 1+3. Первый игрок команды мест 2+4 становится её капитаном и задаёт второе название.", 13, Color(0.72, 0.85, 0.76, 1.0))

	steam_lobby_kick_controls = VBoxContainer.new()
	steam_lobby_kick_controls.add_theme_constant_override("separation", 6)
	menu_content.add_child(steam_lobby_kick_controls)

	steam_p2p_status_label = Label.new()
	steam_p2p_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	steam_p2p_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	steam_p2p_status_label.add_theme_font_size_override("font_size", 14)
	steam_p2p_status_label.add_theme_color_override("font_color", Color(0.76, 0.87, 0.82, 1.0))
	menu_content.add_child(steam_p2p_status_label)

	steam_reconnect_controls = VBoxContainer.new()
	steam_reconnect_controls.add_theme_constant_override("separation", 8)
	menu_content.add_child(steam_reconnect_controls)

	var bot_difficulty_label := Label.new()
	bot_difficulty_label.text = tr("Сложность ботов за сетевым столом")
	bot_difficulty_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bot_difficulty_label.add_theme_font_size_override("font_size", 16)
	bot_difficulty_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(bot_difficulty_label)

	steam_lobby_bot_difficulty_selector = OptionButton.new()
	for difficulty in BOT_DIFFICULTY_COUNT:
		steam_lobby_bot_difficulty_selector.add_item(_get_bot_difficulty_label(difficulty))
	steam_lobby_bot_difficulty_selector.selected = bot_difficulty
	steam_lobby_bot_difficulty_selector.custom_minimum_size = Vector2(0.0, 42.0)
	steam_lobby_bot_difficulty_selector.add_theme_font_size_override("font_size", 16)
	steam_lobby_bot_difficulty_selector.item_selected.connect(_on_steam_lobby_bot_difficulty_selected)
	menu_content.add_child(steam_lobby_bot_difficulty_selector)

	var history_mode_label := Label.new()
	history_mode_label.text = tr("История раздачи")
	history_mode_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	history_mode_label.add_theme_font_size_override("font_size", 16)
	history_mode_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(history_mode_label)

	steam_lobby_history_mode_selector = OptionButton.new()
	steam_lobby_history_mode_selector.name = "SteamLobbyHistoryModeSelector"
	steam_lobby_history_mode_selector.add_item(_get_history_mode_label(NetworkHost.HistoryMode.FULL))
	steam_lobby_history_mode_selector.add_item(_get_history_mode_label(NetworkHost.HistoryMode.LAST_TRICK_ONLY))
	steam_lobby_history_mode_selector.selected = match_history_mode
	steam_lobby_history_mode_selector.custom_minimum_size = Vector2(0.0, 42.0)
	steam_lobby_history_mode_selector.add_theme_font_size_override("font_size", 16)
	steam_lobby_history_mode_selector.item_selected.connect(_on_steam_lobby_history_mode_selected)
	menu_content.add_child(steam_lobby_history_mode_selector)
	_add_menu_label("Полная — видны все сыгранные карты. «Только последняя взятка» скрывает старые ходы и оставляет последнюю завершённую взятку плюс текущие карты на столе.", 14, Color(0.72, 0.85, 0.76, 1.0))

	_add_menu_spacer(14.0)
	steam_lobby_create_button = _add_menu_button("Создать закрытую комнату", _on_create_steam_lobby_pressed, true)
	steam_lobby_invite_button = _add_menu_button("Пригласить друга через Steam", _on_open_steam_lobby_invite_pressed)
	steam_lobby_ready_button = _add_menu_button("Отметиться готовым", _on_toggle_steam_lobby_ready_pressed)
	steam_p2p_prepare_button = _add_menu_button("Подключиться к игровому столу", _on_prepare_steam_p2p_pressed)
	steam_p2p_prepare_with_bots_button = _add_menu_button("Заполнить свободные места ботами", _on_toggle_steam_lobby_bots_pressed)
	steam_p2p_start_round_button = _add_menu_button("Разыграть первый ход", _on_start_steam_p2p_round_pressed, true)
	steam_p2p_open_table_button = _add_menu_button("Открыть Steam P2P-стол", _on_open_steam_p2p_table_pressed)
	steam_lobby_leave_button = _add_menu_button("Выйти из комнаты", _on_leave_steam_lobby_pressed)
	_add_menu_spacer(10.0)
	_add_menu_label("Приглашение открывает стандартный Steam Overlay. Хост может заполнить свободные места ботами или дождаться четырёх людей. Все живые участники отмечают готовность и подключаются к игровому столу, после чего хост начинает полноценную партию. Хост проверяет команды и отправляет каждому только его закрытую руку.", 14, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(14.0)
	_add_menu_button("Назад к сетевой игре", _show_online_hub.bind(OnlineHubTab.OPEN_TABLES, true))
	_refresh_steam_lobby_status()


func _on_steam_lobby_joined_successfully() -> void:
	# Внешнее приглашение Steam может прийти, пока открыт локальный стол.
	# В этом случае переводим интерфейс прямо в Steam-комнату, не меняя
	# саму локальную партию и не оставляя пользователя в меню паузы.
	steam_p2p_table_presentation = false
	steam_p2p_main_table_presentation = false
	_reset_loopback_network_joker_selection()
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	_remember_current_online_lobby()
	_show_steam_lobby_menu()
	if pending_online_reconnect:
		steam_bridge.set_local_lobby_ready(true)
		var reconnect_timer := get_tree().create_timer(0.7)
		reconnect_timer.timeout.connect(_attempt_pending_online_reconnect)


func _on_create_steam_lobby_pressed() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	if not bool(lobby_state.get("initialized", false)):
		steam_bridge.initialize_for_diagnostics()
	steam_bridge.create_friends_lobby()
	_refresh_steam_lobby_status()


func _on_leave_steam_lobby_pressed() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var local_was_host: bool = int(lobby_state.get("lobby_owner", 0)) == steam_bridge.get_local_steam_id()
	var keep_reconnect_reference: bool = active_online_match_started and not local_was_host
	if steam_p2p_match != null and steam_p2p_match.is_running():
		steam_p2p_match.stop()
	steam_p2p_table_presentation = false
	steam_p2p_main_table_presentation = false
	steam_bridge.leave_lobby()
	if not keep_reconnect_reference:
		_clear_active_online_game_reference()
	_refresh_steam_lobby_status()


func _on_open_steam_lobby_invite_pressed() -> void:
	steam_bridge.open_lobby_invite_overlay()
	_refresh_steam_lobby_status()


func _on_toggle_steam_lobby_ready_pressed() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	steam_bridge.set_local_lobby_ready(not bool(lobby_state.get("local_ready", false)))
	_refresh_steam_lobby_status()


func _on_steam_lobby_team_selected(selected_index: int) -> void:
	steam_bridge.set_local_lobby_team(selected_index)
	_refresh_steam_lobby_status()


func _on_save_steam_lobby_team_name_pressed() -> void:
	if not is_instance_valid(steam_lobby_team_name_edit):
		return
	steam_bridge.set_local_lobby_team_name(steam_lobby_team_name_edit.text)
	_refresh_steam_lobby_status()


func _on_kick_steam_lobby_member_pressed(member_steam_id: int) -> void:
	steam_bridge.kick_lobby_member(member_steam_id)
	_refresh_steam_lobby_status()


func _on_prepare_steam_p2p_pressed() -> void:
	_reset_loopback_network_joker_selection()
	_stop_all_soundpad_playback()
	muted_network_player_indices.clear()
	avatar_mute_hovered_slots.clear()
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var started: bool = steam_p2p_match.start_from_current_lobby(
		steam_bridge,
		bool(lobby_state.get("fill_empty_seats_with_bots", false)),
		int(lobby_state.get("bot_difficulty", bot_difficulty)),
		configured_player_names[HUMAN_PLAYER_INDEX],
		auto_turn_enabled,
		configured_avatar_indices[HUMAN_PLAYER_INDEX],
		_get_local_network_avatar_data(),
		int(lobby_state.get("history_mode", match_history_mode))
	)
	if started:
		active_online_match_started = true
		_remember_current_online_lobby()
		if steam_p2p_match.is_host():
			steam_bridge.set_lobby_match_state(SteamBridge.LOBBY_STATE_PLAYING)
	_refresh_steam_lobby_status()


func _on_toggle_steam_lobby_bots_pressed() -> void:
	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	steam_bridge.set_fill_empty_seats_with_bots(not bool(lobby_state.get("fill_empty_seats_with_bots", false)))
	_refresh_steam_lobby_status()


func _on_steam_lobby_bot_difficulty_selected(selected_index: int) -> void:
	bot_difficulty = clampi(selected_index, 0, BOT_DIFFICULTY_COUNT - 1)
	steam_bridge.set_lobby_bot_difficulty(bot_difficulty)
	if steam_p2p_match != null and steam_p2p_match.is_host():
		steam_p2p_match.set_bot_difficulty(bot_difficulty)
	_save_persistent_settings()
	_refresh_steam_lobby_status()


func _on_steam_lobby_history_mode_selected(selected_index: int) -> void:
	match_history_mode = clampi(
		selected_index,
		NetworkHost.HistoryMode.FULL,
		NetworkHost.HistoryMode.LAST_TRICK_ONLY
	)
	steam_bridge.set_lobby_history_mode(match_history_mode)
	_save_persistent_settings()
	_refresh_steam_lobby_status()


func _on_start_steam_p2p_round_pressed() -> void:
	if steam_p2p_match == null or not steam_p2p_match.is_host():
		return
	_reset_loopback_network_joker_selection()
	if steam_p2p_match.can_begin_first_turn_roll():
		if steam_p2p_match.begin_first_turn_roll():
			_on_open_steam_p2p_table_pressed()
	elif steam_p2p_match.can_start_first_real_round():
		steam_p2p_match.start_first_real_round()
	_refresh_steam_lobby_status()


func _on_open_steam_p2p_table_pressed() -> void:
	if steam_p2p_match == null or not steam_p2p_match.is_running():
		return
	steam_p2p_table_presentation = true
	steam_p2p_main_table_presentation = true
	network_visual_round_number = -1
	# Reopening an ongoing table is not a stage transition.
	var resumed_round: Dictionary = _get_network_main_snapshot().get("round", {})
	last_announced_round_type = int(resumed_round.get("round_type", -1))
	last_announced_round_number = int(resumed_round.get("number", -1))
	_reset_loopback_network_joker_selection()
	menu_overlay.visible = false
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	_refresh_network_main_table()


func _refresh_steam_lobby_status() -> void:
	if not is_instance_valid(steam_lobby_status_label) or not is_instance_valid(steam_lobby_details_label) or not is_instance_valid(steam_lobby_members_label):
		return

	var lobby_state: Dictionary = steam_bridge.get_lobby_state()
	var initialized := bool(lobby_state.get("initialized", false))
	var lobby_id := int(lobby_state.get("lobby_id", 0))
	if lobby_id <= 0 and steam_p2p_match != null and steam_p2p_match.is_running():
		steam_p2p_match.stop()
		steam_p2p_table_presentation = false
		steam_p2p_main_table_presentation = false
	var member_count := int(lobby_state.get("member_count", 0))
	var member_limit := int(lobby_state.get("member_limit", 4))
	var lobby_status := str(lobby_state.get("status", tr("Статус Steam-комнаты не получен.")))
	var local_ready := bool(lobby_state.get("local_ready", false))
	var fill_empty_seats_with_bots := bool(lobby_state.get("fill_empty_seats_with_bots", false))
	var lobby_bot_difficulty := clampi(int(lobby_state.get("bot_difficulty", bot_difficulty)), 0, BOT_DIFFICULTY_COUNT - 1)
	var lobby_history_mode := clampi(
		int(lobby_state.get("history_mode", match_history_mode)),
		NetworkHost.HistoryMode.FULL,
		NetworkHost.HistoryMode.LAST_TRICK_ONLY
	)
	var bot_count := int(lobby_state.get("bot_count", 0))
	var local_is_host: bool = int(lobby_state.get("lobby_owner", 0)) == steam_bridge.get_local_steam_id()
	var members: Array = lobby_state.get("members", [])
	var visibility_label := str(lobby_state.get("visibility_label", tr("только для друзей")))
	var lobby_match_state := str(lobby_state.get("match_state", SteamBridge.LOBBY_STATE_WAITING))
	var lobby_match_mode := str(lobby_state.get("match_mode", SteamBridge.MATCH_MODE_CLASSIC))
	var is_team_match := lobby_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2
	var team_names: Array = lobby_state.get("team_names", [tr("Команда 1"), tr("Команда 2")])
	var display_team_names := [_localize_steam_team_name(str(team_names[0])), _localize_steam_team_name(str(team_names[1]))]
	var team_counts: Array = lobby_state.get("team_counts", [0, 0])
	var local_team_id := int(lobby_state.get("local_team_id", -1))
	if is_team_match and not is_instance_valid(steam_lobby_team_selector):
		call_deferred("_show_steam_lobby_menu")
		return
	bot_difficulty = lobby_bot_difficulty
	match_history_mode = lobby_history_mode
	var network_bot_difficulty_name: String = [tr("лёгкий"), tr("обычный"), tr("сложный")][lobby_bot_difficulty]

	steam_lobby_status_label.text = _localize_steam_lobby_status(lobby_status)
	if lobby_id > 0:
		steam_lobby_details_label.text = tr("Комната: %d\nРежим: %s\nУчастники: %d из %d\nИстория: %s\nДоступ: %s · состояние: %s · протокол %d") % [
			lobby_id,
			tr("2×2 · %s против %s") % [display_team_names[0], display_team_names[1]] if is_team_match else tr("классическая игра"),
			member_count,
			member_limit,
			_get_history_mode_label(lobby_history_mode),
			tr(visibility_label),
			tr("партия идёт") if lobby_match_state == SteamBridge.LOBBY_STATE_PLAYING else tr("ожидание"),
			LoopbackNetwork.PROTOCOL_VERSION
		]
	else:
		steam_lobby_details_label.text = tr("Steam: %s\nПосле создания появятся ID комнаты и число участников.") % (tr("подключён") if initialized else tr("ещё не подключён"))

	var member_lines: PackedStringArray = []
	for member_variant in members:
		var member: Dictionary = member_variant
		var member_name := str(member.get("name", tr("Игрок")))
		var member_role := tr(" · хост") if bool(member.get("is_owner", false)) else ""
		var member_ready := tr("✓ готов") if bool(member.get("ready", false)) else tr("… ждём")
		var member_team_id := int(member.get("team_id", -1))
		var member_team := " · %s" % display_team_names[member_team_id] if is_team_match and member_team_id >= 0 and member_team_id < 2 else tr(" · команда не выбрана") if is_team_match else ""
		member_lines.append("%s%s%s — %s" % [member_name, member_role, member_team, member_ready])
	if is_team_match:
		var bot_number := 1
		for team_id in 2:
			var missing_team_seats := maxi(0, 2 - int(team_counts[team_id])) if fill_empty_seats_with_bots else 0
			for _missing_seat in missing_team_seats:
				member_lines.append(tr("Бот %d · %s — ✓ готов · %s") % [bot_number, display_team_names[team_id], network_bot_difficulty_name])
				bot_number += 1
	else:
		for bot_index in bot_count:
			member_lines.append(tr("Бот %d — ✓ готов · %s") % [bot_index + 1, network_bot_difficulty_name])
	for empty_index in maxi(0, member_limit - member_count - bot_count):
		member_lines.append(tr("Свободное место %d") % (member_count + bot_count + empty_index + 1))
	steam_lobby_members_label.text = tr("Участники комнаты\n%s") % "\n".join(member_lines) if not member_lines.is_empty() else ""

	if is_instance_valid(steam_lobby_create_button):
		steam_lobby_create_button.disabled = not initialized or lobby_id > 0
	if is_instance_valid(steam_lobby_invite_button):
		steam_lobby_invite_button.disabled = lobby_id <= 0
	if is_instance_valid(steam_lobby_ready_button):
		steam_lobby_ready_button.disabled = lobby_id <= 0 or (is_team_match and local_team_id < 0)
		steam_lobby_ready_button.text = tr("Готов ✓ (отменить)") if local_ready else tr("Отметиться готовым")
	if is_instance_valid(steam_lobby_team_selector) and is_team_match:
		steam_lobby_team_selector.set_item_text(0, tr("%s · мест %d/2") % [display_team_names[0], int(team_counts[0])])
		steam_lobby_team_selector.set_item_text(1, tr("%s · мест %d/2") % [display_team_names[1], int(team_counts[1])])
		if local_team_id >= 0:
			steam_lobby_team_selector.select(local_team_id)
		steam_lobby_team_selector.disabled = local_is_host or lobby_match_state != SteamBridge.LOBBY_STATE_WAITING or (steam_p2p_match != null and steam_p2p_match.is_running())
	if is_instance_valid(steam_lobby_team_name_edit) and is_team_match:
		var can_name_team := bool(lobby_state.get("local_is_team_captain", false)) and local_team_id >= 0
		if can_name_team and not steam_lobby_team_name_edit.has_focus():
			steam_lobby_team_name_edit.text = str(display_team_names[local_team_id])
		steam_lobby_team_name_edit.editable = can_name_team and lobby_match_state == SteamBridge.LOBBY_STATE_WAITING
	if is_instance_valid(steam_lobby_team_name_button):
		steam_lobby_team_name_button.disabled = not bool(lobby_state.get("local_is_team_captain", false)) or lobby_match_state != SteamBridge.LOBBY_STATE_WAITING
	if is_instance_valid(steam_lobby_bot_difficulty_selector):
		steam_lobby_bot_difficulty_selector.selected = lobby_bot_difficulty
		steam_lobby_bot_difficulty_selector.disabled = lobby_id <= 0 or not local_is_host
	if is_instance_valid(steam_lobby_history_mode_selector):
		steam_lobby_history_mode_selector.selected = lobby_history_mode
		steam_lobby_history_mode_selector.disabled = lobby_id <= 0 or not local_is_host or (steam_p2p_match != null and steam_p2p_match.is_running())
	var all_members_ready := member_count > 0
	for member_variant in members:
		if not (member_variant is Dictionary) or not bool(member_variant.get("ready", false)) or (is_team_match and int(member_variant.get("team_id", -1)) < 0):
			all_members_ready = false
			break
	var seats_are_filled := member_count == member_limit or fill_empty_seats_with_bots
	var team_layout_valid := not is_team_match or (int(team_counts[0]) <= 2 and int(team_counts[1]) <= 2 and (fill_empty_seats_with_bots or (int(team_counts[0]) == 2 and int(team_counts[1]) == 2)))
	var can_prepare_p2p: bool = lobby_id > 0 and local_ready and all_members_ready and seats_are_filled and team_layout_valid and steam_bridge.is_multiplayer_peer_transport_available()
	if is_instance_valid(steam_p2p_prepare_button):
		steam_p2p_prepare_button.disabled = not can_prepare_p2p or (steam_p2p_match != null and steam_p2p_match.is_running())
	if is_instance_valid(steam_p2p_prepare_with_bots_button):
		steam_p2p_prepare_with_bots_button.disabled = lobby_id <= 0 or not local_is_host or (member_count >= member_limit and not fill_empty_seats_with_bots) or (steam_p2p_match != null and steam_p2p_match.is_running())
		steam_p2p_prepare_with_bots_button.text = tr("Убрать ботов") if fill_empty_seats_with_bots else tr("Заполнить свободные места ботами")
	if is_instance_valid(steam_p2p_start_round_button):
		_refresh_steam_first_turn_roll_button()
	if is_instance_valid(steam_p2p_open_table_button):
		steam_p2p_open_table_button.disabled = steam_p2p_match == null or not steam_p2p_match.is_running()
	if is_instance_valid(steam_lobby_leave_button):
		steam_lobby_leave_button.disabled = lobby_id <= 0
	if is_instance_valid(steam_lobby_kick_controls):
		_clear_children(steam_lobby_kick_controls)
		if local_is_host and lobby_match_state == SteamBridge.LOBBY_STATE_WAITING:
			for member_variant in members:
				var member: Dictionary = member_variant
				var member_steam_id := int(member.get("steam_id", 0))
				if member_steam_id <= 0 or member_steam_id == steam_bridge.get_local_steam_id():
					continue
				steam_lobby_kick_controls.add_child(_create_menu_button(
					tr("Исключить %s из комнаты") % str(member.get("name", tr("Игрок"))),
					_on_kick_steam_lobby_member_pressed.bind(member_steam_id)
				))
	_refresh_steam_p2p_status()


func _localize_steam_team_name(team_name: String) -> String:
	return tr(team_name) if team_name in ["Команда 1", "Команда 2"] else team_name


func _localize_steam_lobby_status(message: String) -> String:
	# Translate only presentation text. Keep diagnostic/network messages and names intact.
	var translated := tr(message)
	if translated != message:
		return translated
	var templates := [
		["Создаём Steam-комнату «%s» на четыре места…", [0]],
		["Входим в Steam-комнату по %s…", [0]],
		["Steam не создал комнату. Код результата: %d.", []],
		["Steam-комната «%s» создана. Ожидаем игроков.", [0]],
		["Не удалось войти в Steam-комнату. Код ответа: %d.", []],
		["%s пригласил тебя в Steam-комнату. Прими приглашение в Steam.", []],
		["Не удалось установить Steam P2P-связь с %s. Код: %d.", []],
	]
	for entry in templates:
		var key: String = entry[0]
		var pattern := "^"
		var kinds: Array[String] = []
		var offset := 0
		while offset < key.length():
			var token := key.substr(offset, 2)
			if token in ["%s", "%d"]:
				pattern += "(.+?)" if token == "%s" else "(-?[0-9]+)"
				kinds.append(token)
				offset += 2
			else:
				var character := key.substr(offset, 1)
				if "\\.^$|()[]{}*+?".contains(character):
					pattern += "\\"
				pattern += character
				offset += 1
		var expression := RegEx.create_from_string(pattern + "$")
		var result := expression.search(message)
		if result == null:
			continue
		var arguments: Array = []
		for index in kinds.size():
			var value := result.get_string(index + 1)
			arguments.append(int(value) if kinds[index] == "%d" else tr(value) if index in entry[1] else value)
		return tr(key) % arguments
	return message


func _get_steam_table_connection_text() -> String:
	# The room shows player-facing state, not the transport's internal debug log.
	if steam_p2p_match == null or not steam_p2p_match.is_running():
		return tr("Сетевой стол ещё не подключён. Все участники отмечают готовность и нажимают «Подключиться к игровому столу».")
	if steam_p2p_match.is_client() and not steam_p2p_match._is_steam_host_ready():
		return tr("Подключаемся к игровому столу…")
	if steam_p2p_match.is_match_paused_for_reconnect():
		return tr("Игра приостановлена: ждём переподключения игроков.")
	if steam_p2p_match.lobby_round_started:
		var snapshot: Dictionary = steam_p2p_match.get_test_table_snapshot()
		var round_data: Dictionary = snapshot.get("round", {})
		var state := int(round_data.get("state", Round.State.SETUP))
		var phase := tr("TABLE_PHASE_SETUP")
		match state:
			Round.State.BIDDING:
				phase = tr("TABLE_PHASE_BIDDING")
			Round.State.PLAYING:
				phase = tr("TABLE_PHASE_PLAYING")
			Round.State.FINISHED:
				phase = tr("TABLE_PHASE_FINISHED")
		return tr("Сетевой стол подключён. Раздача %d · %s.") % [int(round_data.get("number", snapshot.get("round_number", 0))), phase]
	if steam_p2p_match.is_first_turn_roll_complete():
		return tr("Первый ход определён. Ждём начала первой раздачи.")
	if steam_p2p_match.is_first_turn_roll_active():
		return tr("Розыгрыш первого хода идёт")
	return tr("Стол подключён. Ожидаем остальных игроков.")


func _refresh_steam_p2p_status() -> void:
	if steam_p2p_main_table_presentation and (steam_p2p_match == null or not steam_p2p_match.is_running()):
		steam_p2p_main_table_presentation = false
		steam_p2p_table_presentation = false
	if not is_instance_valid(steam_p2p_status_label):
		if steam_p2p_main_table_presentation:
			_refresh_network_main_table()
		elif steam_p2p_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible:
			_refresh_network_table_view()
		return
	steam_p2p_status_label.text = _get_steam_table_connection_text()
	_refresh_steam_reconnect_controls()
	if is_instance_valid(steam_p2p_prepare_button) and steam_p2p_match != null and steam_p2p_match.is_running():
		steam_p2p_prepare_button.disabled = true
	if is_instance_valid(steam_p2p_prepare_with_bots_button) and steam_p2p_match != null and steam_p2p_match.is_running():
		steam_p2p_prepare_with_bots_button.disabled = true
	if is_instance_valid(steam_p2p_start_round_button):
		_refresh_steam_first_turn_roll_button()
	if is_instance_valid(steam_p2p_open_table_button):
		steam_p2p_open_table_button.disabled = steam_p2p_match == null or not steam_p2p_match.is_running()
	if steam_p2p_main_table_presentation:
		_refresh_network_main_table()
	elif steam_p2p_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible:
		_refresh_network_table_view()


func _refresh_steam_first_turn_roll_button() -> void:
	if not is_instance_valid(steam_p2p_start_round_button):
		return
	var host_can_act: bool = steam_p2p_match != null and steam_p2p_match.is_host()
	if steam_p2p_match == null or not steam_p2p_match.is_running():
		steam_p2p_start_round_button.text = tr("Разыграть первый ход")
		steam_p2p_start_round_button.disabled = true
	elif steam_p2p_match.lobby_round_started:
		steam_p2p_start_round_button.text = tr("Партия начата")
		steam_p2p_start_round_button.disabled = true
	elif steam_p2p_match.can_start_first_real_round():
		steam_p2p_start_round_button.text = tr("Начать первую раздачу")
		steam_p2p_start_round_button.disabled = not host_can_act
	elif steam_p2p_match.is_first_turn_roll_active():
		steam_p2p_start_round_button.text = tr("Розыгрыш первого хода идёт")
		steam_p2p_start_round_button.disabled = true
	else:
		steam_p2p_start_round_button.text = tr("Разыграть первый ход")
		steam_p2p_start_round_button.disabled = not host_can_act or not steam_p2p_match.can_begin_first_turn_roll()


func _refresh_steam_reconnect_controls() -> void:
	if not is_instance_valid(steam_reconnect_controls):
		return
	_clear_children(steam_reconnect_controls)
	if steam_p2p_match == null or not steam_p2p_match.is_host():
		return
	for player_index_variant in steam_p2p_match.get_reconnecting_player_indices():
		var player_index := int(player_index_variant)
		var label := Label.new()
		label.text = tr("Место %d: игрок отключился. Можно подождать или временно передать место боту.") % (player_index + 1)
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", 15)
		label.add_theme_color_override("font_color", Color(1.0, 0.72, 0.32, 1.0))
		steam_reconnect_controls.add_child(label)
		steam_reconnect_controls.add_child(_create_menu_button(
			tr("Заполнить место %d ботом") % (player_index + 1),
			_on_replace_disconnected_player_with_bot_pressed.bind(player_index),
			true
		))


func _on_replace_disconnected_player_with_bot_pressed(player_index: int) -> void:
	if steam_p2p_match == null:
		return
	steam_p2p_match.replace_reconnecting_player_with_bot(player_index)
	_refresh_steam_p2p_status()


func _on_network_public_table_event_received() -> void:
	# Реакции, подарки и саундпад не меняют ревизию раздачи. Текст статуса у
	# клиента может остаться тем же, хотя событие хоста уже дошло, поэтому
	# обновляем стол по отдельному сигналу, не дожидаясь следующего игрового хода.
	if _is_steam_p2p_main_table_active():
		_refresh_network_main_table()
		return
	if steam_p2p_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible:
		_refresh_network_table_view()
		return
	if remote_enet_table_presentation and remote_enet_match != null and remote_enet_match.is_running():
		_refresh_remote_enet_status()
		return
	if loopback_network_test != null and loopback_network_test.is_running():
		_refresh_loopback_network_status()


func _on_network_player_snapshot_received() -> void:
	# Личный снимок может менять доступные кнопки, таймер голосования и карты
	# без нового текстового статуса. Это особенно важно для Steam P2P: клиент
	# должен увидеть хостовое обновление сразу, не отправляя встречный ход.
	if _is_steam_p2p_main_table_active():
		_refresh_network_main_table()
		return
	if steam_p2p_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible:
		_refresh_network_table_view()
		return
	if remote_enet_table_presentation and remote_enet_match != null and remote_enet_match.is_running():
		_refresh_remote_enet_status()
		return
	if loopback_network_test != null and loopback_network_test.is_running():
		_refresh_loopback_network_status()


func _is_loopback_network_client_launch() -> bool:
	return (
		OS.get_cmdline_user_args().has("--local-client")
		or OS.get_cmdline_args().has("--local-client")
		or OS.get_cmdline_user_args().has("--local-party-client")
		or OS.get_cmdline_args().has("--local-party-client")
	)


func _is_loopback_network_party_client_launch() -> bool:
	return OS.get_cmdline_user_args().has("--local-party-client") or OS.get_cmdline_args().has("--local-party-client")


func _get_loopback_client_seat_from_launch() -> int:
	var argument_lists := [OS.get_cmdline_user_args(), OS.get_cmdline_args()]
	for argument_list_variant in argument_lists:
		var argument_list: PackedStringArray = argument_list_variant
		var seat_argument_index := argument_list.find("--local-seat")
		if seat_argument_index >= 0 and seat_argument_index + 1 < argument_list.size():
			return clampi(int(argument_list[seat_argument_index + 1]), 1, 3)
	return 1


func _show_loopback_network_test_menu() -> void:
	loopback_network_is_technical_presentation = true
	_show_loopback_network_lobby()


func _show_network_party_lobby() -> void:
	loopback_network_is_technical_presentation = false
	_show_loopback_network_lobby()


func _show_loopback_network_lobby() -> void:
	is_pause_menu_open = false
	steam_p2p_table_presentation = false
	steam_p2p_main_table_presentation = false
	menu_overlay.visible = true
	_clear_children(menu_content)
	loopback_network_start_round_button = null
	loopback_network_start_joker_round_button = null
	loopback_network_start_response_joker_round_button = null
	loopback_network_private_hand_label = null
	loopback_network_action_controls = null
	if loopback_network_is_technical_presentation:
		_add_menu_title("Локальная сеть", "Проверка четырёх мест через ENet без Steam")
	else:
		_add_menu_title("Сетевая партия", "Комната на четыре места · локальный прототип без Steam")
	_add_menu_spacer(8.0)

	loopback_network_status_label = Label.new()
	loopback_network_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	loopback_network_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	loopback_network_status_label.add_theme_font_size_override("font_size", 16)
	loopback_network_status_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	menu_content.add_child(loopback_network_status_label)
	_refresh_loopback_network_status()
	if loopback_network_test.is_client() or loopback_network_test.is_host():
		loopback_network_private_hand_label = Label.new()
		loopback_network_private_hand_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		loopback_network_private_hand_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		loopback_network_private_hand_label.add_theme_font_size_override("font_size", 18)
		loopback_network_private_hand_label.add_theme_color_override("font_color", Color(1.0, 0.84, 0.38, 1.0))
		loopback_network_private_hand_label.visible = loopback_network_test.is_client()
		menu_content.add_child(loopback_network_private_hand_label)
		loopback_network_action_controls = VBoxContainer.new()
		loopback_network_action_controls.add_theme_constant_override("separation", 8)
		menu_content.add_child(loopback_network_action_controls)
		_refresh_loopback_network_status()
	_add_menu_spacer(10.0)

	if not loopback_network_test.is_running():
		_add_menu_button("Запустить хост" if loopback_network_is_technical_presentation else "Создать комнату", _on_start_loopback_network_host_pressed, true)
		_add_menu_button("Подключиться как место 2" if loopback_network_is_technical_presentation else "Подключиться к комнате", _on_start_loopback_network_client_pressed)
	else:
		if loopback_network_test.is_host():
			_add_menu_button("Открыть три окна клиентов" if loopback_network_is_technical_presentation else "Открыть три окна участников", _on_open_loopback_network_clients_pressed, true)
			if loopback_network_is_technical_presentation:
				_add_menu_label("Вручную: ProjectJokerDebug.exe -- --local-client --local-seat 1", 14, Color(0.72, 0.85, 0.76, 1.0))
			else:
				_add_menu_label("Пока это локальная проверка на одном ПК. Steam-приглашения заменят этот шаг позднее.", 14, Color(0.72, 0.85, 0.76, 1.0))
			loopback_network_start_round_button = _add_menu_button("Начать тестовую раздачу" if loopback_network_is_technical_presentation else "Начать партию", _on_start_loopback_test_round_pressed, true)
			loopback_network_start_round_button.disabled = not loopback_network_test.can_start_test_round()
			if loopback_network_is_technical_presentation:
				loopback_network_start_joker_round_button = _add_menu_button("Начать раздачу с Джокером", _on_start_loopback_test_joker_round_pressed)
				loopback_network_start_joker_round_button.disabled = not loopback_network_test.can_start_test_round()
				loopback_network_start_response_joker_round_button = _add_menu_button("Начать раздачу с Джокером в ответ", _on_start_loopback_test_response_joker_round_pressed)
				loopback_network_start_response_joker_round_button.disabled = not loopback_network_test.can_start_test_round()
		else:
			_add_menu_label("Это клиентское место тестового лобби. После старта оно получит только свою руку." if loopback_network_is_technical_presentation else "Ты подключён к комнате. После старта партии увидишь только свою руку.", 14, Color(0.72, 0.85, 0.76, 1.0))
		_add_menu_button("Открыть сетевой стол" if loopback_network_is_technical_presentation else "Открыть стол", _on_open_network_table_pressed, true)
		_add_menu_button("Остановить тест" if loopback_network_is_technical_presentation else "Закрыть комнату", _on_stop_loopback_network_pressed)

	_add_menu_spacer(10.0)
	_add_menu_button("Назад", _on_close_loopback_network_test_pressed)


func _on_start_loopback_network_host_pressed() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_host()
	_show_loopback_network_lobby()


func _on_start_loopback_network_client_pressed() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_client(1)
	_show_loopback_network_lobby()


func _start_loopback_network_client_from_launch() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_client(_get_loopback_client_seat_from_launch())
	_show_loopback_network_lobby()


func _on_open_loopback_network_clients_pressed() -> void:
	if OS.has_feature("editor"):
		loopback_network_test.status_text = "В редакторе открой три клиентских окна вручную через экспортированный .exe."
		_refresh_loopback_network_status()
		return

	var opened_window_count := 0
	var launch_mode := "--local-client" if loopback_network_is_technical_presentation else "--local-party-client"
	for player_index in range(1, 4):
		var process_id := OS.create_process(
			OS.get_executable_path(),
			PackedStringArray(["--", launch_mode, "--local-seat", str(player_index)])
		)
		if process_id > 0:
			opened_window_count += 1
	loopback_network_test.status_text = "Открывается клиентских окон: %d из 3." % opened_window_count
	_refresh_loopback_network_status()


func _on_stop_loopback_network_pressed() -> void:
	_reset_loopback_network_joker_selection()
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	loopback_network_test.stop()
	_show_loopback_network_lobby()


func _on_start_loopback_test_round_pressed() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_test_round()
	_refresh_loopback_network_status()
	if not loopback_network_is_technical_presentation:
		_on_open_network_table_pressed()


func _on_start_loopback_test_joker_round_pressed() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_test_round(true)
	_refresh_loopback_network_status()


func _on_start_loopback_test_response_joker_round_pressed() -> void:
	_reset_loopback_network_joker_selection()
	loopback_network_test.start_test_round_with_response_joker()
	_refresh_loopback_network_status()


func _on_submit_loopback_test_bid_pressed(bid: int) -> void:
	mobile_bid_selection_open = false
	if is_instance_valid(mobile_bid_popup):
		mobile_bid_popup.visible = false
	var network_match = _get_active_network_match()
	if network_match == null:
		return
	if network_match.is_host() and network_match.has_method(&"submit_host_test_bid"):
		network_match.call(&"submit_host_test_bid", bid)
	elif network_match.has_method(&"submit_test_bid"):
		network_match.call(&"submit_test_bid", bid)
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _on_submit_loopback_test_card_pressed(card_key: String) -> void:
	var network_match = _get_active_network_match()
	if network_match == null:
		return
	if network_match.is_host() and network_match.has_method(&"submit_host_test_card"):
		network_match.call(&"submit_host_test_card", card_key)
	elif network_match.has_method(&"submit_test_card"):
		network_match.call(&"submit_test_card", card_key)
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _submit_network_social_action(payload: Dictionary) -> bool:
	var network_match = _get_active_network_match()
	if network_match == null or not network_match.has_method(&"submit_social_action"):
		return false
	var was_submitted := bool(network_match.call(&"submit_social_action", payload))
	if not was_submitted:
		_refresh_social_action_buttons()
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()
	return was_submitted


func _on_open_loopback_test_joker_selection_pressed() -> void:
	if not _can_submit_loopback_test_joker():
		return
	loopback_network_joker_selection_open = true
	loopback_network_pending_joker_suit = -1
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _on_choose_loopback_test_joker_suit_pressed(suit: int) -> void:
	if not _is_loopback_test_joker_leading():
		_reset_loopback_network_joker_selection()
		_refresh_loopback_network_status()
		return
	loopback_network_pending_joker_suit = suit
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _on_submit_loopback_test_joker_pressed(mode: Trick.JokerMode, declared_suit: int = -1, forced_card_rank: Trick.ForcedCardRank = Trick.ForcedCardRank.NONE) -> void:
	var was_submitted := false
	var network_match = _get_active_network_match()
	if network_match == null:
		return
	if network_match.is_host() and network_match.has_method(&"submit_host_test_joker_choice"):
		was_submitted = bool(network_match.call(&"submit_host_test_joker_choice", mode, declared_suit, forced_card_rank))
	elif network_match.has_method(&"submit_test_joker_choice"):
		was_submitted = bool(network_match.call(&"submit_test_joker_choice", mode, declared_suit, forced_card_rank))
	if was_submitted:
		_reset_loopback_network_joker_selection()
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _on_cancel_loopback_test_joker_selection_pressed() -> void:
	_reset_loopback_network_joker_selection()
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _get_active_network_match():
	if remote_enet_table_presentation and remote_enet_match != null and remote_enet_match.is_running() and remote_enet_match.is_in_room():
		return remote_enet_match
	if steam_p2p_table_presentation and steam_p2p_match != null and steam_p2p_match.is_running():
		return steam_p2p_match
	return loopback_network_test


func _is_steam_p2p_table_active() -> bool:
	return steam_p2p_table_presentation and steam_p2p_match != null and steam_p2p_match.is_running()


func _is_remote_enet_main_table_active() -> bool:
	return (
		remote_enet_main_table_presentation
		and remote_enet_table_presentation
		and remote_enet_match != null
		and remote_enet_match.is_running()
		and remote_enet_match.is_in_room()
	)


func _is_steam_p2p_main_table_active() -> bool:
	# Kept as the shared main-table predicate for compatibility with the many
	# table controls that originally supported Steam first.
	return (
		steam_p2p_main_table_presentation and _is_steam_p2p_table_active()
	) or _is_remote_enet_main_table_active()


func _get_network_main_snapshot() -> Dictionary:
	var network_match = _get_active_network_match()
	if network_match == null:
		return {}
	return network_match.get_test_table_snapshot()


func _sync_network_auto_turn_setting(snapshot: Dictionary) -> void:
	if not snapshot.has("recipient_auto_turn_enabled"):
		return
	var host_enabled := bool(snapshot.get("recipient_auto_turn_enabled", false))
	if host_enabled == auto_turn_enabled:
		return
	auto_turn_enabled = host_enabled
	_save_persistent_settings()
	_reset_turn_reminder()


func _refresh_network_main_table() -> void:
	if not _is_steam_p2p_main_table_active():
		return
	if is_pause_menu_open and is_instance_valid(menu_overlay) and menu_overlay.visible:
		return

	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	if is_instance_valid(menu_overlay):
		menu_overlay.visible = false
	_position_action_label_for_table_mode(true)

	first_turn_roll_panel.visible = false
	var network_match = _get_active_network_match()
	if network_match != null and network_match.is_first_turn_roll_active():
		_refresh_network_main_waiting_state()
		_refresh_first_turn_roll_panel(network_match.get_first_turn_roll_state(), network_match.lobby_seats)
		return

	var snapshot: Dictionary = _get_network_main_snapshot()
	if snapshot.is_empty():
		_refresh_network_main_waiting_state()
		return
	match_history_mode = clampi(
		int(snapshot.get("history_mode", match_history_mode)),
		NetworkHost.HistoryMode.FULL,
		NetworkHost.HistoryMode.LAST_TRICK_ONLY
	)
	_sync_network_auto_turn_setting(snapshot)
	var table_state_reset_id := int(snapshot.get("table_state_reset_id", 0))
	if table_state_reset_id != network_table_state_reset_id:
		network_table_state_reset_id = table_state_reset_id
		_reset_network_table_after_undo_restore()

	var round_data: Dictionary = snapshot.get("round", {})
	var active_trick: Dictionary = snapshot.get("active_trick", {})
	var viewer_index: int = int(snapshot.get("recipient_player_index", 0))
	var active_player_index: int = _get_network_table_active_player_index(round_data, active_trick)
	_sync_network_premove_scope(snapshot, round_data, active_trick, viewer_index, active_player_index)
	var round_finished := int(round_data.get("state", Round.State.SETUP)) == Round.State.FINISHED
	var round_number := int(round_data.get("number", 0))
	if round_number != network_visual_round_number:
		if round_number > 0:
			_play_sound(SoundEffect.DEAL)
			_show_stage_announcement_if_needed(
				int(round_data.get("round_type", Round.RoundType.NORMAL)),
				round_number,
				str(snapshot.get("match_mode", FourPlayerSchedule.CLASSIC))
			)
		network_visual_round_number = round_number
		network_collected_trick_key = ""
	var result_key := _get_network_round_result_key(snapshot, round_data)
	var completed_trick_key := _get_network_completed_trick_key(round_data, active_trick)
	var hide_completed_trick := (
		(round_finished and network_round_result_key == result_key)
		or (not completed_trick_key.is_empty() and completed_trick_key == network_collected_trick_key)
	)

	_refresh_network_main_header(snapshot, round_data, active_player_index)
	_refresh_network_main_deck(snapshot, round_data)
	_refresh_network_main_players(snapshot, viewer_index, active_player_index)
	_refresh_network_main_trick(snapshot, viewer_index, active_trick, hide_completed_trick)
	_refresh_network_main_history(snapshot, round_data, active_trick, active_player_index)
	_refresh_network_main_action_controls(snapshot, round_data)
	_refresh_network_main_hand(snapshot, round_data)
	_refresh_network_main_results(snapshot, round_data)
	_refresh_network_main_markers(snapshot, round_data, viewer_index)
	_refresh_network_main_score_sheet(snapshot, round_data)
	_refresh_network_main_common_controls(snapshot)
	_process_network_public_table_events(snapshot, viewer_index)
	_schedule_network_premove_if_ready(snapshot, round_data, active_trick, viewer_index, active_player_index)
	call_deferred("_align_social_controls_to_local_player_panel")


func _refresh_network_main_waiting_state() -> void:
	var source = _get_active_network_match()
	if source == remote_enet_match and remote_enet_match != null:
		var count: int = remote_enet_match.get_room_player_count()
		if count >= 5:
			_ensure_wide_table_elements()
		for slot in range(1, player_panels.size()):
			var occupied := (count == 6 or (count == 5 and slot != 3)) if count >= 5 else slot < 4 and (count == 4 or (count == 3 and slot != 2) or (count == 2 and slot == 2))
			player_panels[slot].visible = occupied
			avatar_badges[slot].visible = occupied
			if not occupied:
				bot_card_back_holders[slot - 1].visible = false
				trick_card_views[slot].visible = false
	phase_label.text = tr("WAITING_NETWORK_PHASE")
	trump_label.text = tr("WAITING_NETWORK_TRUMP")
	action_label.visible = true
	action_label.text = tr("WAITING_NETWORK_ACTION")
	table_label.text = tr("WAITING_NETWORK_TABLE")
	history_label.text = "%s\n%s" % [tr("HISTORY_TITLE"), tr("WAITING_NETWORK_ACTION")]
	round_results_panel.visible = false
	deck_visual.visible = false
	_clear_children(hand_container)
	_clear_children(bid_controls)
	_clear_children(joker_controls)
	joker_controls.visible = false
	next_round_button.visible = false
	undo_button.disabled = true
	_refresh_network_main_common_controls()
	call_deferred("_align_social_controls_to_local_player_panel")


func _refresh_network_main_header(snapshot: Dictionary, round_data: Dictionary, active_player_index: int) -> void:
	var state: int = int(round_data.get("state", Round.State.SETUP))
	var round_type: int = int(round_data.get("round_type", Round.RoundType.NORMAL))
	var phase_text := tr("TABLE_PHASE_SETUP")
	match state:
		Round.State.BIDDING:
			phase_text = tr("TABLE_PHASE_BIDDING")
		Round.State.PLAYING:
			phase_text = tr("TABLE_PHASE_PLAYING")
		Round.State.FINISHED:
			phase_text = tr("TABLE_PHASE_FINISHED")
	phase_label.text = tr("TABLE_NETWORK_ROUND_HEADER") % [
		int(round_data.get("number", 0)),
		_get_round_type_display_name(round_type),
		phase_text
	]

	var trump_card: Card = _create_network_table_card(snapshot.get("trump_card", {}))
	if round_type == Round.RoundType.MISERE:
		trump_label.text = _get_network_scheduled_trump_text(tr("ROUND_MISERE"), round_data)
	elif round_type == Round.RoundType.GOLDEN:
		trump_label.text = _get_network_scheduled_trump_text(tr("ROUND_GOLDEN"), round_data)
	elif trump_card == null:
		var scheduled_trump := int(round_data.get("trump", Round.TrumpSuit.RANDOM))
		trump_label.text = (
			tr("TRUMP_PLACEHOLDER")
			if scheduled_trump == Round.TrumpSuit.RANDOM
			else tr("TRUMP_FIXED") % _get_localized_trump_name(scheduled_trump)
		)
	elif trump_card.is_joker:
		trump_label.text = tr("DECK_OPEN_JOKER")
	else:
		trump_label.text = tr("TRUMP_OPEN_CARD") % [_get_localized_card_name(trump_card), _get_suit_symbol(trump_card.suit)]
	trump_label.text = _format_suit_symbols_for_dark_ui(trump_label.text)

	var players_by_index: Dictionary = _get_network_players_by_index(snapshot)
	var action_text_network := tr("ACTION_WAIT_HOST")
	var undo_state: Dictionary = snapshot.get("undo_state", {})
	if bool(undo_state.get("pending", false)):
		var requester_index := int(undo_state.get("requester_player_index", -1))
		var requester_name := "Игрок"
		if players_by_index.has(requester_index):
			requester_name = str((players_by_index[requester_index] as Dictionary).get("display_name", requester_name))
		action_text_network = tr("ACTION_UNDO_REQUEST") % [requester_name, int(undo_state.get("seconds_left", 0))]
	var reconnecting_player_name := _get_network_reconnecting_player_name(snapshot, players_by_index)
	if not reconnecting_player_name.is_empty():
		action_text_network = tr("ACTION_RECONNECTING") % reconnecting_player_name
	elif not bool(undo_state.get("pending", false)) and state == Round.State.BIDDING:
		if active_player_index == int(snapshot.get("recipient_player_index", -1)):
			action_text_network = tr("ACTION_YOUR_BID")
		elif players_by_index.has(active_player_index):
			action_text_network = tr("ACTION_PLAYER_BIDS") % str((players_by_index[active_player_index] as Dictionary).get("display_name", "игрок"))
	elif not bool(undo_state.get("pending", false)) and state == Round.State.PLAYING:
		if loopback_network_joker_selection_open:
			action_text_network = tr("ACTION_CHOOSE_JOKER")
		elif active_player_index == int(snapshot.get("recipient_player_index", -1)):
			action_text_network = tr("ACTION_YOUR_TURN")
		elif players_by_index.has(active_player_index):
			action_text_network = tr("ACTION_PLAYER_TURN") % str((players_by_index[active_player_index] as Dictionary).get("display_name", "игрок"))
		if not network_premove_card_key.is_empty():
			action_text_network = tr("ACTION_PREMOVE_READY") % network_premove_card_label
		elif not network_premove_candidate_key.is_empty():
			action_text_network = tr("ACTION_PREMOVE_CONFIRM")
	elif not bool(undo_state.get("pending", false)) and state == Round.State.FINISHED:
		action_text_network = tr("ACTION_ROUND_FINISHED")
	if _is_remote_enet_main_table_active() and bool(remote_enet_match.early_reconnect_decision.get("available", false)):
		action_text_network = tr("REMOTE_EARLY_OPEN_ROOM")
	action_label.visible = true
	action_label.text = action_text_network


func _get_network_players_by_index(snapshot: Dictionary) -> Dictionary:
	var players_by_index: Dictionary = {}
	for player_data_variant in snapshot.get("players", []):
		if player_data_variant is Dictionary:
			var player_data: Dictionary = player_data_variant
			players_by_index[int(player_data.get("player_index", -1))] = player_data
	return players_by_index


func _is_network_team_match(snapshot: Dictionary) -> bool:
	return str(snapshot.get("match_mode", SteamBridge.MATCH_MODE_CLASSIC)) == SteamBridge.MATCH_MODE_TEAMS_2V2


func _get_network_player_team_id(snapshot: Dictionary, player_index: int) -> int:
	var team_by_player: Array = snapshot.get("team_by_player", [])
	if player_index >= 0 and player_index < team_by_player.size():
		return clampi(int(team_by_player[player_index]), 0, 1)
	return posmod(player_index, 2)


func _get_network_team_name(snapshot: Dictionary, team_id: int) -> String:
	var team_names: Array = snapshot.get("team_names", ["Команда 1", "Команда 2"])
	if team_id >= 0 and team_id < team_names.size():
		return tr(str(team_names[team_id]))
	return tr("Команда %d") % (team_id + 1)


func _get_network_team_score(snapshot: Dictionary, team_id: int) -> int:
	var team_score := 0
	for player_data_variant in snapshot.get("players", []):
		if not (player_data_variant is Dictionary):
			continue
		var player_data: Dictionary = player_data_variant
		var player_index := int(player_data.get("player_index", -1))
		if _get_network_player_team_id(snapshot, player_index) == team_id:
			team_score += int(player_data.get("total_score", 0))
	return team_score


func _is_network_player_reconnecting(snapshot: Dictionary, player_index: int) -> bool:
	var reconnecting_data: Variant = snapshot.get("reconnecting_player_indices", [])
	if not (reconnecting_data is Array):
		return false
	for reconnecting_player_index in reconnecting_data:
		if int(reconnecting_player_index) == player_index:
			return true
	return false


func _is_network_player_temporary_bot(snapshot: Dictionary, player_index: int) -> bool:
	var temporary_bot_data: Variant = snapshot.get("temporary_bot_player_indices", [])
	if not (temporary_bot_data is Array):
		return false
	for temporary_bot_player_index in temporary_bot_data:
		if int(temporary_bot_player_index) == player_index:
			return true
	return false


func _get_network_reconnecting_player_name(snapshot: Dictionary, players_by_index: Dictionary) -> String:
	var reconnecting_data: Variant = snapshot.get("reconnecting_player_indices", [])
	if not (reconnecting_data is Array) or reconnecting_data.is_empty():
		return ""
	var player_index := int(reconnecting_data[0])
	if players_by_index.has(player_index):
		return str((players_by_index[player_index] as Dictionary).get("display_name", "Игрок %d" % (player_index + 1)))
	return "Игрок %d" % (player_index + 1)


func _refresh_network_main_common_controls(snapshot: Dictionary = {}) -> void:
	_refresh_music_player()
	hand_sort_by_suit_button.disabled = hand_sort_mode == HandSortMode.BY_SUIT
	hand_sort_trumps_left_button.disabled = hand_sort_mode == HandSortMode.TRUMPS_LEFT
	var network_match = _get_active_network_match()
	var can_request_undo: bool = network_match != null and network_match.has_method(&"can_request_undo") and bool(network_match.call(&"can_request_undo"))
	var undo_state: Dictionary = snapshot.get("undo_state", {})
	undo_button.disabled = not can_request_undo
	if bool(undo_state.get("pending", false)):
		undo_button.tooltip_text = "Сейчас идёт голосование за возврат хода."
	elif can_request_undo:
		undo_button.tooltip_text = "Запросить у всех игроков возврат своего последнего решения."
	else:
		undo_button.tooltip_text = "Возврат доступен только для своего последнего решения и не более двух запросов."
	_refresh_turn_timer_indicator()
	_refresh_reaction_controls()
	_refresh_sticker_controls()
	_refresh_soundpad_controls()
	_refresh_chat_controls()


func _refresh_network_main_deck(snapshot: Dictionary, round_data: Dictionary) -> void:
	var state: int = int(round_data.get("state", Round.State.SETUP))
	deck_visual.visible = state != Round.State.SETUP
	if not deck_visual.visible:
		return

	var trump_card: Card = _create_network_table_card(snapshot.get("trump_card", {}))
	var cards_left: int = int(snapshot.get("cards_left_in_deck", 0))
	var has_open_trump := trump_card != null
	for card_index in deck_back_panels.size():
		deck_back_panels[card_index].visible = has_open_trump and card_index < mini(3, cards_left)

	if has_open_trump:
		_show_open_trump_card_frame()
		var trump_texture: Texture2D = CardArtworkResource.get_face_texture(trump_card)
		deck_trump_artwork.texture = trump_texture
		deck_trump_artwork.visible = trump_texture != null
		deck_trump_label.visible = trump_texture == null
		deck_trump_label.text = _get_localized_card_name(trump_card)
		deck_trump_label.add_theme_font_size_override("font_size", 17)
		deck_trump_label.add_theme_color_override(
			"font_color",
			Color(0.74, 0.08, 0.06, 1.0) if trump_card.suit == Card.Suit.HEARTS or trump_card.suit == Card.Suit.DIAMONDS else Color(0.08, 0.08, 0.07, 1.0)
		)
		deck_trump_panel.tooltip_text = tr("TRUMP_NETWORK_CARD_TOOLTIP")
		deck_caption_label.text = tr("DECK_OPEN_JOKER") if trump_card.is_joker else tr("DECK_OPEN_TRUMP") % cards_left
		return

	var scheduled_trump := int(round_data.get("trump", Round.TrumpSuit.RANDOM))
	_show_scheduled_trump_suit_marker(scheduled_trump)
	if scheduled_trump == Round.TrumpSuit.RANDOM:
		deck_trump_panel.tooltip_text = tr("TRUMP_WILL_OPEN_TOOLTIP")
		deck_caption_label.text = tr("TRUMP_NOT_OPEN")
	elif scheduled_trump == Round.TrumpSuit.NONE:
		deck_trump_panel.tooltip_text = tr("TRUMP_NONE_TOOLTIP")
		deck_caption_label.text = tr("TRUMP_NO_SUIT")
	else:
		deck_trump_panel.tooltip_text = tr("TRUMP_MARKER_TOOLTIP")
		deck_caption_label.text = tr("TRUMP_MARKER") % _get_localized_trump_name(scheduled_trump)


func _network_seat_count(snapshot: Dictionary) -> int:
	var mode := str(snapshot.get("match_mode", ""))
	if WideSchedule.accepts(mode):
		return WideSchedule.seats(mode)
	if DuelSchedule.is_duel(mode):
		return 2
	return 3 if TrioSchedule.is_trio(mode) else 4


func _network_slot_for_player(player_index: int, viewer_index: int, snapshot: Dictionary) -> int:
	var count := _network_seat_count(snapshot)
	if player_index < 0 or player_index >= count:
		return -1
	var offset := posmod(player_index - viewer_index, count)
	# Keep the local player at the bottom, and use both outer seats for Trio.
	if count == 6:
		return offset
	if count == 5:
		return offset + (1 if offset >= 3 else 0)
	if count == 2:
		return offset * 2
	return 3 if count == 3 and offset == 2 else offset


func _network_player_for_slot(slot: int, viewer_index: int, snapshot: Dictionary) -> int:
	var count := _network_seat_count(snapshot)
	if count >= 5:
		if slot < 0 or slot >= 6 or (count == 5 and slot == 3):
			return -1
		return posmod(viewer_index + slot - (1 if count == 5 and slot >= 4 else 0), count)
	if slot < 0 or slot > 3 or (count == 3 and slot == 2) or (count == 2 and slot % 2 != 0):
		return -1
	if count == 2:
		return posmod(viewer_index + (1 if slot == 2 else 0), count)
	return posmod(viewer_index + (2 if count == 3 and slot == 3 else slot), count)


func _place_network_slot(control: Control, slot: int, snapshot: Dictionary, kind: String) -> void:
	if _network_seat_count(snapshot) >= 5:
		_place_wide_table_element(control, slot, kind)
	elif _network_seat_count(snapshot) == 3 and slot in [1, 3]:
		var raise_by := 96.0 if mobile_table_layout else 114.0
		control.position.y -= raise_by



func _place_wide_table_element(control: Control, slot: int, kind: String) -> void:
	if slot < 0 or slot >= 6:
		return
	var screen := get_viewport_rect().size
	var centers := [Vector2(0.50, 0.695), Vector2(0.17, 0.50), Vector2(0.22, 0.255), Vector2(0.50, 0.165), Vector2(0.78, 0.255), Vector2(0.83, 0.50)]
	var center: Vector2 = centers[slot] * screen
	var panel_width := clampf(screen.x * 0.16, 160.0, 320.0)
	var panel_height := clampf(screen.y * 0.11, 89.0, 119.0)
	var avatar_size := clampf(screen.y * 0.071, 45.0, 77.0)
	var box := Rect2(center - Vector2(panel_width, panel_height) * 0.5, Vector2(panel_width, panel_height))
	var label := player_labels[slot]
	match kind:
		"panel":
			label.clip_text = true
			label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			label.add_theme_font_size_override("font_size", 23 if mobile_table_layout else 17)
			player_stats_labels[slot].set_meta("phone_side_panel", false)
			player_stats_labels[slot].custom_minimum_size.y = 28
		"avatar":
			var direction := 1.0 if slot >= 4 else -1.0
			var x := center.x + (panel_width * 0.5 + avatar_size * 0.5 + 9.0) * direction
			box = Rect2(Vector2(x, center.y) - Vector2.ONE * avatar_size * 0.5, Vector2.ONE * avatar_size)
		"trick":
			var positions := [Vector2(0.50, 0.565), Vector2(0.414, 0.49), Vector2(0.438, 0.385), Vector2(0.50, 0.335), Vector2(0.562, 0.385), Vector2(0.586, 0.49)]
			var card_size := Vector2(clampf(screen.y * 0.090, 62.0, 108.0), clampf(screen.y * 0.122, 84.0, 150.0))
			if control.has_method("set_card_size"):
				control.set_card_size(card_size)
			box = Rect2(positions[slot] * screen - card_size * 0.5, card_size)
		"backs":
			var back_size := Vector2(42.0, 57.0) if mobile_table_layout else Vector2(30.0, 42.0)
			var width := back_size.x * 2.0
			var x := box.position.x - width - 8.0 if slot >= 4 else box.end.x + 8.0
			box = Rect2(x, center.y - back_size.y * 0.5, width, back_size.y)
			for index in control.get_child_count():
				var card: Control = control.get_child(index)
				card.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
				card.position = Vector2(float(index) * back_size.x * 0.47, 0.0)
				card.size = back_size
		"dealer", "lead":
			var marker_size := Vector2(48.0, 38.0) if kind == "dealer" else Vector2(114.0, 38.0)
			var x := center.x - marker_size.x - 7.0 if kind == "dealer" else center.x + 7.0
			box = Rect2(x, box.end.y + 4.0, marker_size.x, marker_size.y)
	PhoneTable.rect(control, box)


func _network_round_count(mode: String) -> int:
	if WideSchedule.accepts(mode):
		return WideSchedule.round_count(mode)
	if DuelSchedule.is_duel(mode):
		return DuelSchedule.round_count(mode)
	return TrioSchedule.round_count(mode) if TrioSchedule.is_trio(mode) else FourPlayerSchedule.round_count(mode)


func _ensure_wide_table_elements() -> void:
	if player_panels.size() >= 6:
		return
	_create_player_panels(6)
	_create_player_avatar_badges(6)
	_create_trick_slots(6)
	_create_bot_card_backs(6)
	_configure_mobile_avatar_actions()


func _refresh_network_main_players(snapshot: Dictionary, viewer_index: int, active_player_index: int) -> void:
	if _network_seat_count(snapshot) >= 5:
		_ensure_wide_table_elements()
	for visual_slot in player_panels.size():
		var occupied := _network_player_for_slot(visual_slot, viewer_index, snapshot) >= 0
		player_panels[visual_slot].visible = occupied
		avatar_badges[visual_slot].visible = occupied
	var players_by_index: Dictionary = _get_network_players_by_index(snapshot)
	var network_round_data: Dictionary = snapshot.get("round", {})
	var uses_bids := _round_type_uses_bids(int(network_round_data.get("round_type", Round.RoundType.NORMAL)))
	var round_finished := int(network_round_data.get("state", Round.State.SETUP)) == Round.State.FINISHED
	var result_is_presented := (
		round_finished
		and network_round_result_key == _get_network_round_result_key(snapshot, network_round_data)
	)
	for player_index in range(_network_seat_count(snapshot)):
		var relative_slot: int = _network_slot_for_player(player_index, viewer_index, snapshot)
		var player_data: Dictionary = players_by_index.get(player_index, {})
		var panel: PanelContainer = player_panels[relative_slot]
		_place_player_panel(panel, relative_slot)
		_place_network_slot(panel, relative_slot, snapshot, "panel")
		var is_current := player_index == active_player_index
		panel.add_theme_stylebox_override("panel", active_human_player_panel_style if is_current and relative_slot == HUMAN_PLAYER_INDEX else active_player_panel_style if is_current else human_player_panel_style if relative_slot == HUMAN_PLAYER_INDEX else player_panel_style)

		var is_reconnecting := _is_network_player_reconnecting(snapshot, player_index)
		var is_temporary_bot := _is_network_player_temporary_bot(snapshot, player_index)
		var player_name := str(player_data.get("display_name", "Игрок %d" % (player_index + 1)))
		player_labels[relative_slot].text = (
			(tr("PLAYER_RECONNECTING_PREFIX") if is_reconnecting else tr("PLAYER_TEMP_BOT_PREFIX") if is_temporary_bot else tr("PLAYER_TURN_PREFIX") if is_current else "")
			+ player_name
		)
		var bid_value: int = int(player_data.get("bid", -1))
		var bid_text := "—" if bid_value < 0 else str(bid_value)
		if is_reconnecting:
			player_stats_labels[relative_slot].text = "[center][color=#ffb34f][b]%s[/b][/color][/center]" % tr("PLAYER_RECONNECTING_STATUS")
		elif is_temporary_bot:
			player_stats_labels[relative_slot].text = "[center][color=#ffd45c][b]%s[/b][/color][/center]" % tr("PLAYER_TEMP_BOT_STATUS")
		else:
			_set_player_stats_label(
				player_stats_labels[relative_slot],
				bid_text,
				int(player_data.get("tricks_taken", 0)),
				uses_bids
			)
		var total_score: int = int(player_data.get("total_score", 0))
		var score_prefix := ""
		if _is_network_team_match(snapshot):
			var team_id := _get_network_player_team_id(snapshot, player_index)
			total_score = _get_network_team_score(snapshot, team_id)
			score_prefix = _get_network_team_name(snapshot, team_id)
		player_score_labels[relative_slot].tooltip_text = "%s: %d" % [tr("TEAM_TOTAL_SCORE"), total_score] if not score_prefix.is_empty() else ""
		if round_finished and not result_is_presented:
			_hold_player_score_until_round_result(relative_slot, total_score, score_prefix)
		else:
			_set_player_score_display(relative_slot, total_score, result_is_presented, score_prefix)

		var avatar_badge: PanelContainer = avatar_badges[relative_slot]
		_place_player_avatar_badge(avatar_badge, relative_slot)
		_place_network_slot(avatar_badge, relative_slot, snapshot, "avatar")
		avatar_badge.tooltip_text = tr("PLAYER_TOOLTIP") % str(player_data.get("display_name", "Игрок"))
		_set_avatar_turn_active(relative_slot, is_current)
		var avatar_texture: Texture2D = _get_network_player_avatar_texture(player_index)
		avatar_images[relative_slot].texture = avatar_texture
		avatar_labels[relative_slot].visible = avatar_texture == null
		avatar_labels[relative_slot].text = _get_network_player_avatar_symbol(player_index)

	_refresh_avatar_mute_buttons(snapshot, viewer_index)
	_refresh_network_main_undo_vote_badges(snapshot, viewer_index)

	_refresh_network_main_card_backs(players_by_index, viewer_index, snapshot)


func _refresh_network_main_card_backs(players_by_index: Dictionary, viewer_index: int, snapshot: Dictionary) -> void:
	for holder in bot_card_back_holders:
		holder.visible = false

	for player_index in range(_network_seat_count(snapshot)):
		if player_index == viewer_index:
			continue
		var relative_slot: int = _network_slot_for_player(player_index, viewer_index, snapshot)
		if relative_slot <= 0 or relative_slot > bot_card_back_holders.size():
			continue
		var holder: Control = bot_card_back_holders[relative_slot - 1]
		var player_data: Dictionary = players_by_index.get(player_index, {})
		var visible_card_count: int = mini(3, int(player_data.get("cards_in_hand", 0)))
		_place_bot_card_back_holder(holder, relative_slot)
		_place_network_slot(holder, relative_slot, snapshot, "backs")
		holder.visible = visible_card_count > 0
		for card_index in holder.get_child_count():
			var card_back: Control = holder.get_child(card_index) as Control
			if card_back != null:
				card_back.visible = card_index < visible_card_count


func _refresh_network_main_trick(snapshot: Dictionary, viewer_index: int, active_trick: Dictionary, hide_completed_trick := false) -> void:
	if network_round_finish_presentation_active or network_card_play_presentation_active:
		return

	for card_view in trick_card_views:
		card_view.visible = false
		card_view.set_winner_highlight(false)

	var trick_data: Dictionary = active_trick
	var is_active := not trick_data.is_empty() and not (trick_data.get("played_cards", []) as Array).is_empty()
	if not is_active:
		if hide_completed_trick:
			table_label.text = tr("TABLE_NEXT_TRICK")
			return
		trick_data = snapshot.get("last_completed_trick", {})
	var played_cards: Array = trick_data.get("played_cards", trick_data.get("cards", []))
	var played_by: Array = trick_data.get("played_by", [])
	if played_cards.is_empty():
		table_label.text = tr("TABLE_NEXT_TRICK")
		return

	table_label.text = tr("TABLE_CURRENT_TRICK") if is_active else tr("TABLE_LAST_TRICK")
	var declaration_text := _get_network_table_joker_text(trick_data)
	if not declaration_text.is_empty():
		table_label.text += "\n%s" % declaration_text
	var winner_index: int = -1 if is_active else int(snapshot.get("last_trick_winner_index", -1))
	for card_index in played_cards.size():
		if card_index >= played_by.size() or not (played_cards[card_index] is Dictionary):
			continue
		var player_index: int = int(played_by[card_index])
		var relative_slot: int = _network_slot_for_player(player_index, viewer_index, snapshot)
		if relative_slot < 0:
			continue
		var card_data: Dictionary = played_cards[card_index]
		var card: Card = _create_network_table_card(card_data)
		if card == null:
			continue
		var card_view: CardView = trick_card_views[relative_slot]
		_place_trick_slot(card_view, relative_slot)
		_place_network_slot(card_view, relative_slot, snapshot, "trick")
		card_view.set_card(card)
		card_view.set_status(_get_network_main_trick_card_status(card, card_index, trick_data))
		card_view.set_winner_highlight(player_index == winner_index)
		card_view.visible = true


func _get_network_completed_trick_key(round_data: Dictionary, active_trick: Dictionary) -> String:
	if not active_trick.is_empty():
		return ""
	var tricks_played := int(round_data.get("tricks_played", 0))
	if tricks_played <= 0:
		return ""
	return "%d:%d" % [int(round_data.get("number", 0)), tricks_played]


func _process_network_public_table_events(snapshot: Dictionary, viewer_index: int) -> void:
	var network_match = _get_active_network_match()
	if network_match == null:
		return
	var stream_key := "%d:%d" % [network_match.get_instance_id(), viewer_index]
	var events: Array = snapshot.get("public_table_events", [])
	if stream_key != network_public_event_stream_key:
		network_public_event_stream_key = stream_key
		network_last_public_event_id = _get_latest_network_public_event_id(events)
		_rebuild_network_chat_messages(events, snapshot)
		network_card_event_queue.clear()
		network_card_play_presentation_active = false
		network_visual_round_number = -1
		network_collected_trick_key = ""
		social_action_uses[SocialAction.REACTION] = 0
		social_action_uses[SocialAction.STICKER] = 0
		social_action_uses[SocialAction.SOUNDPAD] = 0
		social_action_cooldown_until[SocialAction.REACTION] = 0
		social_action_cooldown_until[SocialAction.STICKER] = 0
		social_action_cooldown_until[SocialAction.SOUNDPAD] = 0
		return

	for event_variant in events:
		if not (event_variant is Dictionary):
			continue
		var event: Dictionary = event_variant
		var event_id := int(event.get("event_id", -1))
		if event_id <= network_last_public_event_id:
			continue
		network_last_public_event_id = event_id
		_present_network_public_table_event(event, viewer_index)


func _get_latest_network_public_event_id(events: Array) -> int:
	var latest_event_id := -1
	for event_variant in events:
		if event_variant is Dictionary:
			latest_event_id = maxi(latest_event_id, int((event_variant as Dictionary).get("event_id", -1)))
	return latest_event_id


func _present_network_public_table_event(event: Dictionary, viewer_index: int) -> void:
	match str(event.get("kind", "")):
		"played_card":
			network_card_event_queue.append(event.duplicate(true))
			if not network_card_play_presentation_active:
				network_card_play_presentation_active = true
				call_deferred("_present_next_network_card_event", viewer_index)
		"reaction":
			_present_network_reaction_event(event, viewer_index)
		"sticker":
			_present_network_sticker_event(event, viewer_index)
		"soundpad":
			_present_network_soundpad_event(event, viewer_index)
		"chat":
			_present_network_chat_event(event, viewer_index)


func _present_next_network_card_event(viewer_index: int) -> void:
	if network_card_event_queue.is_empty():
		network_card_play_presentation_active = false
		return
	var event: Dictionary = network_card_event_queue.pop_front()
	var trick_completed := bool(event.get("trick_completed", false))
	var round_completed := bool(event.get("round_completed", false))
	var actor_player_index := int(event.get("actor_player_index", -1))
	var relative_slot := _network_slot_for_player(actor_player_index, viewer_index, _get_network_main_snapshot())
	_play_sound(SoundEffect.CARD)
	if relative_slot >= 0 and relative_slot < trick_card_views.size():
		var card_view: CardView = trick_card_views[relative_slot]
		var played_card: Card = _create_network_table_card(event.get("card", {}))
		if played_card != null:
			_place_trick_slot(card_view, relative_slot)
			_place_network_slot(card_view, relative_slot, _get_network_main_snapshot(), "trick")
			card_view.set_card(played_card)
			card_view.set_status("")
			card_view.set_winner_highlight(false)
			card_view.visible = true
			await get_tree().process_frame
			var target_position := card_view.global_position
			var target_rotation := card_view.rotation
			card_view.pivot_offset = card_view.size * 0.5
			card_view.global_position = _get_played_card_source_global_position(relative_slot, card_view.size)
			card_view.rotation = target_rotation + deg_to_rad(_get_card_flight_start_angle(relative_slot))
			card_view.scale = Vector2(0.78, 0.78)
			card_view.modulate = Color(1.0, 1.0, 1.0, 0.86)
			var tween := create_tween()
			tween.set_parallel(true)
			tween.tween_property(card_view, "global_position", target_position, CARD_FLY_DURATION).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
			tween.tween_property(card_view, "rotation", target_rotation, CARD_FLY_DURATION).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			tween.tween_property(card_view, "scale", Vector2.ONE, CARD_FLY_DURATION).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			tween.tween_property(card_view, "modulate", Color.WHITE, CARD_FLY_DURATION)
			await tween.finished
	if trick_completed and not round_completed:
		await _present_network_completed_trick(
			int(event.get("trick_winner_player_index", -1)),
			viewer_index,
			"%d:%d" % [int(event.get("round_number", 0)), int(event.get("tricks_played", 0))]
		)
	if not network_card_event_queue.is_empty():
		call_deferred("_present_next_network_card_event", viewer_index)
	else:
		network_card_play_presentation_active = false
		_refresh_network_main_table()


func _present_network_completed_trick(winner_player_index: int, viewer_index: int, completed_trick_key: String) -> void:
	var relative_winner_index := _network_slot_for_player(winner_player_index, viewer_index, _get_network_main_snapshot())
	if winner_player_index < 0 or relative_winner_index < 0 or relative_winner_index >= trick_card_views.size():
		return

	_set_trick_winner_highlight(relative_winner_index, true)
	var snapshot := _get_network_main_snapshot()
	var players_by_index := _get_network_players_by_index(snapshot)
	var winner_data: Dictionary = players_by_index.get(winner_player_index, {})
	action_label.text = tr("ACTION_TRICK_WINNER") % str(winner_data.get("display_name", "игрок"))
	if _did_network_joker_win_last_trick(snapshot, winner_player_index):
		_show_joker_celebration(relative_winner_index)
	await get_tree().create_timer(TRICK_WINNER_HOLD_DURATION).timeout
	_set_trick_winner_highlight(relative_winner_index, false)
	_play_sound(SoundEffect.TRICK)
	await _animate_network_trick_collection(relative_winner_index)
	network_collected_trick_key = completed_trick_key


func _present_network_reaction_event(event: Dictionary, viewer_index: int) -> void:
	if not is_instance_valid(reaction_bubble):
		return
	var actor_player_index := int(event.get("actor_player_index", -1))
	var relative_slot := _network_slot_for_player(actor_player_index, viewer_index, _get_network_main_snapshot())
	if relative_slot < 0 or relative_slot >= avatar_badges.size():
		return
	_show_reaction_bubble(str(event.get("reaction", "")), relative_slot)


func _present_network_sticker_event(event: Dictionary, viewer_index: int) -> void:
	var actor_player_index := int(event.get("actor_player_index", -1))
	var source_relative := _network_slot_for_player(actor_player_index, viewer_index, _get_network_main_snapshot())
	var target_relative := _network_slot_for_player(int(event.get("target_player_index", -1)), viewer_index, _get_network_main_snapshot())
	if source_relative < 0 or source_relative >= avatar_badges.size() or target_relative < 0 or target_relative >= avatar_badges.size():
		return
	var sticker_symbol := str(event.get("sticker", ""))
	_show_sticker_flyer(_get_builtin_sticker_by_symbol(sticker_symbol), source_relative, target_relative)


func _present_network_soundpad_event(event: Dictionary, viewer_index: int) -> void:
	var actor_player_index := int(event.get("actor_player_index", -1))
	var sound_id := str(event.get("sound_id", ""))
	var relative_slot := _network_slot_for_player(actor_player_index, viewer_index, _get_network_main_snapshot())
	var is_muted := _is_network_player_sound_muted(actor_player_index)
	if not is_muted:
		for sound_data in soundpad_sounds:
			if str(sound_data.get("path", "")) == sound_id:
				var sound_stream: AudioStream = sound_data.get("stream", null) as AudioStream
				if sound_stream != null:
					_play_soundpad_stream(sound_stream, actor_player_index, relative_slot)
				break
	if not is_muted or not is_instance_valid(soundpad_bubble):
		return
	if relative_slot < 0 or relative_slot >= avatar_badges.size():
		return
	var badge_rect := avatar_badges[relative_slot].get_global_rect()
	soundpad_bubble.global_position = badge_rect.get_center() - soundpad_bubble.size * 0.5 + Vector2(42.0, -42.0)
	_show_soundpad_bubble()


func _present_network_chat_event(event: Dictionary, viewer_index: int) -> void:
	var players_by_index := _get_network_players_by_index(_get_network_main_snapshot())
	var actor_player_index := int(event.get("actor_player_index", -1))
	var player_name := "Игрок %d" % (actor_player_index + 1)
	if players_by_index.has(actor_player_index):
		player_name = str((players_by_index[actor_player_index] as Dictionary).get("display_name", player_name))
	_append_network_chat_message(event, player_name)
	if not is_instance_valid(chat_panel) or not chat_panel.visible:
		if actor_player_index != viewer_index:
			chat_unread_count += 1
			_show_chat_notification()
	_refresh_chat_controls()


func _is_network_player_sound_muted(player_index: int) -> bool:
	return muted_network_player_indices.has(player_index)


func _get_network_main_trick_card_status(card: Card, card_index: int, trick_data: Dictionary) -> String:
	if not card.is_joker:
		return ""
	var is_leading_joker := card_index == 0
	var joker_mode: int = int(trick_data.get("joker_mode", Trick.JokerMode.NORMAL_CARD_WINS))
	if not is_leading_joker:
		return tr("JOKER_STATUS_TAKES") if joker_mode == Trick.JokerMode.JOKER_WINS else tr("JOKER_STATUS_NOT_TAKES")

	var declared_suit: int = int(trick_data.get("declared_suit", -1))
	var forced_card_rank: int = int(trick_data.get("forced_card_rank", Trick.ForcedCardRank.NONE))
	var suit_symbol := _get_suit_symbol(declared_suit)
	if forced_card_rank == Trick.ForcedCardRank.HIGHEST:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_HIGH")]
	if forced_card_rank == Trick.ForcedCardRank.LOWEST:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_LOW")]
	if joker_mode == Trick.JokerMode.JOKER_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_TAKES")]
	if joker_mode == Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_HIGH")]
	if joker_mode == Trick.JokerMode.LOWEST_DECLARED_CARD_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_LOW")]
	return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_NOT_TAKES")]


func _refresh_network_main_history(snapshot: Dictionary, round_data: Dictionary, active_trick: Dictionary, active_player_index: int) -> void:
	var history_mode := int(snapshot.get("history_mode", NetworkHost.HistoryMode.FULL))
	var history_lines: PackedStringArray = []
	if history_mode == NetworkHost.HistoryMode.LAST_TRICK_ONLY:
		history_lines = _get_restricted_network_history_lines(snapshot, active_trick)
		history_label.text = _format_suit_symbols_for_light_ui("\n".join(history_lines))
		round_history_panel.visible = is_round_history_visible
		round_history_toggle_button.text = tr("HISTORY_LAST_BUTTON")
		round_history_toggle_button.tooltip_text = tr("HISTORY_HIDE_LAST") if is_round_history_visible else tr("HISTORY_SHOW_LAST")
		round_history_toggle_button.disabled = false
		return

	history_lines.append(tr("HISTORY_TITLE"))
	var public_history: Array = snapshot.get("public_history", [])
	for entry in public_history:
		history_lines.append(_localize_canonical_history_line(str(entry)))

	if public_history.is_empty():
		var cards_per_player: int = int(round_data.get("cards_per_player", 0))
		history_lines.append("Раздача %d · %d %s" % [int(round_data.get("number", 0)), cards_per_player, "карта" if cards_per_player == 1 else "карты" if cards_per_player < 5 else "карт"])
		var players_by_index: Dictionary = _get_network_players_by_index(snapshot)
		if active_player_index >= 0 and players_by_index.has(active_player_index):
			history_lines.append("Ходит: %s" % str((players_by_index[active_player_index] as Dictionary).get("display_name", "игрок")))
		if not active_trick.is_empty() and not (active_trick.get("played_cards", []) as Array).is_empty():
			history_lines.append("На столе карт: %d" % (active_trick.get("played_cards", []) as Array).size())
	history_label.text = _format_suit_symbols_for_light_ui("\n".join(history_lines))
	round_history_panel.visible = is_round_history_visible
	round_history_toggle_button.text = tr("HISTORY_BUTTON")
	round_history_toggle_button.tooltip_text = tr("HISTORY_HIDE") if is_round_history_visible else tr("HISTORY_SHOW")
	round_history_toggle_button.disabled = false


func _get_restricted_network_history_lines(snapshot: Dictionary, active_trick: Dictionary) -> PackedStringArray:
	var lines := PackedStringArray([tr("HISTORY_LAST_BUTTON")])
	var players_by_index := _get_network_players_by_index(snapshot)
	var last_trick: Dictionary = snapshot.get("last_completed_trick", {})
	var last_cards: Array = last_trick.get("cards", [])
	var last_played_by: Array = last_trick.get("played_by", [])
	if last_cards.is_empty():
		lines.append(tr("HISTORY_NO_COMPLETED"))
	else:
		var winner_index := int(snapshot.get("last_trick_winner_index", -1))
		if players_by_index.has(winner_index):
			lines.append(tr("HISTORY_TAKEN_BY") % str((players_by_index[winner_index] as Dictionary).get("display_name", "игрок")))
		for card_index in mini(last_cards.size(), last_played_by.size()):
			var player_index := int(last_played_by[card_index])
			var player_name := "Игрок %d" % (player_index + 1)
			if players_by_index.has(player_index):
				player_name = str((players_by_index[player_index] as Dictionary).get("display_name", player_name))
			var card := _create_network_table_card(last_cards[card_index])
			if card != null:
				lines.append("%s — %s" % [player_name, _get_localized_card_name(card)])

	var current_cards: Array = active_trick.get("played_cards", [])
	var current_played_by: Array = active_trick.get("played_by", [])
	lines.append("")
	lines.append(tr("TABLE_CURRENT_TRICK"))
	if current_cards.is_empty():
		lines.append(tr("HISTORY_NO_CARDS"))
	else:
		for card_index in mini(current_cards.size(), current_played_by.size()):
			var player_index := int(current_played_by[card_index])
			var player_name := "Игрок %d" % (player_index + 1)
			if players_by_index.has(player_index):
				player_name = str((players_by_index[player_index] as Dictionary).get("display_name", player_name))
			var card := _create_network_table_card(current_cards[card_index])
			if card != null:
				lines.append("%s — %s" % [player_name, _get_localized_card_name(card)])
	return lines


func _refresh_network_main_action_controls(snapshot: Dictionary, round_data: Dictionary) -> void:
	_clear_children(bid_controls)
	_clear_children(joker_controls)
	if mobile_table_layout:
		call_deferred("_refresh_mobile_action_dock")
	joker_controls.visible = false
	var network_match = _get_active_network_match()
	if network_match == steam_p2p_match and steam_p2p_match.is_host():
		var reconnecting_players: Array[int] = steam_p2p_match.get_reconnecting_player_indices()
		if not reconnecting_players.is_empty():
			for player_index in reconnecting_players:
				var replace_button := Button.new()
				replace_button.text = "Место %d → временный бот" % (player_index + 1)
				replace_button.custom_minimum_size = Vector2(190.0, 40.0)
				_apply_table_action_button_style(replace_button)
				replace_button.pressed.connect(_on_replace_disconnected_player_with_bot_pressed.bind(player_index))
				bid_controls.add_child(replace_button)
			return
	var undo_state: Dictionary = snapshot.get("undo_state", {})
	if bool(undo_state.get("pending", false)):
		_reset_loopback_network_joker_selection()
		_refresh_network_main_undo_vote_controls(snapshot, undo_state)
		return
	var state: int = int(round_data.get("state", Round.State.SETUP))
	if state == Round.State.FINISHED:
		return

	if loopback_network_joker_selection_open:
		_refresh_network_main_joker_controls()
		return

	if state != Round.State.BIDDING:
		return
	var available_bids: Array[int] = []
	if (
		network_match != null
		and network_match.is_host()
		and network_match.has_method(&"can_submit_host_test_bid")
		and bool(network_match.call(&"can_submit_host_test_bid"))
	):
		available_bids.assign(network_match.call(&"get_available_host_test_bids"))
	elif (
		network_match != null
		and network_match.is_client()
		and network_match.has_method(&"can_submit_test_bid")
		and bool(network_match.call(&"can_submit_test_bid"))
	):
		available_bids.assign(network_match.call(&"get_available_test_bids"))
	_configure_bid_controls_layout(available_bids.size())
	for bid in available_bids:
		var bid_button := Button.new()
		bid_button.text = str(bid)
		var bid_button_size := Vector2(120.0, 72.0) if mobile_table_layout else Vector2(92.0, 46.0)
		bid_button.custom_minimum_size = bid_button_size
		_apply_compact_table_action_button_style(bid_button, bid_button_size.y)
		bid_button.add_theme_font_size_override("font_size", 30 if mobile_table_layout else 18)
		bid_button.pressed.connect(_on_submit_loopback_test_bid_pressed.bind(bid))
		bid_controls.add_child(bid_button)


func _refresh_network_main_undo_vote_controls(snapshot: Dictionary, undo_state: Dictionary) -> void:
	var viewer_index := int(snapshot.get("recipient_player_index", -1))
	var requester_index := int(undo_state.get("requester_player_index", -1))
	var votes: Array = undo_state.get("votes", [])
	var title := Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 17)
	title.add_theme_color_override("font_color", Color(0.94, 0.85, 0.42, 1.0))
	bid_controls.add_child(title)
	if viewer_index == requester_index:
		title.text = "Запрос отправлен · ждём решения игроков (%d с)" % int(undo_state.get("seconds_left", 0))
		return

	var has_voted := viewer_index >= 0 and viewer_index < votes.size() and int(votes[viewer_index]) != NetworkHost.UndoVote.NONE
	if has_voted:
		title.text = "Твой голос учтён · ждём остальных (%d с)" % int(undo_state.get("seconds_left", 0))
		return

	title.text = "Разрешить вернуть ход? (%d с)" % int(undo_state.get("seconds_left", 0))
	for vote_data in [["✓ Разрешить", true], ["✕ Отклонить", false]]:
		var vote_button := Button.new()
		vote_button.text = str(vote_data[0])
		vote_button.custom_minimum_size = Vector2(150.0, 40.0)
		_apply_table_action_button_style(vote_button)
		vote_button.pressed.connect(_on_submit_network_undo_vote_pressed.bind(bool(vote_data[1])))
		bid_controls.add_child(vote_button)


func _refresh_network_main_undo_vote_badges(snapshot: Dictionary, viewer_index: int) -> void:
	var undo_state: Dictionary = snapshot.get("undo_state", {})
	var pending := bool(undo_state.get("pending", false))
	var votes: Array = undo_state.get("votes", [])
	var last_rejected_player_index := int(undo_state.get("last_rejected_player_index", -1))
	for relative_slot in undo_vote_badges.size():
		var badge := undo_vote_badges[relative_slot]
		badge.visible = false
		var player_index: int = _network_player_for_slot(relative_slot, viewer_index, snapshot)
		if player_index < 0:
			continue
		if not pending:
			if player_index == last_rejected_player_index:
				badge.visible = true
				badge.add_theme_stylebox_override("panel", undo_vote_rejected_style)
				undo_vote_labels[relative_slot].text = "✕"
				undo_vote_labels[relative_slot].add_theme_color_override("font_color", Color(1.0, 0.9, 0.86, 1.0))
				badge.tooltip_text = "Этот игрок отклонил возврат хода"
			continue
		if player_index < 0 or player_index >= votes.size():
			continue
		var vote_state := int(votes[player_index])
		if vote_state == NetworkHost.UndoVote.NONE:
			continue
		var approved := vote_state == NetworkHost.UndoVote.APPROVED
		badge.visible = true
		badge.add_theme_stylebox_override("panel", undo_vote_approved_style if approved else undo_vote_rejected_style)
		undo_vote_labels[relative_slot].text = "✓" if approved else "✕"
		undo_vote_labels[relative_slot].add_theme_color_override("font_color", Color(0.9, 1.0, 0.86, 1.0) if approved else Color(1.0, 0.9, 0.86, 1.0))
		badge.tooltip_text = "Согласен вернуть ход" if approved else "Не согласен вернуть ход"


func _refresh_network_main_joker_controls() -> void:
	if not _can_submit_loopback_test_joker():
		_reset_loopback_network_joker_selection()
		return

	joker_controls.visible = true
	joker_controls.mouse_filter = Control.MOUSE_FILTER_STOP
	var is_leading_joker := _is_loopback_test_joker_leading()
	if mobile_table_layout:
		if is_leading_joker and loopback_network_pending_joker_suit < Card.Suit.CLUBS:
			joker_controls.columns = 3
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -440.0, 270.0, 440.0, 430.0)
		elif is_leading_joker:
			joker_controls.columns = 2
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -440.0, 230.0, 440.0, 630.0)
		else:
			joker_controls.columns = 3
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -570.0, 540.0, 570.0, 632.0)
	elif is_leading_joker:
		joker_controls.columns = 1
		_set_control_layout(joker_controls, 0.0, 1.0, 0.0, 1.0, 64.0, -510.0, 444.0, -128.0)
	else:
		joker_controls.columns = 3
		_set_control_layout(joker_controls, 0.5, 1.0, 0.5, 1.0, -390.0, -270.0, 390.0, -218.0)

	if not is_leading_joker:
		_add_network_main_joker_button(tr("JOKER_TAKES"), _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.JOKER_WINS))
		_add_network_main_joker_button(tr("JOKER_DISCARD"), _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.NORMAL_CARD_WINS))
		_add_network_main_joker_button("← %s" % tr("JOKER_CANCEL"), _on_cancel_loopback_test_joker_selection_pressed)
		return

	if loopback_network_pending_joker_suit < Card.Suit.CLUBS:
		for suit in [Card.Suit.CLUBS, Card.Suit.SPADES, Card.Suit.HEARTS, Card.Suit.DIAMONDS]:
			var suit_label := _get_localized_suit_name(suit) if mobile_table_layout else _get_suit_symbol(suit)
			_add_network_main_joker_button(tr("JOKER_DECLARE_SUIT") % suit_label, _on_choose_loopback_test_joker_suit_pressed.bind(suit))
		_add_network_main_joker_button(tr("JOKER_CANCEL"), _on_cancel_loopback_test_joker_selection_pressed)
		return

	var suit_symbol := _get_localized_suit_name(loopback_network_pending_joker_suit) if mobile_table_layout else _get_suit_symbol(loopback_network_pending_joker_suit)
	var conditions: Array = [
		["%s: %s" % [suit_symbol, tr("JOKER_TAKES")], Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_HIGH_TAKES") % suit_symbol, Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_LOW_TAKES") % suit_symbol, Trick.JokerMode.LOWEST_DECLARED_CARD_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_PLAY_HIGH_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.HIGHEST],
		[tr("JOKER_PLAY_LOW_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.LOWEST],
		[tr("JOKER_PLAY_HIGH_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, Trick.ForcedCardRank.HIGHEST],
		[tr("JOKER_PLAY_LOW_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, Trick.ForcedCardRank.LOWEST]
	]
	for condition_variant in conditions:
		var condition: Array = condition_variant
		_add_network_main_joker_button(
			str(condition[0]),
			_on_submit_loopback_test_joker_pressed.bind(int(condition[1]), loopback_network_pending_joker_suit, int(condition[2]))
		)
	_add_network_main_joker_button(tr("JOKER_CHOOSE_OTHER_SUIT"), _on_clear_loopback_test_joker_suit_pressed)
	_add_network_main_joker_button(tr("JOKER_CANCEL"), _on_cancel_loopback_test_joker_selection_pressed)


func _add_network_main_joker_button(label_text: String, callback: Callable) -> void:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = Vector2(0.0, 72.0 if mobile_table_layout else 44.0)
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 14)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_apply_table_action_button_style(button)
	if mobile_table_layout:
		PhoneTable.action_style(button)
		button.add_theme_font_size_override("font_size", 22)
	button.pressed.connect(callback)
	joker_controls.add_child(button)


func _refresh_network_main_hand(snapshot: Dictionary, round_data: Dictionary) -> void:
	_clear_children(hand_container)
	var private_hand: Array = snapshot.get("private_hand", [])
	var round_finished := int(round_data.get("state", Round.State.SETUP)) == Round.State.FINISHED
	if private_hand.is_empty() and bool(snapshot.get("cards_are_dealt", false)) and not round_finished:
		var waiting_label := Label.new()
		waiting_label.text = "Ожидание личной руки от хоста…"
		waiting_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		waiting_label.add_theme_font_size_override("font_size", 16)
		hand_container.add_child(waiting_label)
		return

	var cards: Array[Card] = []
	var card_keys_by_instance: Dictionary = {}
	for card_index in private_hand.size():
		var card_data_variant: Variant = private_hand[card_index]
		if not (card_data_variant is Dictionary):
			continue
		var card_data: Dictionary = card_data_variant
		var card: Card = _create_network_table_card(card_data)
		if card == null:
			continue
		cards.append(card)
		card_keys_by_instance[card] = str(card_data.get("card_key", ""))

	var trump: Round.TrumpSuit = int(round_data.get("trump", Round.TrumpSuit.NONE))
	var undo_pending: bool = bool((snapshot.get("undo_state", {}) as Dictionary).get("pending", false))
	var presentation_locked := (network_card_play_presentation_active and not mobile_table_layout) or network_round_finish_presentation_active or undo_pending
	var active_trick: Dictionary = snapshot.get("active_trick", {})
	var viewer_index := int(snapshot.get("recipient_player_index", -1))
	var active_player_index := _get_network_table_active_player_index(round_data, active_trick)
	var is_viewer_turn := active_player_index == viewer_index
	var can_prepare_premove := _can_prepare_network_premove(
		snapshot,
		round_data,
		active_trick,
		viewer_index,
		active_player_index
	)
	var displayed_cards: Array[Card] = _sort_cards_for_display(cards, trump, hand_sort_mode)
	var rule_availability_by_card: Dictionary = {}
	var has_rule_available_card := false
	for card: Card in displayed_cards:
		var card_key: String = str(card_keys_by_instance.get(card, ""))
		var rule_available := _is_network_table_card_rule_available(card_key, card.is_joker)
		rule_availability_by_card[card] = rule_available
		has_rule_available_card = has_rule_available_card or rule_available
	for display_index in displayed_cards.size():
		var card: Card = displayed_cards[display_index]
		var card_view := CardView.new()
		card_view.set_card(card)
		if mobile_table_layout:
			card_view.set_card_size(PhoneTable.HAND_CARD)
		card_view.set_hand_presentation(display_index, displayed_cards.size())
		var card_key: String = str(card_keys_by_instance.get(card, ""))
		var rule_available: bool = bool(rule_availability_by_card.get(card, false))
		var available_now := (
			_can_submit_loopback_test_joker()
			if card.is_joker
			else _is_network_table_card_available(card_key)
		)
		var interactive := (
			rule_available
			and ((is_viewer_turn and available_now) or can_prepare_premove)
			and not presentation_locked
			and not loopback_network_joker_selection_open
		)
		card_view.set_interactive(interactive, not interactive or loopback_network_joker_selection_open)
		var show_availability_hint := (
			has_rule_available_card
			and (is_viewer_turn or can_prepare_premove)
			and not presentation_locked
			and not loopback_network_joker_selection_open
		)
		card_view.set_availability_hint(
			show_availability_hint and rule_available,
			show_availability_hint and not rule_available
		)
		if card_key == network_premove_card_key:
			card_view.set_status(tr("HAND_PREMOVE_SELECTED"))
		elif card_key == network_premove_candidate_key:
			card_view.set_status(tr("HAND_PREMOVE_CONFIRM"))
		if interactive:
			if card.is_joker:
				card_view.card_pressed.connect(_on_network_table_joker_pressed.bind(card_key))
			else:
				card_view.card_pressed.connect(_on_network_table_card_pressed.bind(card_key))
		hand_container.add_child(card_view)
		_configure_mobile_hand_card(card_view, card_key)
	PhoneTable.hand(self)


func _refresh_network_main_results(snapshot: Dictionary, round_data: Dictionary) -> void:
	var round_finished := int(round_data.get("state", Round.State.SETUP)) == Round.State.FINISHED
	if not round_finished:
		network_round_result_key = ""
		network_round_finish_presentation_key = ""
		network_round_finish_presentation_active = false
		_reset_network_round_countdown()
		round_results_title.text = tr("RESULTS_ROUND")
		round_results_panel.visible = false
		round_results_label.text = ""
		next_round_button.visible = false
		return

	var result_key := _get_network_round_result_key(snapshot, round_data)
	if network_round_result_key == result_key:
		var full_game_complete := _is_network_full_game_complete(snapshot)
		round_results_title.text = tr("RESULTS_GAME") if full_game_complete else tr("RESULTS_ROUND")
		round_results_panel.visible = true
		round_results_label.text = _get_network_table_result_bbcode(snapshot)
		_fit_round_results_panel(_get_network_table_result_text(snapshot))
		_sync_network_round_countdown(snapshot, result_key)
		_refresh_network_main_next_round_button()
		return

	round_results_panel.visible = false
	next_round_button.visible = false
	if not network_round_finish_presentation_active:
		network_round_finish_presentation_active = true
		network_round_finish_presentation_key = result_key
		call_deferred("_present_network_round_finish", result_key, int(snapshot.get("last_trick_winner_index", -1)), int(snapshot.get("recipient_player_index", 0)))


func _get_network_round_result_key(snapshot: Dictionary, round_data: Dictionary) -> String:
	return "%d:%d" % [int(round_data.get("number", 0)), int(snapshot.get("revision", -1))]


func _present_network_round_finish(result_key: String, winner_player_index: int, viewer_index: int) -> void:
	await get_tree().process_frame
	while network_card_play_presentation_active:
		await get_tree().process_frame
	if not _is_network_round_result_key_current(result_key):
		network_round_finish_presentation_active = false
		return

	var relative_winner_index: int = _network_slot_for_player(winner_player_index, viewer_index, _get_network_main_snapshot())
	if winner_player_index >= 0:
		_set_trick_winner_highlight(relative_winner_index, true)
		var snapshot := _get_network_main_snapshot()
		var players_by_index := _get_network_players_by_index(snapshot)
		var winner_data: Dictionary = players_by_index.get(winner_player_index, {})
		action_label.text = "Взятку забирает %s." % str(winner_data.get("display_name", "игрок"))
		if _did_network_joker_win_last_trick(snapshot, winner_player_index):
			_show_joker_celebration(relative_winner_index)
		await get_tree().create_timer(TRICK_WINNER_HOLD_DURATION).timeout
		if not _is_network_round_result_key_current(result_key):
			network_round_finish_presentation_active = false
			return
		_set_trick_winner_highlight(relative_winner_index, false)
		_play_sound(SoundEffect.TRICK)
		await _animate_network_trick_collection(relative_winner_index)

	if not _is_network_round_result_key_current(result_key):
		network_round_finish_presentation_active = false
		return
	network_round_result_key = result_key
	network_round_finish_presentation_key = ""
	network_round_finish_presentation_active = false
	_refresh_network_main_table()


func _is_network_round_result_key_current(result_key: String) -> bool:
	if not _is_steam_p2p_main_table_active():
		return false
	var snapshot := _get_network_main_snapshot()
	var round_data: Dictionary = snapshot.get("round", {})
	return (
		int(round_data.get("state", Round.State.SETUP)) == Round.State.FINISHED
		and _get_network_round_result_key(snapshot, round_data) == result_key
	)


func _animate_network_trick_collection(relative_winner_index: int) -> void:
	if relative_winner_index < 0 or relative_winner_index >= avatar_badges.size():
		return

	var card_size := Vector2(108.0, 132.0)
	var destination_rect: Rect2 = avatar_badges[relative_winner_index].get_global_rect()
	var destination_position := destination_rect.get_center() - card_size * 0.5
	var tween: Tween = create_tween()
	var has_visible_cards := false
	tween.set_parallel(true)

	for player_index in trick_card_views.size():
		var card_view: CardView = trick_card_views[player_index]
		if not card_view.visible:
			continue
		has_visible_cards = true
		card_view.pivot_offset = card_view.size * 0.5
		var stack_offset := Vector2(float(player_index * 3), float(player_index * 2))
		tween.tween_property(card_view, "global_position", destination_position + stack_offset, TRICK_COLLECTION_DURATION).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tween.tween_property(card_view, "rotation", deg_to_rad(float(player_index - relative_winner_index) * 4.0), TRICK_COLLECTION_DURATION)
		tween.tween_property(card_view, "scale", Vector2(0.36, 0.36), TRICK_COLLECTION_DURATION)
		tween.tween_property(card_view, "modulate", Color(1.0, 1.0, 1.0, 0.0), TRICK_COLLECTION_DURATION)

	if has_visible_cards:
		await tween.finished

	for card_view in trick_card_views:
		card_view.visible = false
		card_view.rotation = 0.0
		card_view.scale = Vector2.ONE
		card_view.modulate = Color.WHITE


func _refresh_network_main_next_round_button() -> void:
	var network_match = _get_active_network_match()
	var can_start_next: bool = (
		network_match != null
		and network_match.is_host()
		and network_match.has_method(&"can_start_next_scheduled_round")
		and bool(network_match.call(&"can_start_next_scheduled_round"))
	)
	next_round_button.visible = can_start_next
	next_round_button.disabled = not can_start_next
	next_round_button.text = tr("NEXT_ROUND")


func _sync_network_round_countdown(snapshot: Dictionary, result_key: String) -> void:
	var full_game_complete := _is_network_full_game_complete(snapshot)
	var total_seconds := float(snapshot.get(
		"next_round_auto_start_total_seconds",
		NETWORK_NEXT_ROUND_AUTO_START_SECONDS
	))
	var remaining_seconds := float(snapshot.get("next_round_auto_start_remaining_seconds", 0.0))
	var countdown_available := (
		not full_game_complete
		and total_seconds > 0.0
		and remaining_seconds > 0.0
	)
	if not countdown_available:
		_reset_network_round_countdown()
		return

	network_round_countdown_result_key = result_key
	network_round_countdown_remaining_seconds = clampf(remaining_seconds, 0.0, total_seconds)
	network_round_countdown_active = true
	round_results_countdown_border.visible = true
	round_results_countdown_border.set_time_remaining(
		network_round_countdown_remaining_seconds,
		total_seconds,
		tr("NEXT_ROUND_AUTO_START_TOOLTIP")
	)


func _process_network_round_countdown(delta: float) -> void:
	if not network_round_countdown_active or not is_instance_valid(round_results_countdown_border):
		return
	network_round_countdown_remaining_seconds = maxf(
		0.0,
		network_round_countdown_remaining_seconds - maxf(0.0, delta)
	)
	round_results_countdown_border.set_time_remaining(
		network_round_countdown_remaining_seconds,
		NETWORK_NEXT_ROUND_AUTO_START_SECONDS,
		tr("NEXT_ROUND_AUTO_START_TOOLTIP")
	)
	if network_round_countdown_remaining_seconds > 0.0:
		return

	network_round_countdown_active = false
	if (
		not _is_steam_p2p_main_table_active()
		and game.current_round.state == Round.State.FINISHED
		and not _is_full_game_complete()
		and _can_start_next_round()
	):
		call_deferred("_on_next_round_pressed")


func _reset_network_round_countdown() -> void:
	network_round_countdown_result_key = ""
	network_round_countdown_remaining_seconds = 0.0
	network_round_countdown_active = false
	if is_instance_valid(round_results_countdown_border):
		round_results_countdown_border.visible = false


func _refresh_network_main_markers(snapshot: Dictionary, round_data: Dictionary, viewer_index: int) -> void:
	var state: int = int(round_data.get("state", Round.State.SETUP))
	var dealer_index: int = int(snapshot.get("dealer_index", -1))
	dealer_marker.visible = dealer_index >= 0 and state != Round.State.SETUP
	if dealer_marker.visible:
		var slot := _network_slot_for_player(dealer_index, viewer_index, snapshot)
		dealer_marker.visible = slot >= 0
		if slot >= 0:
			_place_table_marker(dealer_marker, slot, true)
			_place_network_slot(dealer_marker, slot, snapshot, "dealer")

	var lead_player_index: int = int(round_data.get("lead_player_index", -1))
	lead_marker.visible = lead_player_index >= 0 and state == Round.State.PLAYING
	if lead_marker.visible:
		var slot := _network_slot_for_player(lead_player_index, viewer_index, snapshot)
		lead_marker.visible = slot >= 0
		if slot >= 0:
			_place_table_marker(lead_marker, slot, false)
			_place_network_slot(lead_marker, slot, snapshot, "lead")


func _refresh_network_main_score_sheet(snapshot: Dictionary, round_data: Dictionary) -> void:
	score_sheet_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO if _network_seat_count(snapshot) >= 5 else ScrollContainer.SCROLL_MODE_DISABLED
	score_sheet_toggle_button.text = _get_score_sheet_button_text()
	score_sheet_toggle_button.disabled = false
	score_sheet_panel.visible = is_score_sheet_visible
	if is_instance_valid(score_sheet_backdrop):
		score_sheet_backdrop.visible = is_score_sheet_visible
	if is_instance_valid(score_sheet_close_button):
		score_sheet_close_button.visible = is_score_sheet_visible
		score_sheet_close_button.disabled = false
	final_results_label.visible = false
	if not is_score_sheet_visible:
		return

	_clear_children(score_sheet_grid)
	score_sheet_grid.columns = 1
	var completed_rounds: Dictionary = {}
	var completed_rounds_data: Array = snapshot.get("completed_rounds", [])
	for completed_round_variant in completed_rounds_data:
		if completed_round_variant is Dictionary:
			var completed_round: Dictionary = completed_round_variant
			completed_rounds[int(completed_round.get("round_number", 0))] = completed_round

	var match_mode := str(snapshot.get("match_mode", FourPlayerSchedule.CLASSIC))
	var total_rounds := _network_round_count(match_mode)
	score_sheet_title.text = tr("SCORE_SHEET_NETWORK_TITLE") % [completed_rounds.size(), total_rounds]
	var header_row := _create_score_sheet_row()
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_NUMBER"), true, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_MODE"), true, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_CARDS"), true, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_TRUMP"), true, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH)
	var players_by_index: Dictionary = _get_network_players_by_index(snapshot)
	for player_index in range(_network_seat_count(snapshot)):
		var player_data: Dictionary = players_by_index.get(player_index, {})
		_add_score_sheet_player_header(header_row, player_index, str(player_data.get("display_name", tr("SCORE_SHEET_PLAYER") % (player_index + 1))))
	score_sheet_grid.add_child(header_row)

	var current_round_number := int(round_data.get("number", 0))
	for round_number in range(1, total_rounds + 1):
		var round_plan := _get_planned_round(round_number, match_mode)
		var has_completed_round := completed_rounds.has(round_number)
		var is_current_round := round_number == current_round_number and not has_completed_round
		var is_future_round := round_number > current_round_number
		var trump_name := str(round_plan.get("trump_name", "—"))

		if has_completed_round:
			var completed_round: Dictionary = completed_rounds[round_number]
			trump_name = _localize_score_sheet_trump_name(str(completed_round.get("trump_name", trump_name)))
		elif is_current_round:
			var trump_card: Card = _create_network_table_card(snapshot.get("trump_card", {}))
			if trump_card != null:
				trump_name = tr("TRUMP_NONE_NAME") if trump_card.is_joker else _get_suit_symbol(trump_card.suit)
			else:
				trump_name = _get_localized_trump_name(int(round_data.get("trump", Round.TrumpSuit.RANDOM)))

		var row := _create_score_sheet_row()
		_add_score_sheet_cell(row, str(round_number), false, is_current_round, is_future_round, SCORE_SHEET_NUMBER_COLUMN_WIDTH)
		_add_score_sheet_cell(row, str(round_plan.get("label", tr("SCORE_SHEET_ROUND_FALLBACK") % round_number)), false, is_current_round, is_future_round, SCORE_SHEET_MODE_COLUMN_WIDTH)
		_add_score_sheet_cell(row, str(int(round_plan.get("cards_per_player", 0))), false, is_current_round, is_future_round, SCORE_SHEET_CARDS_COLUMN_WIDTH)
		_add_score_sheet_cell(row, trump_name, false, is_current_round, is_future_round, SCORE_SHEET_TRUMP_COLUMN_WIDTH)

		for player_index in range(_network_seat_count(snapshot)):
			var result_cells := PackedStringArray(["—", "—", "—"])
			if has_completed_round:
				var completed_round: Dictionary = completed_rounds[round_number]
				var player_results: Array = completed_round.get("players", [])
				if player_index < player_results.size() and player_results[player_index] is Dictionary:
					var player_result: Dictionary = player_results[player_index]
					var bid_text := str(player_result.get("bid", "—")) if bool(completed_round.get("uses_bids", true)) else "—"
					result_cells = PackedStringArray([
						bid_text,
						str(int(player_result.get("tricks_taken", 0))),
						_format_score(int(player_result.get("round_score", 0)))
					])
			elif is_current_round:
				var player_data: Dictionary = players_by_index.get(player_index, {})
				var bid_value := int(player_data.get("bid", -1))
				var bid_text := str(bid_value) if bool(round_plan.get("uses_bids", true)) and bid_value >= 0 else "—"
				result_cells = PackedStringArray([bid_text, str(int(player_data.get("tricks_taken", 0))), "…"])

			_add_score_sheet_player_group(row, player_index, result_cells, is_current_round, is_future_round)

		score_sheet_grid.add_child(row)

	var total_row := _create_score_sheet_row()
	_add_score_sheet_cell(total_row, tr("SCORE_SHEET_TOTAL"), false, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH, true)
	for player_index in range(_network_seat_count(snapshot)):
		var player_data: Dictionary = players_by_index.get(player_index, {})
		_add_score_sheet_player_group(
			total_row,
			player_index,
			PackedStringArray(["", "", tr("SCORE_SHEET_SCORE_TOTAL") % int(player_data.get("total_score", 0))]),
			false,
			false,
			true
		)
	score_sheet_grid.add_child(total_row)

	if _is_network_team_match(snapshot):
		var team_row := _create_score_sheet_row()
		_add_score_sheet_cell(team_row, tr("TEAM_SCORE_SHEET_ROW"), false, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH, true)
		for player_index in range(_network_seat_count(snapshot)):
			var team_id := _get_network_player_team_id(snapshot, player_index)
			_add_score_sheet_player_group(
				team_row,
				player_index,
				PackedStringArray([_get_network_team_name(snapshot, team_id), "", tr("SCORE_SHEET_SCORE_TOTAL") % _get_network_team_score(snapshot, team_id)]),
				false,
				false,
				true
			)
		score_sheet_grid.add_child(team_row)


func _on_close_loopback_network_test_pressed() -> void:
	_reset_loopback_network_joker_selection()
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	loopback_network_test.stop()
	_build_main_menu_content()


func _refresh_loopback_network_status() -> void:
	if is_instance_valid(loopback_network_status_label) and loopback_network_test != null:
		loopback_network_status_label.text = loopback_network_test.status_text
	if is_instance_valid(loopback_network_private_hand_label) and loopback_network_test != null:
		loopback_network_private_hand_label.text = loopback_network_test.get_client_private_hand_text()
	if is_instance_valid(loopback_network_start_round_button) and loopback_network_test != null:
		loopback_network_start_round_button.disabled = not loopback_network_test.can_start_test_round()
	if is_instance_valid(loopback_network_start_joker_round_button) and loopback_network_test != null:
		loopback_network_start_joker_round_button.disabled = not loopback_network_test.can_start_test_round()
	if is_instance_valid(loopback_network_start_response_joker_round_button) and loopback_network_test != null:
		loopback_network_start_response_joker_round_button.disabled = not loopback_network_test.can_start_test_round()
	_refresh_loopback_network_action_controls()
	if not loopback_network_is_technical_presentation and _should_open_network_table_automatically():
		if is_instance_valid(network_table_view) and not network_table_view.visible:
			menu_overlay.visible = false
			network_table_view.visible = true
	if is_instance_valid(network_table_view) and network_table_view.visible:
		_refresh_network_table_view()


func _should_open_network_table_automatically() -> bool:
	var network_match = _get_active_network_match()
	if network_match == null or not network_match.is_running():
		return false
	var snapshot: Dictionary = network_match.get_test_table_snapshot()
	if snapshot.is_empty():
		return false
	var round_data: Dictionary = snapshot.get("round", {})
	return int(round_data.get("state", Round.State.SETUP)) != Round.State.SETUP


func _on_open_network_table_pressed() -> void:
	var network_match = _get_active_network_match()
	if network_match == null or not network_match.is_running():
		return
	_reset_loopback_network_joker_selection()
	menu_overlay.visible = false
	steam_p2p_main_table_presentation = false
	remote_enet_main_table_presentation = network_match == remote_enet_match and mobile_table_layout
	if remote_enet_main_table_presentation:
		network_visual_round_number = -1
		var resumed_round: Dictionary = _get_network_main_snapshot().get("round", {})
		last_announced_round_type = int(resumed_round.get("round_type", -1))
		last_announced_round_number = int(resumed_round.get("number", -1))
		network_table_view.visible = false
		remote_enet_match.request_room_resync()
		_refresh_network_main_table()
		return
	network_table_view.visible = true
	if network_match == remote_enet_match:
		remote_enet_match.request_room_resync()
	_refresh_network_table_view()


func _on_close_network_table_pressed() -> void:
	_reset_loopback_network_joker_selection()
	first_turn_roll_panel.visible = false
	steam_p2p_main_table_presentation = false
	remote_enet_main_table_presentation = false
	if is_instance_valid(network_table_view):
		network_table_view.visible = false
	if remote_enet_table_presentation:
		is_pause_menu_open = false
		_show_remote_enet_lobby()
	elif _is_steam_p2p_table_active():
		steam_p2p_table_presentation = false
		is_pause_menu_open = false
		_show_steam_lobby_menu()
	else:
		_show_loopback_network_lobby()


func _create_network_table_view() -> void:
	network_table_view = Control.new()
	network_table_view.name = "LoopbackNetworkTableView"
	network_table_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	network_table_view.mouse_filter = Control.MOUSE_FILTER_STOP
	network_table_view.z_index = 95
	network_table_view.visible = false
	add_child(network_table_view)

	network_table_backdrop = ColorRect.new()
	network_table_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	network_table_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	network_table_view.add_child(network_table_backdrop)

	network_table_surface = Panel.new()
	network_table_surface.mouse_filter = Control.MOUSE_FILTER_IGNORE
	network_table_surface.add_theme_stylebox_override(
		"panel",
		_create_flat_style(_get_felt_color().darkened(0.12), _get_table_rim_color().lightened(0.24), 8, 250, 10)
	)
	_set_control_layout(network_table_surface, 0.5, 0.5, 0.5, 0.5, -690.0, -335.0, 690.0, 330.0)
	network_table_view.add_child(network_table_surface)
	_apply_table_theme()

	var history_panel := PanelContainer.new()
	history_panel.add_theme_stylebox_override("panel", _create_flat_style(Color(0.965, 0.95, 0.89, 0.98), Color(0.45, 0.31, 0.12, 0.9), 2, 8, 3))
	history_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(history_panel, 0.0, 0.0, 0.0, 0.0, 20.0, 72.0, 298.0, 255.0)
	network_table_view.add_child(history_panel)
	network_table_history_label = RichTextLabel.new()
	network_table_history_label.bbcode_enabled = true
	network_table_history_label.fit_content = true
	network_table_history_label.scroll_active = false
	network_table_history_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	network_table_history_label.add_theme_font_size_override("normal_font_size", 14)
	network_table_history_label.add_theme_color_override("default_color", Color(0.08, 0.09, 0.075, 1.0))
	network_table_history_label.add_theme_color_override("font_color", Color(0.08, 0.09, 0.075, 1.0))
	network_table_history_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	network_table_history_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	history_panel.add_child(network_table_history_label)

	network_table_title_label = Label.new()
	network_table_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_table_title_label.add_theme_font_size_override("font_size", 24)
	network_table_title_label.add_theme_color_override("font_color", Color(1.0, 0.84, 0.38, 1.0))
	_set_control_layout(network_table_title_label, 0.5, 0.0, 0.5, 0.0, -330.0, 20.0, 330.0, 54.0)
	network_table_view.add_child(network_table_title_label)

	network_table_round_label = Label.new()
	network_table_round_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_table_round_label.add_theme_font_size_override("font_size", 17)
	network_table_round_label.add_theme_color_override("font_color", Color(0.76, 0.9, 0.78, 1.0))
	_set_control_layout(network_table_round_label, 0.5, 0.0, 0.5, 0.0, -420.0, 58.0, 420.0, 84.0)
	network_table_view.add_child(network_table_round_label)

	network_table_info_panel = PanelContainer.new()
	network_table_info_panel.add_theme_stylebox_override("panel", _create_flat_style(Color(0.008, 0.035, 0.018, 0.94), Color(0.57, 0.4, 0.11, 0.9), 1, 9, 3))
	network_table_info_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(network_table_info_panel, 1.0, 1.0, 1.0, 1.0, -430.0, -300.0, -44.0, -158.0)
	network_table_view.add_child(network_table_info_panel)
	network_table_info_label = Label.new()
	network_table_info_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_table_info_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	network_table_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	network_table_info_label.add_theme_font_size_override("font_size", 15)
	network_table_info_label.add_theme_color_override("font_color", Color(0.78, 0.86, 0.78, 1.0))
	network_table_info_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	network_table_info_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	network_table_info_panel.add_child(network_table_info_label)

	network_table_deck_label = Label.new()
	network_table_deck_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	network_table_deck_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	network_table_deck_label.add_theme_font_size_override("font_size", 15)
	network_table_deck_label.add_theme_color_override("font_color", Color(0.88, 0.9, 0.8, 1.0))
	_set_control_layout(network_table_deck_label, 1.0, 0.0, 1.0, 0.0, -420.0, 198.0, -42.0, 244.0)
	network_table_view.add_child(network_table_deck_label)
	_create_network_table_deck_visual()

	network_table_close_button = Button.new()
	network_table_close_button.custom_minimum_size = Vector2(185.0, 38.0)
	_apply_table_action_button_style(network_table_close_button)
	network_table_close_button.pressed.connect(_on_close_network_table_pressed)
	_set_control_layout(network_table_close_button, 1.0, 0.0, 1.0, 0.0, -230.0, 25.0, -34.0, 63.0)
	network_table_view.add_child(network_table_close_button)

	network_table_trick_label = Label.new()
	network_table_trick_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_table_trick_label.add_theme_font_size_override("font_size", 18)
	network_table_trick_label.add_theme_color_override("font_color", Color(0.85, 0.92, 0.84, 1.0))
	_set_control_layout(network_table_trick_label, 0.5, 0.5, 0.5, 0.5, -260.0, -168.0, 260.0, -140.0)
	network_table_view.add_child(network_table_trick_label)

	network_table_joker_label = Label.new()
	network_table_joker_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	network_table_joker_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	network_table_joker_label.add_theme_font_size_override("font_size", 15)
	network_table_joker_label.add_theme_color_override("font_color", Color(1.0, 0.84, 0.38, 1.0))
	_set_control_layout(network_table_joker_label, 0.5, 0.5, 0.5, 0.5, -330.0, -138.0, 330.0, -104.0)
	network_table_view.add_child(network_table_joker_label)

	network_table_trick_layer = Control.new()
	network_table_trick_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	network_table_trick_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	network_table_view.add_child(network_table_trick_layer)

	_create_network_table_player_widgets()

	network_table_action_panel = PanelContainer.new()
	network_table_action_panel.add_theme_stylebox_override("panel", _create_flat_style(Color(0.008, 0.035, 0.018, 0.92), Color(0.56, 0.39, 0.1, 0.82), 1, 8, 3))
	network_table_action_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	network_table_action_panel.z_index = 20
	network_table_view.add_child(network_table_action_panel)

	network_table_action_controls = VBoxContainer.new()
	network_table_action_controls.add_theme_constant_override("separation", 6)
	network_table_action_panel.add_child(network_table_action_controls)

	network_table_hand_container = HBoxContainer.new()
	network_table_hand_container.alignment = BoxContainer.ALIGNMENT_CENTER
	network_table_hand_container.add_theme_constant_override("separation", 12)
	_set_control_layout(network_table_hand_container, 0.5, 1.0, 0.5, 1.0, -500.0, -165.0, 500.0, -28.0)
	network_table_view.add_child(network_table_hand_container)


func _create_network_table_deck_visual() -> void:
	network_table_deck_visual = Control.new()
	network_table_deck_visual.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(network_table_deck_visual, 1.0, 0.0, 1.0, 0.0, -350.0, 106.0, -132.0, 196.0)
	network_table_view.add_child(network_table_deck_visual)

	for card_index in range(3):
		var card_back := PanelContainer.new()
		card_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card_back.position = Vector2(float(card_index * 13), 9.0)
		card_back.size = Vector2(60.0, 82.0)
		card_back.add_theme_stylebox_override("panel", card_back_style)
		if not _add_card_back_artwork(card_back):
			var ornament := Label.new()
			ornament.text = "✦"
			ornament.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			ornament.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			ornament.add_theme_font_size_override("font_size", 24)
			ornament.add_theme_color_override("font_color", Color(0.94, 0.73, 0.22, 1.0))
			ornament.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			card_back.add_child(ornament)
		network_table_deck_visual.add_child(card_back)
		network_table_deck_back_panels.append(card_back)

	network_table_trump_card_view = CardView.new()
	network_table_trump_card_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	network_table_trump_card_view.set_card_size(Vector2(68.0, 96.0))
	network_table_trump_card_view.position = Vector2(56.0, 0.0)
	network_table_deck_visual.add_child(network_table_trump_card_view)


func _create_network_table_player_widgets() -> void:
	for player_index in PLAYER_NAMES.size():
		var panel := PanelContainer.new()
		panel.add_theme_stylebox_override("panel", player_panel_style)
		panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
		network_table_view.add_child(panel)
		network_table_player_panels.append(panel)

		var content := VBoxContainer.new()
		content.alignment = BoxContainer.ALIGNMENT_CENTER
		content.add_theme_constant_override("separation", 1)
		panel.add_child(content)

		var name_label := Label.new()
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_font_size_override("font_size", 19)
		content.add_child(name_label)
		network_table_player_name_labels.append(name_label)

		var stats_label := RichTextLabel.new()
		stats_label.bbcode_enabled = true
		stats_label.fit_content = true
		stats_label.scroll_active = false
		stats_label.autowrap_mode = TextServer.AUTOWRAP_OFF
		stats_label.custom_minimum_size = Vector2(0.0, 38.0 if mobile_table_layout else 32.0)
		stats_label.add_theme_font_size_override("normal_font_size", 19 if mobile_table_layout else 17)
		stats_label.add_theme_color_override("font_color", Color(0.83, 0.89, 0.82, 1.0))
		content.add_child(stats_label)
		network_table_player_stats_labels.append(stats_label)

		var score_label := Label.new()
		score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		score_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		score_label.add_theme_font_size_override("font_size", 18)
		content.add_child(score_label)
		network_table_player_score_labels.append(score_label)

		var avatar_panel := PanelContainer.new()
		avatar_panel.add_theme_stylebox_override("panel", avatar_badge_style)
		avatar_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
		network_table_view.add_child(avatar_panel)
		network_table_avatar_panels.append(avatar_panel)

		var avatar_image := TextureRect.new()
		avatar_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		avatar_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		avatar_image.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		avatar_image.mouse_filter = Control.MOUSE_FILTER_IGNORE
		avatar_panel.add_child(avatar_image)
		network_table_avatar_images.append(avatar_image)

		var avatar_symbol := Label.new()
		avatar_symbol.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		avatar_symbol.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		avatar_symbol.add_theme_font_size_override("font_size", 30)
		avatar_symbol.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		avatar_symbol.mouse_filter = Control.MOUSE_FILTER_IGNORE
		avatar_panel.add_child(avatar_symbol)
		network_table_avatar_symbols.append(avatar_symbol)


func _place_network_table_player_widgets(player_index: int, relative_slot: int) -> void:
	var panel: PanelContainer = network_table_player_panels[player_index]
	var avatar: PanelContainer = network_table_avatar_panels[player_index]
	match relative_slot:
		0:
			_set_control_layout(panel, 0.5, 0.5, 0.5, 0.5, -150.0, 240.0, 150.0, 340.0)
			_set_control_layout(avatar, 0.5, 0.5, 0.5, 0.5, -260.0, 238.0, -170.0, 328.0)
		1:
			_set_control_layout(panel, 0.5, 0.5, 0.5, 0.5, -640.0, -46.0, -340.0, 54.0)
			_set_control_layout(avatar, 0.5, 0.5, 0.5, 0.5, -750.0, -48.0, -660.0, 42.0)
		2:
			_set_control_layout(panel, 0.5, 0.5, 0.5, 0.5, -150.0, -346.0, 150.0, -246.0)
			_set_control_layout(avatar, 0.5, 0.5, 0.5, 0.5, -260.0, -348.0, -170.0, -258.0)
		3:
			_set_control_layout(panel, 0.5, 0.5, 0.5, 0.5, 340.0, -46.0, 640.0, 54.0)
			_set_control_layout(avatar, 0.5, 0.5, 0.5, 0.5, 660.0, -48.0, 750.0, 42.0)


func _refresh_network_table_view() -> void:
	var network_match = _get_active_network_match()
	if not is_instance_valid(network_table_view) or network_match == null:
		return

	if remote_enet_table_presentation and remote_enet_match != null and remote_enet_match.is_running():
		network_table_title_label.text = tr("Project Joker · интернет-партия")
		network_table_close_button.text = tr("Вернуться в интернет-комнату")
		network_table_close_button.tooltip_text = tr("Вернуться к игрокам интернет-комнаты")
	elif _is_steam_p2p_table_active():
		network_table_title_label.text = "Steam P2P · сетевая партия"
		network_table_close_button.text = tr("Вернуться в Steam-комнату")
		network_table_close_button.tooltip_text = tr("Вернуться в Steam-комнату")
	else:
		network_table_title_label.text = "Сетевой стол · локальный ENet-тест" if loopback_network_is_technical_presentation else "Сетевая партия"
		network_table_close_button.text = "Вернуться к тесту" if loopback_network_is_technical_presentation else "Вернуться в комнату"
		network_table_close_button.tooltip_text = "Вернуться к техническому окну локальной сети" if loopback_network_is_technical_presentation else "Вернуться в комнату"
	if network_match.is_first_turn_roll_active():
		_refresh_first_turn_roll_panel(network_match.get_first_turn_roll_state(), network_match.lobby_seats)
	else:
		first_turn_roll_panel.visible = false
	var snapshot: Dictionary = network_match.get_test_table_snapshot()
	if snapshot.is_empty():
		network_table_round_label.text = "Ожидание безопасного снимка стола"
		network_table_info_label.text = "Подключение к хосту… после запуска раздачи здесь появятся публичный стол и только твоя рука."
		network_table_info_panel.visible = false
		network_table_history_label.text = "Сетевая история\n\nПодключение к хосту…\n\nПосле старта здесь появятся только общедоступные события раздачи."
		network_table_deck_label.text = ""
		_refresh_network_table_deck_visual({})
		network_table_trick_label.text = "Стол ещё не создан"
		network_table_joker_label.text = ""
		_clear_network_table_trick_cards()
		_refresh_network_table_hand([])
		_refresh_network_table_action_controls({})
		return

	var round_data: Dictionary = snapshot.get("round", {})
	var active_trick: Dictionary = snapshot.get("active_trick", {})
	var viewer_index: int = network_match.get_test_table_viewer_index()
	var active_player_index := _get_network_table_active_player_index(round_data, active_trick)
	_refresh_network_table_header(snapshot, round_data, active_trick, active_player_index)
	_refresh_network_table_history(snapshot, round_data, active_trick, active_player_index)
	_refresh_network_table_players(snapshot, viewer_index, active_player_index)
	_refresh_network_table_trick(snapshot, viewer_index, active_trick)
	var private_hand: Array = snapshot.get("private_hand", [])
	_refresh_network_table_hand(private_hand)
	_refresh_network_table_action_controls(snapshot)


func _refresh_network_table_header(snapshot: Dictionary, round_data: Dictionary, active_trick: Dictionary, active_player_index: int) -> void:
	var round_number: int = int(round_data.get("number", 0))
	var cards_per_player: int = int(round_data.get("cards_per_player", 0))
	var state: int = int(round_data.get("state", -1))
	var phase_text := "Ожидание"
	if state == Round.State.BIDDING:
		phase_text = "заказ взяток"
	elif state == Round.State.PLAYING:
		phase_text = "розыгрыш взяток"
	elif state == Round.State.FINISHED:
		phase_text = "раздача завершена"
	var round_type_text := "Обычная"
	match int(round_data.get("round_type", Round.RoundType.NORMAL)):
		Round.RoundType.DARK:
			round_type_text = "Тёмная"
		Round.RoundType.MISERE:
			round_type_text = "Мизер"
		Round.RoundType.GOLDEN:
			round_type_text = "Золотая"
		Round.RoundType.NO_TRUMP:
			round_type_text = "Бескозырная"
	var cards_text := "карта" if cards_per_player == 1 else "карты" if cards_per_player >= 2 and cards_per_player <= 4 else "карт"
	var technical_prefix := "Тестовая " if loopback_network_is_technical_presentation and not _is_steam_p2p_table_active() else ""
	network_table_round_label.text = "%s%s раздача %d · %d %s · %s" % [technical_prefix, round_type_text, round_number, cards_per_player, cards_text, phase_text]

	var trump_data: Dictionary = snapshot.get("trump_card", {})
	var trump_card: Card = _create_network_table_card(trump_data)
	_refresh_network_table_deck_visual(trump_data)
	if trump_card == null:
		var scheduled_trump := int(round_data.get("trump", Round.TrumpSuit.RANDOM))
		network_table_deck_label.text = (
			"Колода ещё не открыта"
			if scheduled_trump == Round.TrumpSuit.RANDOM
			else "Без козыря"
			if scheduled_trump == Round.TrumpSuit.NONE
			else "Козырь по расписанию: %s" % _get_trump_name_from_suit(scheduled_trump)
		)
	elif trump_card.is_joker:
		network_table_deck_label.text = "Открытый Джокер · без козыря\nВ колоде: %d" % int(snapshot.get("cards_left_in_deck", 0))
	else:
		network_table_deck_label.text = "Открытый козырь: %s\nВ колоде: %d" % [trump_card.get_card_name(), int(snapshot.get("cards_left_in_deck", 0))]

	if state == Round.State.FINISHED:
		network_table_info_label.text = _get_network_table_result_text(snapshot, true)
		network_table_info_panel.visible = true
	elif active_player_index >= 0:
		network_table_info_panel.visible = false
		network_table_info_label.text = "Сейчас действует место %d." % [active_player_index + 1]
	else:
		network_table_info_panel.visible = false
		network_table_info_label.text = "Ожидание следующего действия хоста."

	var joker_text := _get_network_table_joker_text(active_trick)
	network_table_joker_label.text = joker_text


func _refresh_network_table_deck_visual(trump_data: Dictionary) -> void:
	if not is_instance_valid(network_table_deck_visual) or not is_instance_valid(network_table_trump_card_view):
		return
	var trump_card: Card = _create_network_table_card(trump_data)
	var has_open_trump := trump_card != null
	network_table_deck_visual.visible = has_open_trump
	network_table_trump_card_view.visible = has_open_trump
	for card_back in network_table_deck_back_panels:
		card_back.visible = has_open_trump
	if has_open_trump:
		network_table_trump_card_view.set_card(trump_card)


func _refresh_network_table_history(snapshot: Dictionary, round_data: Dictionary, active_trick: Dictionary, active_player_index: int) -> void:
	if not is_instance_valid(network_table_history_label):
		return
	var history_lines: PackedStringArray = ["Сетевая история"]
	var round_number: int = int(round_data.get("number", 0))
	var cards_per_player: int = int(round_data.get("cards_per_player", 0))
	if round_number > 0:
		history_lines.append("Раздача %d · по %d %s" % [round_number, cards_per_player, "карте" if cards_per_player == 1 else "карт"])
	var trump_card: Card = _create_network_table_card(snapshot.get("trump_card", {}))
	if trump_card != null:
		history_lines.append("Козырь: %s" % ("без козыря" if trump_card.is_joker else trump_card.get_card_name()))

	var state: int = int(round_data.get("state", -1))
	if state == Round.State.BIDDING:
		history_lines.append("Заказы: %d из %d" % [int(round_data.get("bids_made", 0)), PLAYER_NAMES.size()])
	elif state == Round.State.PLAYING:
		history_lines.append("Взятка %d" % (int(round_data.get("tricks_played", 0)) + 1))
	elif state == Round.State.FINISHED:
		history_lines.append("Раздача завершена")

	var players_by_index: Dictionary = {}
	for player_data_variant in snapshot.get("players", []):
		if player_data_variant is Dictionary:
			var player_data: Dictionary = player_data_variant
			players_by_index[int(player_data.get("player_index", -1))] = str(player_data.get("display_name", "Игрок"))
	if active_player_index >= 0 and active_player_index in players_by_index:
		history_lines.append("Действует: %s" % str(players_by_index[active_player_index]))
	var last_winner_index: int = int(snapshot.get("last_trick_winner_index", -1))
	if last_winner_index >= 0 and last_winner_index in players_by_index:
		history_lines.append("Последняя взятка: %s" % str(players_by_index[last_winner_index]))
	if not active_trick.is_empty() and not (active_trick.get("played_cards", []) as Array).is_empty():
		history_lines.append("Карты на столе: %d" % (active_trick.get("played_cards", []) as Array).size())
	network_table_history_label.text = _format_suit_symbols_for_light_ui("\n".join(history_lines))


func _refresh_network_table_players(snapshot: Dictionary, viewer_index: int, active_player_index: int) -> void:
	var players_data: Array = snapshot.get("players", [])
	var players_by_index: Dictionary = {}
	var network_round_data: Dictionary = snapshot.get("round", {})
	var uses_bids := _round_type_uses_bids(int(network_round_data.get("round_type", Round.RoundType.NORMAL)))
	for player_data_variant in players_data:
		if not (player_data_variant is Dictionary):
			continue
		var player_data: Dictionary = player_data_variant
		players_by_index[int(player_data.get("player_index", -1))] = player_data

	for player_index in PLAYER_NAMES.size():
		var player_data: Dictionary = players_by_index.get(player_index, {})
		var relative_slot: int = (player_index - viewer_index + PLAYER_NAMES.size()) % PLAYER_NAMES.size()
		_place_network_table_player_widgets(player_index, relative_slot)
		var is_current := player_index == active_player_index
		var is_reconnecting := _is_network_player_reconnecting(snapshot, player_index)
		var is_temporary_bot := _is_network_player_temporary_bot(snapshot, player_index)
		network_table_player_panels[player_index].add_theme_stylebox_override("panel", active_player_panel_style if is_current else player_panel_style)
		network_table_player_name_labels[player_index].text = (
			("Переподключается · " if is_reconnecting else "Временный бот · " if is_temporary_bot else "")
			+ str(player_data.get("display_name", "Игрок %d" % (player_index + 1)))
		)
		var bid_value: int = int(player_data.get("bid", -1))
		var bid_text := "—" if bid_value < 0 else str(bid_value)
		if is_reconnecting:
			network_table_player_stats_labels[player_index].text = "[center][color=#ffb34f][b]Переподключается…[/b][/color][/center]"
		elif is_temporary_bot:
			network_table_player_stats_labels[player_index].text = "[center][color=#ffd45c][b]Бот играет до возвращения[/b][/color][/center]"
		else:
			_set_player_stats_label(
				network_table_player_stats_labels[player_index],
				bid_text,
				int(player_data.get("tricks_taken", 0)),
				uses_bids
			)
		var score: int = int(player_data.get("total_score", 0))
		network_table_player_score_labels[player_index].text = "Счёт: %d" % score
		network_table_player_score_labels[player_index].add_theme_color_override("font_color", Color(0.97, 0.84, 0.38, 1.0) if score >= 0 else Color(0.96, 0.42, 0.34, 1.0))

		var avatar_texture: Texture2D = _get_network_player_avatar_texture(player_index)
		network_table_avatar_images[player_index].texture = avatar_texture
		network_table_avatar_images[player_index].visible = avatar_texture != null
		network_table_avatar_symbols[player_index].text = _get_network_player_avatar_symbol(player_index)
		network_table_avatar_symbols[player_index].visible = avatar_texture == null


func _refresh_network_table_trick(snapshot: Dictionary, viewer_index: int, active_trick: Dictionary) -> void:
	_clear_network_table_trick_cards()
	var trick_data: Dictionary = active_trick
	var is_active := not trick_data.is_empty() and not (trick_data.get("played_cards", []) as Array).is_empty()
	if not is_active:
		trick_data = snapshot.get("last_completed_trick", {})
	var played_cards: Array = trick_data.get("played_cards", trick_data.get("cards", []))
	if played_cards.is_empty():
		network_table_trick_label.text = "Взятка ещё не началась"
		return

	network_table_trick_label.text = "Текущая взятка" if is_active else "Последняя взятка"
	var played_by: Array = trick_data.get("played_by", [])
	var winner_index: int = -1 if is_active else int(snapshot.get("last_trick_winner_index", -1))
	for card_index in played_cards.size():
		if card_index >= played_by.size() or not (played_cards[card_index] is Dictionary):
			continue
		var card_data: Dictionary = played_cards[card_index]
		var card: Card = _create_network_table_card(card_data)
		if card == null:
			continue
		var player_index: int = int(played_by[card_index])
		var relative_slot: int = (player_index - viewer_index + PLAYER_NAMES.size()) % PLAYER_NAMES.size()
		var card_view := CardView.new()
		card_view.set_card(card)
		card_view.set_card_size(Vector2(82.0, 118.0))
		card_view.set_table_presentation(relative_slot)
		card_view.set_winner_highlight(player_index == winner_index)
		_place_network_table_trick_card(card_view, relative_slot)
		network_table_trick_layer.add_child(card_view)


func _place_network_table_trick_card(card_view: CardView, relative_slot: int) -> void:
	match relative_slot:
		0:
			_set_control_layout(card_view, 0.5, 0.5, 0.5, 0.5, -42.0, 86.0, 40.0, 204.0)
		1:
			_set_control_layout(card_view, 0.5, 0.5, 0.5, 0.5, -250.0, -6.0, -168.0, 112.0)
		2:
			_set_control_layout(card_view, 0.5, 0.5, 0.5, 0.5, -42.0, -128.0, 40.0, -10.0)
		3:
			_set_control_layout(card_view, 0.5, 0.5, 0.5, 0.5, 168.0, -6.0, 250.0, 112.0)


func _refresh_network_table_hand(private_hand: Array) -> void:
	if not is_instance_valid(network_table_hand_container):
		return
	_clear_children(network_table_hand_container)
	var card_rows: Array[Dictionary] = []
	var has_rule_available_card := false
	for card_index in private_hand.size():
		var card_data_variant: Variant = private_hand[card_index]
		if not (card_data_variant is Dictionary):
			continue
		var card_data: Dictionary = card_data_variant
		var card: Card = _create_network_table_card(card_data)
		if card == null:
			continue
		var card_key: String = str(card_data.get("card_key", ""))
		var rule_available := (
			_can_submit_loopback_test_joker()
			if card.is_joker
			else _is_network_table_card_available(card_key)
		)
		card_rows.append({
			"card": card,
			"card_key": card_key,
			"rule_available": rule_available
		})
		has_rule_available_card = has_rule_available_card or rule_available
	for card_index in card_rows.size():
		var card_row: Dictionary = card_rows[card_index]
		var card: Card = card_row.get("card", null) as Card
		if card == null:
			continue
		var card_view := CardView.new()
		card_view.set_card(card)
		card_view.set_card_size(Vector2(86.0, 124.0))
		card_view.set_hand_presentation(card_index, card_rows.size())
		var card_key: String = str(card_row.get("card_key", ""))
		var interactive: bool = bool(card_row.get("rule_available", false))
		card_view.set_interactive(interactive, not interactive)
		card_view.set_availability_hint(
			has_rule_available_card and interactive,
			has_rule_available_card and not interactive
		)
		if interactive:
			if card.is_joker:
				card_view.card_pressed.connect(_on_network_table_joker_pressed.bind(card_key))
			else:
				card_view.card_pressed.connect(_on_network_table_card_pressed.bind(card_key))
		network_table_hand_container.add_child(card_view)


func _on_network_table_card_pressed(card: Card, card_key: String) -> void:
	if _is_network_table_card_available(card_key):
		_clear_network_premove()
		_on_submit_loopback_test_card_pressed(card_key)
		return
	_handle_network_premove_card_pressed(card, card_key)


func _on_network_table_joker_pressed(card: Card, card_key: String = "") -> void:
	if _can_submit_loopback_test_joker():
		_clear_network_premove()
		_on_open_loopback_test_joker_selection_pressed()
		return
	_handle_network_premove_card_pressed(card, card_key)


func _handle_network_premove_card_pressed(card: Card, card_key: String) -> void:
	if card == null or card_key.is_empty() or not _is_network_table_card_rule_available(card_key, card.is_joker):
		return
	var snapshot := _get_network_main_snapshot()
	var round_data: Dictionary = snapshot.get("round", {})
	var active_trick: Dictionary = snapshot.get("active_trick", {})
	var viewer_index := int(snapshot.get("recipient_player_index", -1))
	var active_player_index := _get_network_table_active_player_index(round_data, active_trick)
	if not _can_prepare_network_premove(snapshot, round_data, active_trick, viewer_index, active_player_index):
		return

	network_premove_round_number = int(round_data.get("number", snapshot.get("round_number", -1)))
	network_premove_tricks_played = int(round_data.get("tricks_played", -1))
	network_premove_card_label = card.get_card_name()
	if network_premove_card_key == card_key:
		_clear_network_premove()
	elif network_premove_candidate_key == card_key:
		network_premove_candidate_key = ""
		network_premove_card_key = card_key
	else:
		network_premove_candidate_key = card_key
		network_premove_card_key = ""
	_refresh_network_main_table()


func _can_prepare_network_premove(
	snapshot: Dictionary,
	round_data: Dictionary,
	active_trick: Dictionary,
	viewer_index: int,
	active_player_index: int
) -> bool:
	if (
		viewer_index < 0
		or active_player_index < 0
		or active_player_index == viewer_index
		or int(round_data.get("state", Round.State.SETUP)) != Round.State.PLAYING
		or active_trick.is_empty()
		or (active_trick.get("played_cards", []) as Array).is_empty()
		or (network_card_play_presentation_active and not mobile_table_layout)
		or network_round_finish_presentation_active
		or loopback_network_joker_selection_open
		or bool((snapshot.get("undo_state", {}) as Dictionary).get("pending", false))
		or not (snapshot.get("reconnecting_player_indices", []) as Array).is_empty()
	):
		return false
	return not (active_trick.get("played_by", []) as Array).has(viewer_index)


func _sync_network_premove_scope(
	snapshot: Dictionary,
	round_data: Dictionary,
	active_trick: Dictionary,
	viewer_index: int,
	active_player_index: int
) -> void:
	if network_premove_candidate_key.is_empty() and network_premove_card_key.is_empty():
		return
	var current_round_number := int(round_data.get("number", snapshot.get("round_number", -1)))
	var current_tricks_played := int(round_data.get("tricks_played", -1))
	var private_hand: Array = snapshot.get("private_hand", [])
	var selected_key := (
		network_premove_card_key
		if not network_premove_card_key.is_empty()
		else network_premove_candidate_key
	)
	var selected_card_still_exists := false
	for card_data_variant in private_hand:
		if (
			card_data_variant is Dictionary
			and str((card_data_variant as Dictionary).get("card_key", "")) == selected_key
		):
			selected_card_still_exists = true
			break
	if (
		current_round_number != network_premove_round_number
		or current_tricks_played != network_premove_tricks_played
		or active_trick.is_empty()
		or not selected_card_still_exists
		or (active_trick.get("played_by", []) as Array).has(viewer_index)
		or bool((snapshot.get("undo_state", {}) as Dictionary).get("pending", false))
	):
		_clear_network_premove()
		return
	if active_player_index == viewer_index and network_premove_card_key.is_empty():
		_clear_network_premove()


func _schedule_network_premove_if_ready(
	snapshot: Dictionary,
	round_data: Dictionary,
	active_trick: Dictionary,
	viewer_index: int,
	active_player_index: int
) -> void:
	if (
		network_premove_card_key.is_empty()
		or network_premove_submission_scheduled
		or active_player_index != viewer_index
		or int(round_data.get("state", Round.State.SETUP)) != Round.State.PLAYING
		or active_trick.is_empty()
	):
		return
	network_premove_submission_scheduled = true
	call_deferred(
		"_execute_network_premove",
		network_premove_card_key,
		network_premove_round_number,
		network_premove_tricks_played
	)


func _execute_network_premove(card_key: String, round_number: int, tricks_played: int) -> void:
	network_premove_submission_scheduled = false
	if (
		card_key.is_empty()
		or card_key != network_premove_card_key
		or round_number != network_premove_round_number
		or tricks_played != network_premove_tricks_played
	):
		return
	var snapshot := _get_network_main_snapshot()
	var round_data: Dictionary = snapshot.get("round", {})
	var active_trick: Dictionary = snapshot.get("active_trick", {})
	var viewer_index := int(snapshot.get("recipient_player_index", -1))
	if (
		int(round_data.get("number", snapshot.get("round_number", -1))) != round_number
		or int(round_data.get("tricks_played", -1)) != tricks_played
		or _get_network_table_active_player_index(round_data, active_trick) != viewer_index
	):
		_clear_network_premove()
		_refresh_network_main_table()
		return

	var selected_card_data: Dictionary = {}
	for card_data_variant in snapshot.get("private_hand", []):
		if (
			card_data_variant is Dictionary
			and str((card_data_variant as Dictionary).get("card_key", "")) == card_key
		):
			selected_card_data = card_data_variant
			break
	var is_joker := bool(selected_card_data.get("is_joker", false))
	if is_joker and _can_submit_loopback_test_joker():
		_clear_network_premove()
		_on_open_loopback_test_joker_selection_pressed()
		return
	if not is_joker and _is_network_table_card_available(card_key):
		_clear_network_premove()
		_on_submit_loopback_test_card_pressed(card_key)
		return
	_clear_network_premove()
	_refresh_network_main_table()


func _clear_network_premove() -> void:
	network_premove_candidate_key = ""
	network_premove_card_key = ""
	network_premove_card_label = ""
	network_premove_round_number = -1
	network_premove_tricks_played = -1
	network_premove_submission_scheduled = false


func _is_network_table_card_available(card_key: String) -> bool:
	var network_match = _get_active_network_match()
	if network_match == null or card_key.is_empty():
		return false
	var available_cards: Array[Dictionary] = []
	if (
		network_match.is_host()
		and network_match.has_method(&"can_submit_host_test_card")
		and bool(network_match.call(&"can_submit_host_test_card"))
	):
		available_cards.assign(network_match.call(&"get_available_host_test_cards"))
	elif (
		network_match.is_client()
		and network_match.has_method(&"can_submit_test_card")
		and bool(network_match.call(&"can_submit_test_card"))
	):
		available_cards.assign(network_match.call(&"get_available_test_cards"))
	for card_data in available_cards:
		if str(card_data.get("card_key", "")) == card_key:
			return true
	return false


func _is_network_table_card_rule_available(card_key: String, is_joker: bool) -> bool:
	var network_match = _get_active_network_match()
	if network_match == null or card_key.is_empty():
		return false
	if is_joker:
		if network_match.is_host() and network_match.has_method(&"is_host_test_joker_rule_available"):
			return bool(network_match.call(&"is_host_test_joker_rule_available"))
		if network_match.is_client() and network_match.has_method(&"is_test_joker_rule_available"):
			return bool(network_match.call(&"is_test_joker_rule_available"))
		return false
	var available_cards: Array[Dictionary] = []
	if network_match.is_host() and network_match.has_method(&"get_available_host_test_cards"):
		available_cards.assign(network_match.call(&"get_available_host_test_cards"))
	elif network_match.is_client() and network_match.has_method(&"get_available_test_cards"):
		available_cards.assign(network_match.call(&"get_available_test_cards"))
	for card_data in available_cards:
		if str(card_data.get("card_key", "")) == card_key:
			return true
	return false


func _refresh_network_table_action_controls(snapshot: Dictionary) -> void:
	if not is_instance_valid(network_table_action_controls):
		return
	_clear_children(network_table_action_controls)
	if snapshot.is_empty():
		network_table_action_panel.visible = false
		return
	var active_network_match = _get_active_network_match()
	if remote_enet_table_presentation and active_network_match != null and active_network_match.is_match_finished():
		network_table_action_panel.visible = true
		_place_network_table_action_panel(false)
		var finished_title := Label.new()
		finished_title.text = tr("Матч завершён")
		finished_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		finished_title.add_theme_font_size_override("font_size", 18)
		finished_title.add_theme_color_override("font_color", Color(0.97, 0.84, 0.48, 1.0))
		network_table_action_controls.add_child(finished_title)
		if active_network_match.is_host():
			network_table_action_controls.add_child(_create_network_table_action_button(tr("Реванш · вернуться в комнату"), _on_remote_return_to_lobby_pressed, true))
		network_table_action_controls.add_child(_create_network_table_action_button(tr("Вернуться в интернет-комнату"), _on_close_network_table_pressed))
		return
	network_table_action_panel.visible = true
	if steam_p2p_match != null and _get_active_network_match() == steam_p2p_match and steam_p2p_match.is_host():
		var reconnecting_players: Array[int] = steam_p2p_match.get_reconnecting_player_indices()
		if not reconnecting_players.is_empty():
			_place_network_table_action_panel(false)
			for player_index in reconnecting_players:
				network_table_action_controls.add_child(_create_network_table_action_button(
					"Место %d → временный бот" % (player_index + 1),
					_on_replace_disconnected_player_with_bot_pressed.bind(player_index),
					true
				))
			return
	if loopback_network_joker_selection_open:
		_place_network_table_action_panel(true)
		_create_network_table_joker_choice_controls()
		return

	_place_network_table_action_panel(false)
	var available_bids: Array[int] = []
	var network_match = _get_active_network_match()
	if (
		network_match != null
		and network_match.is_host()
		and network_match.has_method(&"can_submit_host_test_bid")
		and bool(network_match.call(&"can_submit_host_test_bid"))
	):
		available_bids.assign(network_match.call(&"get_available_host_test_bids"))
	elif (
		network_match != null
		and network_match.is_client()
		and network_match.has_method(&"can_submit_test_bid")
		and bool(network_match.call(&"can_submit_test_bid"))
	):
		available_bids.assign(network_match.call(&"get_available_test_bids"))

	var title := Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 16)
	title.add_theme_color_override("font_color", Color(0.9, 0.94, 0.85, 1.0))
	network_table_action_controls.add_child(title)
	if not available_bids.is_empty():
		title.text = "Твой заказ"
		var bid_row := HBoxContainer.new()
		bid_row.alignment = BoxContainer.ALIGNMENT_CENTER
		bid_row.add_theme_constant_override("separation", 8)
		network_table_action_controls.add_child(bid_row)
		for bid in available_bids:
			var bid_button := _create_network_table_action_button("Заказать %d" % bid, _on_submit_loopback_test_bid_pressed.bind(bid), true)
			bid_row.add_child(bid_button)
		return

	if _is_network_table_card_available_in_any_hand(snapshot) or _can_submit_loopback_test_joker():
		title.text = "Твой ход · выбери доступную карту в руке"
	else:
		network_table_action_panel.visible = false


func _place_network_table_action_panel(is_joker_selection: bool) -> void:
	if is_joker_selection:
		_set_control_layout(network_table_action_panel, 0.0, 0.5, 0.0, 0.5, 24.0, -155.0, 398.0, 210.0)
	else:
		# Keep the primary action fully on the felt and clear of the local player''s
		# panel. Overlapping those two controls made the bid row render behind the
		# player card on real desktop/mobile viewports even though synthetic input
		# could still find its buttons.
		_set_control_layout(network_table_action_panel, 0.5, 0.5, 0.5, 0.5, -360.0, 82.0, 360.0, 212.0)


func _create_network_table_joker_choice_controls() -> void:
	if not _can_submit_loopback_test_joker():
		_reset_loopback_network_joker_selection()
		return
	var title := Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.add_theme_font_size_override("font_size", 16)
	title.add_theme_color_override("font_color", Color(1.0, 0.84, 0.38, 1.0))
	network_table_action_controls.add_child(title)

	if not _is_loopback_test_joker_leading():
		title.text = "Джокер: выбери вариант"
		var response_row := HBoxContainer.new()
		response_row.alignment = BoxContainer.ALIGNMENT_CENTER
		response_row.add_theme_constant_override("separation", 8)
		network_table_action_controls.add_child(response_row)
		response_row.add_child(_create_network_table_action_button("Джокер забирает", _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.JOKER_WINS), true))
		response_row.add_child(_create_network_table_action_button("Сбросить Джокер", _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.NORMAL_CARD_WINS)))
		network_table_action_controls.add_child(_create_network_table_action_button("Отменить выбор", _on_cancel_loopback_test_joker_selection_pressed))
		return

	if loopback_network_pending_joker_suit < Card.Suit.CLUBS:
		title.text = "Джокер: объяви масть"
		var suit_grid := GridContainer.new()
		suit_grid.columns = 2
		suit_grid.add_theme_constant_override("h_separation", 8)
		suit_grid.add_theme_constant_override("v_separation", 6)
		network_table_action_controls.add_child(suit_grid)
		for suit in [Card.Suit.CLUBS, Card.Suit.SPADES, Card.Suit.HEARTS, Card.Suit.DIAMONDS]:
			suit_grid.add_child(_create_network_table_action_button("Объявить %s" % _get_suit_symbol(suit), _on_choose_loopback_test_joker_suit_pressed.bind(suit), true))
		network_table_action_controls.add_child(_create_network_table_action_button("Отменить выбор", _on_cancel_loopback_test_joker_selection_pressed))
		return

	var suit_symbol := _get_localized_suit_name(loopback_network_pending_joker_suit) if mobile_table_layout else _get_suit_symbol(loopback_network_pending_joker_suit)
	title.text = "Джокер: условие для %s" % suit_symbol
	var conditions := [
		["%s: %s" % [suit_symbol, tr("JOKER_TAKES")], Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_HIGH_TAKES") % suit_symbol, Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_LOW_TAKES") % suit_symbol, Trick.JokerMode.LOWEST_DECLARED_CARD_WINS, Trick.ForcedCardRank.NONE],
		[tr("JOKER_PLAY_HIGH_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.HIGHEST],
		[tr("JOKER_PLAY_LOW_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, Trick.ForcedCardRank.LOWEST],
		[tr("JOKER_PLAY_HIGH_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, Trick.ForcedCardRank.HIGHEST],
		[tr("JOKER_PLAY_LOW_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, Trick.ForcedCardRank.LOWEST]
	]
	for condition_data in conditions:
		var mode: Trick.JokerMode = condition_data[1]
		var forced_rank: Trick.ForcedCardRank = condition_data[2]
		network_table_action_controls.add_child(_create_network_table_action_button(str(condition_data[0]), _on_submit_loopback_test_joker_pressed.bind(mode, loopback_network_pending_joker_suit, forced_rank)))
	network_table_action_controls.add_child(_create_network_table_action_button("Выбрать другую масть", _on_clear_loopback_test_joker_suit_pressed))
	network_table_action_controls.add_child(_create_network_table_action_button("Отменить выбор", _on_cancel_loopback_test_joker_selection_pressed))


func _create_network_table_action_button(label_text: String, callback: Callable, is_primary: bool = false) -> Button:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size = Vector2(96.0, 50.0 if mobile_table_layout else 42.0)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_apply_table_action_button_style(button)
	button.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 18)
	if is_primary:
		button.add_theme_stylebox_override("normal", _create_flat_style(Color(0.16, 0.22, 0.1, 1.0), Color(0.95, 0.75, 0.28, 1.0), 2, 6, 3))
	button.pressed.connect(callback)
	return button


func _is_network_table_card_available_in_any_hand(snapshot: Dictionary) -> bool:
	var private_hand: Array = snapshot.get("private_hand", [])
	for card_data_variant in private_hand:
		if card_data_variant is Dictionary:
			var card_data: Dictionary = card_data_variant
			if _is_network_table_card_available(str(card_data.get("card_key", ""))):
				return true
	return false


func _get_network_table_active_player_index(round_data: Dictionary, active_trick: Dictionary) -> int:
	var state: int = int(round_data.get("state", -1))
	if state == Round.State.BIDDING:
		return int(round_data.get("current_player_index", -1))
	if state == Round.State.PLAYING:
		if not active_trick.is_empty():
			return int(active_trick.get("current_player_index", -1))
		return int(round_data.get("lead_player_index", -1))
	return -1


func _get_network_table_joker_text(trick_data: Dictionary) -> String:
	var played_cards: Array = trick_data.get("played_cards", [])
	if played_cards.is_empty() or not (played_cards[0] is Dictionary):
		return ""
	var first_card_data: Dictionary = played_cards[0]
	if not bool(first_card_data.get("is_joker", false)):
		return ""
	var joker_mode: Trick.JokerMode = int(trick_data.get("joker_mode", Trick.JokerMode.NORMAL_CARD_WINS))
	var forced_card_rank: Trick.ForcedCardRank = int(trick_data.get("forced_card_rank", Trick.ForcedCardRank.NONE))
	return _get_joker_declaration_text(
		joker_mode,
		int(trick_data.get("declared_suit", -1)),
		forced_card_rank
	)


func _get_network_table_result_text(snapshot: Dictionary, include_completion_heading: bool = false) -> String:
	if _is_network_full_game_complete(snapshot):
		var final_lines := PackedStringArray()
		if include_completion_heading:
			final_lines.append(tr("RESULT_GAME_COMPLETE"))
		final_lines.append_array(_get_network_final_result_lines(snapshot))
		return "\n".join(final_lines)

	var result_lines: PackedStringArray = []
	if include_completion_heading:
		result_lines.append(tr("RESULT_ROUND_COMPLETE"))
	var round_data: Dictionary = snapshot.get("round", {})
	var completed_round := _get_completed_round_data(snapshot.get("completed_rounds", []), int(round_data.get("number", 0)))
	var uses_bids := bool(completed_round.get("uses_bids", true))
	var completed_player_results: Array = completed_round.get("players", [])
	var players_data: Array = snapshot.get("players", [])
	for player_data_variant in players_data:
		if not (player_data_variant is Dictionary):
			continue
		var player_data: Dictionary = player_data_variant
		var player_index := int(player_data.get("player_index", -1))
		var bid: int = int(player_data.get("bid", -1))
		var tricks_taken := int(player_data.get("tricks_taken", 0))
		var total_score := int(player_data.get("total_score", 0))
		var round_score := _get_completed_player_round_score(completed_player_results, player_index)
		result_lines.append(_format_round_result_plain_text(
			str(player_data.get("display_name", "Игрок")),
			bid,
			tricks_taken,
			round_score,
			total_score,
			uses_bids
		))
	if _is_network_team_match(snapshot):
		for team_id in 2:
			result_lines.append("%s — %s: %d" % [
				_get_network_team_name(snapshot, team_id),
				tr("TEAM_TOTAL_SCORE"),
				_get_network_team_score(snapshot, team_id),
			])
	return "\n".join(result_lines)


func _get_network_table_result_bbcode(snapshot: Dictionary) -> String:
	if _is_network_full_game_complete(snapshot):
		return _format_final_standings_bbcode(_get_network_final_standings(snapshot))

	var result_lines: PackedStringArray = []
	var round_data: Dictionary = snapshot.get("round", {})
	var completed_round := _get_completed_round_data(snapshot.get("completed_rounds", []), int(round_data.get("number", 0)))
	var uses_bids := bool(completed_round.get("uses_bids", true))
	var completed_player_results: Array = completed_round.get("players", [])
	for player_data_variant in snapshot.get("players", []):
		if not (player_data_variant is Dictionary):
			continue
		var player_data: Dictionary = player_data_variant
		var player_index := int(player_data.get("player_index", -1))
		var bid := int(player_data.get("bid", -1))
		var tricks_taken := int(player_data.get("tricks_taken", 0))
		var total_score := int(player_data.get("total_score", 0))
		var round_score := _get_completed_player_round_score(completed_player_results, player_index)
		result_lines.append(_format_round_result_bbcode(
			str(player_data.get("display_name", "Игрок")),
			bid,
			tricks_taken,
			round_score,
			total_score,
			uses_bids
		))
	if _is_network_team_match(snapshot):
		for team_id in 2:
			result_lines.append("[center][font_size=19][b][color=#ffd86a]%s[/color][/b] · %s: [b][color=#ffffff]%d[/color][/b][/font_size][/center]" % [
				_get_network_team_name(snapshot, team_id).replace("[", "(").replace("]", ")"),
				tr("TEAM_TOTAL_SCORE"),
				_get_network_team_score(snapshot, team_id),
			])
	return "\n".join(result_lines)


func _format_final_standings_bbcode(standings: Array[Dictionary]) -> String:
	var final_lines := PackedStringArray()
	for standing in standings:
		var place := int(standing.get("place", 0))
		var shares_place := bool(standing.get("shares_place", false))
		var prefix := "🏆" if place == 1 and not shares_place else "🤝" if shares_place else "•"
		var safe_name := str(standing.get("name", "Игрок")).replace("[", "(").replace("]", ")")
		final_lines.append(
			(
				"[center][font_size=19][b][color=#ffd86a]%s %s · %s[/color][/b][/font_size]"
				+ "  [color=#d7e3d7]%s[/color] [font_size=21][b][color=#ffffff]%d[/color][/b][/font_size]"
				+ "  [color=#708c77]•[/color] [color=#d7e3d7]%s[/color] [b]%d[/b]"
				+ "  [color=#708c77]•[/color] [color=#d7e3d7]%s[/color] [b]%d[/b]"
				+ "  [color=#708c77]•[/color] [color=#d7e3d7]%s[/color] [b]%s[/b][/center]"
			) % [
				prefix,
				_get_place_text(place, shares_place),
				safe_name,
				tr("RESULT_SCORE"),
				int(standing.get("score", 0)),
				tr("RESULT_TOTAL_TRICKS"),
				int(standing.get("tricks_taken", 0)),
				tr("RESULT_EXACT_BIDS"),
				int(standing.get("exact_orders", 0)),
				tr("RESULT_JOKERS_DEALT"),
				_format_standing_joker_statistics(standing, true)
			]
		)
	var result := "\n".join(final_lines)
	return result.replace("[font_size=19]", "[font_size=26]").replace("[font_size=21]", "[font_size=28]") if mobile_table_layout else result


func _format_standing_joker_statistics(standing: Dictionary, bbcode_safe := false) -> String:
	var breakdown_variant: Variant = standing.get("joker_breakdown", [])
	if breakdown_variant is Array and (breakdown_variant as Array).size() > 1:
		var player_parts := PackedStringArray()
		for player_variant in breakdown_variant as Array:
			if not (player_variant is Dictionary):
				continue
			var player_data: Dictionary = player_variant
			var player_name := str(player_data.get("name", tr("PLAYER_GENERIC")))
			if bbcode_safe:
				player_name = player_name.replace("[", "(").replace("]", ")")
			player_parts.append("%s — %d" % [
				player_name,
				int(player_data.get("jokers_dealt", 0)),
			])
		if not player_parts.is_empty():
			return ", ".join(player_parts)
	return str(int(standing.get("jokers_dealt", 0)))


func _is_network_full_game_complete(snapshot: Dictionary) -> bool:
	var completed_rounds: Variant = snapshot.get("completed_rounds", [])
	return completed_rounds is Array and (completed_rounds as Array).size() >= _network_round_count(str(snapshot.get("match_mode", FourPlayerSchedule.CLASSIC)))


func _get_network_final_result_lines(snapshot: Dictionary) -> PackedStringArray:
	var result_lines := PackedStringArray()
	for standing in _get_network_final_standings(snapshot):
		var place := int(standing.get("place", 0))
		var shares_place := bool(standing.get("shares_place", false))
		var prefix := "🏆" if place == 1 and not shares_place else "🤝" if shares_place else "•"
		result_lines.append((tr("RESULT_FINAL_PLAIN") % [
			prefix,
			_get_place_text(place, shares_place),
			str(standing.get("name", "Игрок")),
			int(standing.get("score", 0)),
			int(standing.get("tricks_taken", 0)),
			int(standing.get("exact_orders", 0))
		]) + " · %s: %s" % [tr("RESULT_JOKERS_DEALT"), _format_standing_joker_statistics(standing)])
	return result_lines


func _get_network_final_standings(snapshot: Dictionary) -> Array[Dictionary]:
	var total_tricks_by_player: Dictionary = {}
	var total_jokers_by_player: Dictionary = {}
	for completed_round_variant in snapshot.get("completed_rounds", []):
		if not (completed_round_variant is Dictionary):
			continue
		var player_results: Array = (completed_round_variant as Dictionary).get("players", [])
		for player_index in player_results.size():
			if player_results[player_index] is Dictionary:
				total_tricks_by_player[player_index] = (
					int(total_tricks_by_player.get(player_index, 0))
					+ int((player_results[player_index] as Dictionary).get("tricks_taken", 0))
				)
				total_jokers_by_player[player_index] = (
					int(total_jokers_by_player.get(player_index, 0))
					+ int((player_results[player_index] as Dictionary).get("jokers_dealt", 0))
				)

	var standings: Array[Dictionary] = []
	for player_data_variant in snapshot.get("players", []):
		if not (player_data_variant is Dictionary):
			continue
		var player_data: Dictionary = player_data_variant
		var player_index := int(player_data.get("player_index", -1))
		var player_jokers := int(total_jokers_by_player.get(player_index, 0))
		standings.append({
			"player_id": player_index,
			"name": str(player_data.get("display_name", "Игрок")),
			"score": int(player_data.get("total_score", 0)),
			"tricks_taken": int(total_tricks_by_player.get(player_index, 0)),
			"exact_orders": int(player_data.get("exact_orders_completed", 0)),
			"jokers_dealt": player_jokers,
			"joker_breakdown": [{
				"player_id": player_index,
				"name": str(player_data.get("display_name", "Игрок")),
				"jokers_dealt": player_jokers,
			}],
			"place": 0,
			"shares_place": false
		})

	if _is_network_team_match(snapshot):
		var team_standings: Array[Dictionary] = []
		for team_id in 2:
			var team_standing := {
				"player_id": team_id,
				"name": _get_network_team_name(snapshot, team_id),
				"score": 0,
				"tricks_taken": 0,
				"exact_orders": 0,
				"jokers_dealt": 0,
				"joker_breakdown": [],
				"place": 0,
				"shares_place": false,
			}
			for player_standing in standings:
				var player_index := int(player_standing.get("player_id", -1))
				if _get_network_player_team_id(snapshot, player_index) != team_id:
					continue
				team_standing["score"] += int(player_standing.get("score", 0))
				team_standing["tricks_taken"] += int(player_standing.get("tricks_taken", 0))
				team_standing["exact_orders"] += int(player_standing.get("exact_orders", 0))
				team_standing["jokers_dealt"] += int(player_standing.get("jokers_dealt", 0))
				var team_joker_breakdown: Array = team_standing["joker_breakdown"]
				team_joker_breakdown.append({
					"player_id": player_index,
					"name": str(player_standing.get("name", "Игрок")),
					"jokers_dealt": int(player_standing.get("jokers_dealt", 0)),
				})
			team_standings.append(team_standing)
		standings = team_standings

	standings.sort_custom(func(left: Dictionary, right: Dictionary) -> bool:
		if int(left.get("score", 0)) != int(right.get("score", 0)):
			return int(left.get("score", 0)) > int(right.get("score", 0))
		return int(left.get("exact_orders", 0)) > int(right.get("exact_orders", 0))
	)
	var place := 1
	for standing_index in standings.size():
		var standing: Dictionary = standings[standing_index]
		if standing_index > 0 and not _are_standings_equal(standing, standings[standing_index - 1]):
			place = standing_index + 1
		var shares_place := (
			(standing_index > 0 and _are_standings_equal(standing, standings[standing_index - 1]))
			or (
				standing_index < standings.size() - 1
				and _are_standings_equal(standing, standings[standing_index + 1])
			)
		)
		standing["place"] = place
		standing["shares_place"] = shares_place
	return standings


func _get_completed_round_data(completed_rounds_variant: Variant, round_number: int) -> Dictionary:
	if not (completed_rounds_variant is Array):
		return {}
	for completed_round_variant in completed_rounds_variant:
		if completed_round_variant is Dictionary and int(completed_round_variant.get("round_number", -1)) == round_number:
			return completed_round_variant
	return {}


func _get_completed_player_round_score(player_results: Array, player_index: int) -> int:
	if player_index >= 0 and player_index < player_results.size() and player_results[player_index] is Dictionary:
		return int((player_results[player_index] as Dictionary).get("round_score", 0))
	return 0


func _get_round_order_outcome_text(bid: int, tricks_taken: int, uses_bids: bool) -> String:
	if not uses_bids or bid < 0:
		return tr("RESULT_NO_BID")
	var difference := tricks_taken - bid
	if difference == 0:
		return tr("RESULT_BID_FULFILLED") % bid
	if difference < 0:
		return tr("RESULT_BID_SHORT") % [-difference, bid]
	return tr("RESULT_BID_OVER") % [difference, bid]


func _format_round_result_plain_text(
	player_name: String,
	bid: int,
	tricks_taken: int,
	round_score: int,
	total_score: int,
	uses_bids: bool
) -> String:
	return "%s: %s %d · %s · %s · %s %d → %d" % [
		player_name,
		tr("RESULT_TAKEN"),
		tricks_taken,
		_get_round_order_outcome_text(bid, tricks_taken, uses_bids),
		_format_score(round_score),
		tr("RESULT_SCORE"),
		total_score - round_score,
		total_score
	]


func _format_round_result_bbcode(
	player_name: String,
	bid: int,
	tricks_taken: int,
	round_score: int,
	total_score: int,
	uses_bids: bool
) -> String:
	var outcome_text := _get_round_order_outcome_text(bid, tricks_taken, uses_bids)
	var order_is_exact := uses_bids and bid >= 0 and bid == tricks_taken
	var outcome_color := "#65e686" if order_is_exact else "#ff6b61" if uses_bids and bid >= 0 else "#d8c77c"
	var score_color := "#65e686" if round_score > 0 else "#ff6b61" if round_score < 0 else "#d8c77c"
	var previous_total := total_score - round_score
	var safe_player_name := player_name.replace("[", "(").replace("]", ")")
	var result := (
		"[center][font_size=18][b][color=#ffffff]%s[/color][/b][/font_size]"
		+ "  [color=#c9d8ca]%s[/color] [font_size=20][b][color=#ffffff]%d[/color][/b][/font_size]"
		+ "  [color=#6f8d77]•[/color] [b][color=%s]%s[/color][/b]"
		+ "  [color=#6f8d77]•[/color] [b][color=%s]%s[/color][/b]"
		+ "  [color=#c9d8ca]%s %d → [b]%d[/b][/color][/center]"
	) % [
		safe_player_name,
		tr("RESULT_TAKEN"),
		tricks_taken,
		outcome_color,
		outcome_text,
		score_color,
		_format_score(round_score),
		tr("RESULT_SCORE"),
		previous_total,
		total_score
	]
	return result.replace("[font_size=18]", "[font_size=26]").replace("[font_size=20]", "[font_size=28]") if mobile_table_layout else result


func _create_network_table_card(card_data: Dictionary) -> Card:
	if card_data.is_empty():
		return null
	var card := Card.new()
	card.suit = int(card_data.get("suit", Card.Suit.CLUBS))
	card.rank = int(card_data.get("rank", Card.Rank.SIX))
	card.is_joker = bool(card_data.get("is_joker", false))
	return card


func _clear_network_table_trick_cards() -> void:
	if not is_instance_valid(network_table_trick_layer):
		return
	for child in network_table_trick_layer.get_children():
		child.queue_free()


func _refresh_loopback_network_action_controls() -> void:
	if not is_instance_valid(loopback_network_action_controls) or loopback_network_test == null:
		return

	_clear_children(loopback_network_action_controls)
	if loopback_network_joker_selection_open:
		_refresh_loopback_network_joker_selection_controls()
		return

	var available_bids: Array[int] = []
	var available_cards: Array[Dictionary] = []
	var can_submit_joker := false
	var title_text := ""
	if loopback_network_test.is_client() and loopback_network_test.can_submit_test_bid():
		available_bids = loopback_network_test.get_available_test_bids()
		title_text = "Твой тестовый заказ"
	elif loopback_network_test.is_host() and loopback_network_test.can_submit_host_test_bid():
		available_bids = loopback_network_test.get_available_host_test_bids()
		title_text = "Заказ хоста (место 1)"
	else:
		if loopback_network_test.is_client():
			if loopback_network_test.can_submit_test_card():
				available_cards = loopback_network_test.get_available_test_cards()
			can_submit_joker = loopback_network_test.can_submit_test_joker()
			title_text = "Твой тестовый ход"
		elif loopback_network_test.is_host():
			if loopback_network_test.can_submit_host_test_card():
				available_cards = loopback_network_test.get_available_host_test_cards()
			can_submit_joker = loopback_network_test.can_submit_host_test_joker()
			title_text = "Ход хоста (место 1)"
	if available_bids.is_empty() and available_cards.is_empty() and not can_submit_joker:
		return

	var title := Label.new()
	title.text = title_text
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 16)
	title.add_theme_color_override("font_color", Color(0.85, 0.91, 0.8, 1.0))
	loopback_network_action_controls.add_child(title)

	var action_row := HBoxContainer.new()
	action_row.alignment = BoxContainer.ALIGNMENT_CENTER
	action_row.add_theme_constant_override("separation", 8)
	loopback_network_action_controls.add_child(action_row)
	for bid in available_bids:
		var button := _create_menu_button("Заказать %d" % bid, _on_submit_loopback_test_bid_pressed.bind(bid), true)
		action_row.add_child(button)
	for card_data in available_cards:
		var card_key := str(card_data.get("card_key", ""))
		var card_name := str(card_data.get("label", "карта"))
		var button := _create_menu_button("Сыграть %s" % card_name, _on_submit_loopback_test_card_pressed.bind(card_key), true)
		action_row.add_child(button)
	if can_submit_joker:
		var joker_button := _create_menu_button("Сыграть Джокером", _on_open_loopback_test_joker_selection_pressed, true)
		action_row.add_child(joker_button)


func _refresh_loopback_network_joker_selection_controls() -> void:
	if not _can_submit_loopback_test_joker():
		_reset_loopback_network_joker_selection()
		return

	var title := Label.new()
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 16)
	title.add_theme_color_override("font_color", Color(1.0, 0.84, 0.38, 1.0))
	loopback_network_action_controls.add_child(title)

	if not _is_loopback_test_joker_leading():
		title.text = "Джокер: выбери вариант"
		var response_row := HBoxContainer.new()
		response_row.alignment = BoxContainer.ALIGNMENT_CENTER
		response_row.add_theme_constant_override("separation", 8)
		loopback_network_action_controls.add_child(response_row)
		response_row.add_child(_create_menu_button("Джокер забирает", _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.JOKER_WINS), true))
		response_row.add_child(_create_menu_button("Сбросить Джокер", _on_submit_loopback_test_joker_pressed.bind(Trick.JokerMode.NORMAL_CARD_WINS), true))
		_add_loopback_test_joker_cancel_button()
		return

	if loopback_network_pending_joker_suit < Card.Suit.CLUBS:
		title.text = "Джокер: объяви масть"
		var suit_row := HBoxContainer.new()
		suit_row.alignment = BoxContainer.ALIGNMENT_CENTER
		suit_row.add_theme_constant_override("separation", 8)
		loopback_network_action_controls.add_child(suit_row)
		for suit in [Card.Suit.CLUBS, Card.Suit.SPADES, Card.Suit.HEARTS, Card.Suit.DIAMONDS]:
			suit_row.add_child(_create_menu_button("Объявить %s" % _get_suit_symbol(suit), _on_choose_loopback_test_joker_suit_pressed.bind(suit), true))
		_add_loopback_test_joker_cancel_button()
		return

	var suit_symbol := _get_localized_suit_name(loopback_network_pending_joker_suit) if mobile_table_layout else _get_suit_symbol(loopback_network_pending_joker_suit)
	title.text = "Джокер: выбери условие для %s" % suit_symbol
	var condition_rows := [
		[
			"%s: Джокер забирает" % suit_symbol,
			Trick.JokerMode.JOKER_WINS,
			Trick.ForcedCardRank.NONE
		],
		[
			"%s: старшая забирает" % suit_symbol,
			Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS,
			Trick.ForcedCardRank.NONE
		],
		[
			"%s: младшая забирает" % suit_symbol,
			Trick.JokerMode.LOWEST_DECLARED_CARD_WINS,
			Trick.ForcedCardRank.NONE
		],
		[
			"%s: кладите старшую — Джокер забирает" % suit_symbol,
			Trick.JokerMode.JOKER_WINS,
			Trick.ForcedCardRank.HIGHEST
		],
		[
			"%s: кладите младшую — Джокер забирает" % suit_symbol,
			Trick.JokerMode.JOKER_WINS,
			Trick.ForcedCardRank.LOWEST
		],
		[
			"%s: кладите старшую — Джокер не забирает" % suit_symbol,
			Trick.JokerMode.NORMAL_CARD_WINS,
			Trick.ForcedCardRank.HIGHEST
		],
		[
			"%s: кладите младшую — Джокер не забирает" % suit_symbol,
			Trick.JokerMode.NORMAL_CARD_WINS,
			Trick.ForcedCardRank.LOWEST
		]
	]
	for condition_data in condition_rows:
		var condition_button := _create_menu_button(
			str(condition_data[0]),
			_on_submit_loopback_test_joker_pressed.bind(condition_data[1], loopback_network_pending_joker_suit, condition_data[2]),
			true
		)
		loopback_network_action_controls.add_child(condition_button)
	loopback_network_action_controls.add_child(_create_menu_button("← Выбрать другую масть", _on_clear_loopback_test_joker_suit_pressed, true))
	_add_loopback_test_joker_cancel_button()


func _on_clear_loopback_test_joker_suit_pressed() -> void:
	loopback_network_pending_joker_suit = -1
	_refresh_loopback_network_status()
	_refresh_steam_p2p_status()


func _add_loopback_test_joker_cancel_button() -> void:
	loopback_network_action_controls.add_child(_create_menu_button("Отменить выбор Джокера", _on_cancel_loopback_test_joker_selection_pressed, true))


func _can_submit_loopback_test_joker() -> bool:
	var network_match = _get_active_network_match()
	if network_match == null:
		return false
	if network_match.is_host() and network_match.has_method(&"can_submit_host_test_joker"):
		return bool(network_match.call(&"can_submit_host_test_joker"))
	if network_match.is_client() and network_match.has_method(&"can_submit_test_joker"):
		return bool(network_match.call(&"can_submit_test_joker"))
	return false


func _is_loopback_test_joker_leading() -> bool:
	var network_match = _get_active_network_match()
	if network_match == null:
		return false
	if network_match.is_host() and network_match.has_method(&"is_host_test_joker_leading"):
		return bool(network_match.call(&"is_host_test_joker_leading"))
	if network_match.is_client() and network_match.has_method(&"is_client_test_joker_leading"):
		return bool(network_match.call(&"is_client_test_joker_leading"))
	return false


func _reset_loopback_network_joker_selection() -> void:
	loopback_network_joker_selection_open = false
	loopback_network_pending_joker_suit = -1


func _show_new_game_setup() -> void:
	is_pause_menu_open = false
	menu_overlay.visible = true
	_clear_children(menu_content)
	_refresh_menu_presentation(true)
	mobile_compact_menu = mobile_table_layout
	new_game_name_inputs.clear()
	new_game_bot_avatar_selectors.clear()
	menu_scroll.scroll_vertical = 0
	_add_menu_title("Новая игра с ботами", "SETUP_SUBTITLE")
	_add_new_game_player_row(HUMAN_PLAYER_INDEX)
	_add_menu_spacer(8.0)
	_add_new_game_match_mode_row()
	_add_menu_spacer(8.0)
	_add_new_game_bot_difficulty_row()
	_add_menu_spacer(12.0)
	_add_menu_button("Начать партию", _start_configured_new_game, true)
	_add_menu_button("Назад", _build_main_menu_content)
	if mobile_table_layout:
		_prepare_mobile_menu_fields(menu_content)
		_scale_setup_text(menu_content)
	_queue_menu_panel_fit()


func _add_new_game_match_mode_row() -> void:
	new_game_match_mode_selector = OptionButton.new()
	new_game_match_mode_selector.name = "NewGameMatchModeSelector"
	new_game_match_mode_selector.add_item(tr("SETUP_CLASSIC"), 0)
	new_game_match_mode_selector.add_item(tr("SETUP_TEAMS"), 1)
	new_game_match_mode_selector.select(1 if local_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2 else 0)
	_add_setup_choice_row("Режим партии", new_game_match_mode_selector, PackedStringArray(["SETUP_CLASSIC_TILE", "SETUP_TEAMS_TILE"]))


func _add_new_game_player_row(player_index: int) -> void:
	# Only the human profile is editable. Bots are assigned when the game starts.
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	menu_content.add_child(row)
	var label := Label.new()
	label.text = tr("Профиль")
	label.custom_minimum_size.x = 150.0
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 16)
	row.add_child(label)
	var name_input := LineEdit.new()
	name_input.text = configured_player_names[player_index]
	name_input.placeholder_text = tr("Имя игрока")
	name_input.max_length = MAX_PLAYER_NAME_LENGTH
	name_input.custom_minimum_size = Vector2(200.0, 66.0 if mobile_table_layout else 48.0)
	name_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_input.add_theme_font_size_override("font_size", 17)
	row.add_child(name_input)
	new_game_name_inputs.append(name_input)
	_add_new_game_avatar_preview(row, player_index, configured_avatar_indices[player_index])


func _add_new_game_avatar_preview(row: HBoxContainer, player_index: int, avatar_index: int) -> void:
	var preview_panel := PanelContainer.new()
	preview_panel.name = "NewGameAvatarPreview%d" % player_index
	preview_panel.custom_minimum_size = Vector2(84.0, 84.0) if mobile_table_layout else Vector2(48.0, 48.0)
	preview_panel.tooltip_text = tr("Аватар из профиля")
	preview_panel.set_meta("avatar_index", avatar_index)
	preview_panel.add_theme_stylebox_override(
		"panel", _create_flat_style(Color(0.028, 0.073, 0.052, 1.0), Color(0.75, 0.58, 0.2, 1.0), 1, 7, 1)
	)
	row.add_child(preview_panel)
	if mobile_table_layout:
		preview_panel.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		preview_panel.gui_input.connect(func(event: InputEvent):
			if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
				_open_mobile_avatar_picker(true)
		)
	var preview_texture := TextureRect.new()
	preview_texture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview_texture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	preview_texture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_texture.texture = _load_avatar_texture_from_path(
		_get_avatar_texture_path_for_index(avatar_index, custom_profile_avatar_path)
	)
	preview_panel.add_child(preview_texture)


func _add_new_game_bot_difficulty_row() -> void:
	new_game_bot_difficulty_selector = OptionButton.new()
	new_game_bot_difficulty_selector.name = "NewGameBotDifficultySelector"
	for difficulty in BotDifficulty.values():
		new_game_bot_difficulty_selector.add_item(_get_bot_difficulty_label(difficulty), difficulty)
	new_game_bot_difficulty_selector.select(bot_difficulty)
	_add_setup_choice_row("Уровень ботов", new_game_bot_difficulty_selector, PackedStringArray(["SETUP_EASY_TILE", "SETUP_NORMAL_TILE", "SETUP_HARD_TILE"]))


func _add_setup_choice_row(caption: String, selector: OptionButton, tile_labels: PackedStringArray) -> void:
	_add_menu_label(caption, 16, Color(0.96, 0.88, 0.67))
	selector.custom_minimum_size.y = 42.0
	selector.add_theme_font_size_override("font_size", 17)
	menu_content.add_child(selector)
	if not mobile_table_layout:
		return
	# Keep one selection model shared by desktop dropdowns and touch tiles.
	selector.hide()
	var center := CenterContainer.new()
	menu_content.add_child(center)
	var grid := GridContainer.new()
	grid.columns = selector.item_count
	grid.add_theme_constant_override("h_separation", 18)
	center.add_child(grid)
	var group := ButtonGroup.new()
	for index in selector.item_count:
		var button := _create_menu_button(tile_labels[index], func(): selector.select(index))
		button.tooltip_text = selector.get_item_text(index)
		_apply_mobile_menu_tile_style(button)
		if selector.item_count == 3:
			button.custom_minimum_size.x = 320.0
		button.toggle_mode = true
		button.button_group = group
		button.set_pressed_no_signal(selector.selected == index)
		button.set_meta("setup_choice", selector.name)
		button.set_meta("choice_index", index)
		grid.add_child(button)
		var check := Label.new()
		check.name = "SelectionCheck"
		check.text = "✓"
		check.mouse_filter = Control.MOUSE_FILTER_IGNORE
		check.add_theme_font_size_override("font_size", 20)
		check.add_theme_color_override("font_color", Color(1.0, 0.9, 0.4))
		check.position = Vector2(24, 10)
		check.visible = button.button_pressed
		button.add_child(check)
		button.toggled.connect(func(pressed: bool): check.visible = pressed)


func _scale_setup_text(node: Node) -> void:
	# This screen uses 175% of its previous text sizes on phones only.
	if node is Label or node is Button or node is LineEdit:
		node.add_theme_font_size_override("font_size", roundi(node.get_theme_font_size("font_size") * 1.75))
	for child in node.get_children():
		_scale_setup_text(child)


func _start_configured_new_game() -> void:
	configured_player_names[HUMAN_PLAYER_INDEX] = _sanitize_player_name(new_game_name_inputs[0].text, str(PLAYER_NAMES[HUMAN_PLAYER_INDEX]))
	for player_index in range(1, PLAYER_NAMES.size()):
		configured_player_names[player_index] = SteamP2PMatch.BOT_NAMES[player_index - 1]
		configured_avatar_indices[player_index] = bot_random.randi_range(0, BUILT_IN_AVATAR_COUNT - 1)
	bot_difficulty = clampi(new_game_bot_difficulty_selector.selected, 0, BOT_DIFFICULTY_COUNT - 1)
	local_match_mode = (
		SteamBridge.MATCH_MODE_TEAMS_2V2
		if is_instance_valid(new_game_match_mode_selector) and new_game_match_mode_selector.get_selected_id() == 1
		else SteamBridge.MATCH_MODE_CLASSIC
	)
	match_history_mode = NetworkHost.HistoryMode.FULL
	_save_persistent_settings()
	_on_new_game_pressed()


func _get_avatar_option_label(avatar_index: int) -> String:
	match avatar_index:
		0:
			return tr("Лис")
		1:
			return tr("Клоун")
		2:
			return tr("Чародейка")
		3:
			return tr("Тайна")
		CUSTOM_AVATAR_INDEX:
			return tr("Своя картинка")

	return tr("Символ")


func _get_bot_difficulty_label(difficulty: BotDifficulty) -> String:
	match difficulty:
		BotDifficulty.EASY:
			return tr("Лёгкий — простые решения")
		BotDifficulty.NORMAL:
			return tr("Обычный — сбалансировано")
		BotDifficulty.HARD:
			return tr("Сложный — расчётливо")

	return tr("Обычный — сбалансировано")


func _get_history_mode_label(history_mode: int) -> String:
	return tr("Только последняя взятка") if history_mode == NetworkHost.HistoryMode.LAST_TRICK_ONLY else tr("Полная история")


func _sanitize_player_name(value: String, fallback: String) -> String:
	var sanitized_name := value.strip_edges().left(MAX_PLAYER_NAME_LENGTH)
	return sanitized_name if not sanitized_name.is_empty() else fallback.left(MAX_PLAYER_NAME_LENGTH)


func _show_profile_menu() -> void:
	account_menu_is_open = false
	if mobile_table_layout:
		_show_mobile_profile_menu()
		return
	menu_overlay.visible = true
	_clear_children(menu_content)
	pending_profile_avatar_path = custom_profile_avatar_path
	_add_menu_title("Профиль", "Настрой локальное имя и аватар для следующих партий")
	_add_menu_label("В Steam-версии здесь позже появится возможность использовать имя и аватар профиля Steam.", 14, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(10.0)

	var name_label := Label.new()
	name_label.text = tr("Имя игрока")
	name_label.add_theme_font_size_override("font_size", 17)
	name_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(name_label)

	profile_name_input = LineEdit.new()
	profile_name_input.text = configured_player_names[HUMAN_PLAYER_INDEX]
	profile_name_input.placeholder_text = tr("Имя игрока")
	profile_name_input.max_length = MAX_PLAYER_NAME_LENGTH
	profile_name_input.custom_minimum_size = Vector2(0.0, 42.0)
	profile_name_input.add_theme_font_size_override("font_size", 18)
	menu_content.add_child(profile_name_input)

	var avatar_label := Label.new()
	avatar_label.text = tr("Аватар")
	avatar_label.add_theme_font_size_override("font_size", 17)
	avatar_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(avatar_label)

	var avatar_row := HBoxContainer.new()
	avatar_row.add_theme_constant_override("separation", 14)
	menu_content.add_child(avatar_row)

	profile_avatar_selector = OptionButton.new()
	profile_avatar_selector.custom_minimum_size = Vector2(0.0, 42.0)
	profile_avatar_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	profile_avatar_selector.add_theme_font_size_override("font_size", 17)
	for avatar_index in HUMAN_AVATAR_COUNT:
		profile_avatar_selector.add_item(_get_avatar_option_label(avatar_index))
	profile_avatar_selector.selected = clampi(configured_avatar_indices[HUMAN_PLAYER_INDEX], 0, CUSTOM_AVATAR_INDEX)
	profile_avatar_selector.item_selected.connect(_on_profile_avatar_selected)
	avatar_row.add_child(profile_avatar_selector)

	var preview_panel := PanelContainer.new()
	preview_panel.custom_minimum_size = Vector2(96.0, 96.0)
	preview_panel.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.028, 0.073, 0.052, 1.0), Color(0.75, 0.58, 0.2, 1.0), 2, 8, 2)
	)
	avatar_row.add_child(preview_panel)

	var preview_content := Control.new()
	preview_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_panel.add_child(preview_content)

	profile_avatar_preview = TextureRect.new()
	profile_avatar_preview.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	profile_avatar_preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	profile_avatar_preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	profile_avatar_preview.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_content.add_child(profile_avatar_preview)

	profile_avatar_preview_placeholder = Label.new()
	profile_avatar_preview_placeholder.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	profile_avatar_preview_placeholder.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	profile_avatar_preview_placeholder.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	profile_avatar_preview_placeholder.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	profile_avatar_preview_placeholder.add_theme_font_size_override("font_size", 14)
	profile_avatar_preview_placeholder.add_theme_color_override("font_color", Color(0.82, 0.9, 0.82, 1.0))
	profile_avatar_preview_placeholder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_content.add_child(profile_avatar_preview_placeholder)

	profile_avatar_status_label = Label.new()
	profile_avatar_status_label.add_theme_font_size_override("font_size", 14)
	profile_avatar_status_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	profile_avatar_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	menu_content.add_child(profile_avatar_status_label)
	_update_profile_avatar_status()
	_update_profile_avatar_preview()

	_add_menu_button("Выбрать свою картинку", _open_profile_avatar_file_dialog)
	_add_menu_button("Вернуть стандартный аватар", _on_reset_profile_avatar_pressed)
	_add_menu_spacer(10.0)
	_add_menu_button("Аккаунт Project Joker", _show_account_menu, not remote_account_id.is_empty())
	_add_menu_button("Музыка профиля", _show_music_profile_menu)
	_add_menu_button("Статистика и рейтинг", Callable(self, "_show_statistics_menu").bind(false, true))
	_add_menu_button("Сохранить профиль", _save_profile, true)
	_add_menu_button("Назад", _return_from_menu_subpage)


func _show_mobile_profile_menu() -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	mobile_compact_menu = true
	_refresh_menu_presentation(true)
	menu_scroll.scroll_vertical = 0
	pending_profile_avatar_path = custom_profile_avatar_path
	_add_menu_title("Профиль", "")
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 28)
	menu_content.add_child(row)
	var preview_button := _create_menu_button("", _open_mobile_avatar_picker.bind(false))
	preview_button.name = "MobileProfileAvatarPreview"
	preview_button.custom_minimum_size = Vector2(255, 255)
	preview_button.tooltip_text = tr("Аватар")
	row.add_child(preview_button)
	profile_avatar_preview = TextureRect.new()
	profile_avatar_preview.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	profile_avatar_preview.offset_left = 6
	profile_avatar_preview.offset_top = 6
	profile_avatar_preview.offset_right = -6
	profile_avatar_preview.offset_bottom = -6
	profile_avatar_preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	profile_avatar_preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	profile_avatar_preview.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_button.add_child(profile_avatar_preview)
	profile_avatar_preview_placeholder = Label.new()
	profile_avatar_preview_placeholder.mouse_filter = Control.MOUSE_FILTER_IGNORE
	profile_avatar_preview_placeholder.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	profile_avatar_preview_placeholder.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	profile_avatar_preview_placeholder.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	preview_button.add_child(profile_avatar_preview_placeholder)
	var fields := VBoxContainer.new()
	fields.custom_minimum_size.x = 480
	fields.add_theme_constant_override("separation", 10)
	row.add_child(fields)
	var name_label := Label.new()
	name_label.text = tr("Имя игрока")
	name_label.add_theme_font_size_override("font_size", 26)
	fields.add_child(name_label)
	profile_name_input = LineEdit.new()
	profile_name_input.text = configured_player_names[HUMAN_PLAYER_INDEX]
	profile_name_input.placeholder_text = tr("Имя игрока")
	profile_name_input.max_length = MAX_PLAYER_NAME_LENGTH
	profile_name_input.custom_minimum_size = Vector2(480, 72)
	profile_name_input.add_theme_font_size_override("font_size", 30)
	fields.add_child(profile_name_input)
	var avatar_label := Label.new()
	avatar_label.text = tr("Аватар")
	avatar_label.add_theme_font_size_override("font_size", 26)
	fields.add_child(avatar_label)
	profile_avatar_selector = OptionButton.new()
	profile_avatar_selector.name = "MobileProfileAvatarSelector"
	profile_avatar_selector.custom_minimum_size = Vector2(360, 72)
	profile_avatar_selector.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	profile_avatar_selector.add_theme_font_size_override("font_size", 28)
	for index in HUMAN_AVATAR_COUNT:
		profile_avatar_selector.add_item(_get_avatar_option_label(index))
	profile_avatar_selector.select(clampi(configured_avatar_indices[0], 0, CUSTOM_AVATAR_INDEX))
	profile_avatar_selector.item_selected.connect(_on_profile_avatar_selected)
	fields.add_child(profile_avatar_selector)
	profile_avatar_status_label = Label.new()
	profile_avatar_status_label.add_theme_font_size_override("font_size", 20)
	profile_avatar_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	menu_content.add_child(profile_avatar_status_label)
	_update_profile_avatar_status()
	_update_profile_avatar_preview()
	_add_menu_button("Выбрать свою картинку", _open_profile_avatar_file_dialog)
	_add_menu_button("Вернуть стандартный аватар", _on_reset_profile_avatar_pressed)
	_add_menu_button("Аккаунт Project Joker", _show_account_menu, not remote_account_id.is_empty())
	_add_menu_button("Статистика и рейтинг", Callable(self, "_show_statistics_menu").bind(false, true))
	_add_menu_button("Сохранить профиль", _save_profile, true)
	_add_menu_button("Назад", _return_from_menu_subpage)
	_prepare_mobile_menu_fields(menu_content)
	_queue_menu_panel_fit()


func _open_mobile_avatar_picker(apply_to_profile: bool) -> void:
	if not mobile_table_layout:
		return
	mobile_avatar_picker_applies_profile = apply_to_profile
	if is_instance_valid(mobile_avatar_picker):
		mobile_avatar_picker.queue_free()
	mobile_avatar_picker = PanelContainer.new()
	mobile_avatar_picker.name = "MobileAvatarPicker"
	mobile_avatar_picker.z_index = 125
	mobile_avatar_picker.add_theme_stylebox_override("panel", _create_luxury_menu_panel_style())
	add_child(mobile_avatar_picker)
	_set_control_layout(mobile_avatar_picker, 0.5, 0.5, 0.5, 0.5, -285, -340, 285, 340)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 16)
	mobile_avatar_picker.add_child(content)
	var title := Label.new()
	title.text = tr("Аватар")
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 32)
	content.add_child(title)
	var center := CenterContainer.new()
	content.add_child(center)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 16)
	grid.add_theme_constant_override("v_separation", 16)
	center.add_child(grid)
	for index in BUILT_IN_AVATAR_COUNT:
		var button := _create_menu_button(_get_avatar_option_label(index), _choose_mobile_avatar.bind(index))
		button.name = "AvatarChoice%d" % index
		button.custom_minimum_size = Vector2(240, 240)
		button.icon = _load_avatar_texture_from_path(_get_avatar_texture_path_for_index(index))
		button.expand_icon = true
		button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
		button.add_theme_constant_override("icon_max_width", 156)
		button.add_theme_font_size_override("font_size", 24)
		grid.add_child(button)
	var back := _create_menu_button("Назад", _close_mobile_avatar_picker)
	back.custom_minimum_size = Vector2(255, 84)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	content.add_child(back)
	_fade_in_mobile_popup(mobile_avatar_picker)


func _choose_mobile_avatar(index: int) -> void:
	if index < 0 or index >= BUILT_IN_AVATAR_COUNT:
		return
	if mobile_avatar_picker_applies_profile:
		configured_avatar_indices[0] = index
		custom_profile_avatar_path = ""
		_save_persistent_settings()
		var preview := menu_content.find_child("NewGameAvatarPreview0", true, false)
		if is_instance_valid(preview):
			preview.set_meta("avatar_index", index)
			for child in preview.get_children():
				if child is TextureRect:
					child.texture = _get_player_avatar_texture(0)
		if steam_p2p_match != null and steam_p2p_match.is_running():
			steam_p2p_match.update_local_profile(configured_player_names[0], index, "")
		if _is_steam_p2p_main_table_active():
			_refresh_network_main_table()
		else:
			_refresh_player_avatar_badges()
		_save_current_session()
	else:
		profile_avatar_selector.select(index)
		_on_profile_avatar_selected(index)
	_close_mobile_avatar_picker()


func _close_mobile_avatar_picker() -> void:
	if is_instance_valid(mobile_avatar_picker):
		mobile_avatar_picker.hide()
		mobile_avatar_picker.queue_free()
	mobile_avatar_picker = null


func _fade_in_mobile_popup(panel: Control) -> void:
	if not mobile_table_layout or not is_instance_valid(panel):
		return
	if panel.has_meta("mobile_fade_tween"):
		var previous: Tween = panel.get_meta("mobile_fade_tween") as Tween
		if is_instance_valid(previous):
			previous.kill()
	panel.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(panel, "modulate:a", 1.0, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	panel.set_meta("mobile_fade_tween", tween)


func _save_profile() -> void:
	configured_player_names[HUMAN_PLAYER_INDEX] = _sanitize_player_name(profile_name_input.text, str(PLAYER_NAMES[HUMAN_PLAYER_INDEX]))
	var selected_avatar_index := clampi(profile_avatar_selector.selected, 0, CUSTOM_AVATAR_INDEX)
	if selected_avatar_index == CUSTOM_AVATAR_INDEX and pending_profile_avatar_path.is_empty():
		selected_avatar_index = 0

	configured_avatar_indices[HUMAN_PLAYER_INDEX] = selected_avatar_index
	custom_profile_avatar_path = pending_profile_avatar_path if selected_avatar_index == CUSTOM_AVATAR_INDEX else ""
	_save_persistent_settings()
	if remote_enet_match != null and remote_enet_match.is_account_connected():
		remote_enet_match.update_account_profile(
			configured_player_names[HUMAN_PLAYER_INDEX],
			configured_avatar_indices[HUMAN_PLAYER_INDEX] if configured_avatar_indices[HUMAN_PLAYER_INDEX] < BUILT_IN_AVATAR_COUNT else 0
		)
	if steam_p2p_match != null and steam_p2p_match.is_running():
		network_avatar_texture_cache.clear()
		steam_p2p_match.update_local_profile(
			configured_player_names[HUMAN_PLAYER_INDEX],
			configured_avatar_indices[HUMAN_PLAYER_INDEX],
			_get_local_network_avatar_data()
		)

	if game.current_round.state != Round.State.SETUP:
		game.players[HUMAN_PLAYER_INDEX].display_name = configured_player_names[HUMAN_PLAYER_INDEX]
		_save_current_session()
		_refresh_ui()

	if is_pause_menu_open:
		_build_pause_menu_content()
		return

	_build_main_menu_content()


func _show_account_menu() -> void:
	account_menu_is_open = true
	menu_overlay.visible = true
	_clear_children(menu_content)
	if mobile_table_layout:
		mobile_reading_page = false
		mobile_compact_menu = true
		_refresh_menu_presentation(true)
		menu_scroll.scroll_vertical = 0
	_add_menu_title("Аккаунт Project Joker", "Один профиль для Android, itch.io и будущей Steam-версии")
	account_status_label = Label.new()
	account_status_label.name = "AccountStatusLabel"
	account_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	account_status_label.add_theme_font_size_override("font_size", 24 if mobile_table_layout else 16)
	account_status_label.add_theme_color_override("font_color", Color(0.82, 0.9, 0.82, 1.0))
	account_status_label.text = remote_enet_match.status_text if remote_enet_match != null else tr("Сетевой модуль недоступен.")
	menu_content.add_child(account_status_label)

	if not remote_account_id.is_empty():
		_add_menu_label("ID аккаунта: %s" % remote_account_id, 17, Color(0.97, 0.86, 0.55, 1.0))
		_add_menu_label("Этот ID можно показывать друзьям. Токен устройства никогда никому не отправляй.", 14, Color(0.72, 0.85, 0.76, 1.0))
		_add_menu_button("Скопировать ID", _on_copy_account_id_pressed)
	else:
		_add_menu_label("При первом подключении сервер бесплатно создаст постоянный аккаунт.", 16, Color(0.72, 0.85, 0.76, 1.0))

	if not remote_account_recovery_code.is_empty():
		_add_menu_label("Код восстановления: %s" % remote_account_recovery_code, 17, Color(0.97, 0.86, 0.55, 1.0))
		_add_menu_label("Сохрани его отдельно. Тот, кто знает ID и этот код, сможет войти в аккаунт.", 14, Color(0.95, 0.7, 0.52, 1.0))
		_add_menu_button("Скопировать код", _on_copy_account_recovery_pressed)

	if remote_enet_match != null and remote_enet_match.is_account_connected():
		var account_state: Dictionary = remote_enet_match.get_account_state()
		_add_menu_label(
			"XP: %d · завершено матчей: %d" % [int(account_state.get("xp", 0)), int(account_state.get("completed_matches", 0))],
			16,
			Color(0.72, 0.85, 0.76, 1.0)
		)
		_add_menu_label(
			"Рейтинг: %d · рейтинговых матчей: %d" % [int(account_state.get("rating", 1000)), int(account_state.get("ranked_matches", 0))],
			16,
			Color(0.97, 0.86, 0.55, 1.0)
		)
		var current_xp := int(account_state.get("xp", 0))
		var inventory: Dictionary = account_state.get("inventory", {})
		_add_menu_label(
			"Инвентарь: рубашки %d · аватары %d · темы %d" % [
				(inventory.get("card_backs", []) as Array).size(),
				(inventory.get("avatars", []) as Array).size(),
				(inventory.get("table_themes", []) as Array).size()
			],
			14,
			Color(0.72, 0.85, 0.76, 1.0)
		)
		_add_menu_label(
			"Реакции %d · подарки %d · папки звуков %d" % [
				(inventory.get("reactions", []) as Array).size(),
				(inventory.get("gifts", []) as Array).size(),
				(inventory.get("soundbar_folders", []) as Array).size()
			],
			14,
			Color(0.72, 0.85, 0.76, 1.0)
		)
		var next_reward: Dictionary = account_state.get("next_reward", {})
		if not next_reward.is_empty():
			var next_reward_xp := int(next_reward.get("xp", current_xp))
			_add_menu_label("До следующего набора наград: %d XP" % maxi(0, next_reward_xp - current_xp), 14, Color(0.72, 0.85, 0.76, 1.0))
		else:
			_add_menu_label("Все постоянные награды открыты.", 14, Color(0.97, 0.86, 0.55, 1.0))
		_add_menu_button("Выпустить новый код восстановления", _on_rotate_account_recovery_pressed)
	else:
		_add_menu_button("Подключить аккаунт", _on_connect_account_pressed, true)
		if not remote_account_id.is_empty():
			_add_menu_button("Создать новый аккаунт", _show_new_account_confirmation)
	_add_menu_button("Награды и инвентарь", _show_rewards_inventory_menu)

	_add_menu_spacer(10.0)
	_add_menu_label("Войти в существующий аккаунт на этом устройстве", 17, Color(0.97, 0.86, 0.55, 1.0))
	account_id_input = LineEdit.new()
	account_id_input.name = "AccountIdInput"
	account_id_input.placeholder_text = "PJ-XXXXXXXXXXXXXXXX"
	account_id_input.text = remote_account_id
	account_id_input.max_length = 19
	account_id_input.custom_minimum_size.y = 48.0
	menu_content.add_child(account_id_input)
	account_recovery_input = LineEdit.new()
	account_recovery_input.name = "AccountRecoveryInput"
	account_recovery_input.placeholder_text = "XXXX-XXXX-XXXX-XXXX-XXXX-XXXX-XXXX-XXXX"
	account_recovery_input.max_length = 39
	account_recovery_input.secret = true
	account_recovery_input.custom_minimum_size.y = 48.0
	menu_content.add_child(account_recovery_input)
	_add_menu_button("Восстановить аккаунт", _on_restore_account_pressed, true)
	_add_menu_button("Назад к профилю", _show_profile_menu)
	if mobile_table_layout:
		_prepare_mobile_menu_fields(menu_content)
		_queue_menu_panel_fit()


func _show_rewards_inventory_menu() -> void:
	account_menu_is_open = false
	menu_overlay.visible = true
	_clear_children(menu_content)
	_begin_mobile_reading_page()
	if mobile_table_layout:
		mobile_compact_menu = true
	_refresh_menu_presentation(true)
	menu_scroll.scroll_vertical = 0
	_add_menu_title("Награды и инвентарь", "Играй, получай XP и навсегда открывай оформление и реакции")

	var is_connected: bool = remote_enet_match != null and remote_enet_match.is_account_connected()
	var account_state: Dictionary = remote_enet_match.get_account_state() if is_connected else {}
	var current_xp := maxi(0, int(account_state.get("xp", 0)))
	var inventory: Dictionary = account_state.get("inventory", RewardCatalogResource.create_inventory_for_xp(current_xp))
	if not is_connected:
		_add_menu_label("Предпросмотр стартового набора. Подключи аккаунт, чтобы сервер сохранял прогресс.", 14, Color(0.95, 0.7, 0.52, 1.0))

	var next_reward: Dictionary = account_state.get("next_reward", RewardCatalogResource.get_next_reward(current_xp))
	_add_reward_progress(current_xp, next_reward)

	var category_grid := GridContainer.new()
	category_grid.name = "RewardInventoryGrid"
	category_grid.columns = 2 if mobile_table_layout else 3
	category_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	category_grid.add_theme_constant_override("h_separation", 16 if mobile_table_layout else 12)
	category_grid.add_theme_constant_override("v_separation", 16 if mobile_table_layout else 12)
	menu_content.add_child(category_grid)

	var category_specs := [
		[RewardCatalogResource.CATEGORY_CARD_BACKS, "Рубашки карт"],
		[RewardCatalogResource.CATEGORY_AVATARS, "Аватары"],
		[RewardCatalogResource.CATEGORY_TABLE_THEMES, "Темы стола"],
		[RewardCatalogResource.CATEGORY_REACTIONS, "Смайлики"],
		[RewardCatalogResource.CATEGORY_GIFTS, "Подарки"],
		[RewardCatalogResource.CATEGORY_SOUNDBAR_FOLDERS, "Папки саундбара"]
	]
	for category_spec in category_specs:
		var category := str(category_spec[0])
		var unlocked_items: Array = inventory.get(category, [])
		category_grid.add_child(_create_reward_inventory_tile(
			str(category_spec[1]),
			unlocked_items.size(),
			_get_reward_category_total(category),
			_get_next_category_reward_xp(category, current_xp)
		))

	if next_reward.is_empty():
		_add_menu_label("Все запланированные постоянные награды уже открыты.", 16, Color(0.97, 0.86, 0.55, 1.0))
	else:
		_add_menu_label(
			"Следующий набор: %s" % _format_reward_items(next_reward.get("items", [])),
			16,
			Color(0.97, 0.86, 0.55, 1.0)
		)
	_add_menu_button("Назад к аккаунту", _show_account_menu, true)
	_queue_menu_panel_fit()


func _add_reward_progress(current_xp: int, next_reward: Dictionary) -> void:
	var previous_threshold := 0
	var next_threshold := current_xp
	if not next_reward.is_empty():
		next_threshold = int(next_reward.get("xp", current_xp))
		for reward in RewardCatalogResource.get_all_rewards():
			var threshold := int(reward.get("xp", 0))
			if threshold <= current_xp:
				previous_threshold = maxi(previous_threshold, threshold)
	else:
		previous_threshold = current_xp

	var progress_label := Label.new()
	progress_label.text = (
		"%d XP · до следующего набора %d XP" % [current_xp, maxi(0, next_threshold - current_xp)]
		if not next_reward.is_empty()
		else "%d XP · все награды открыты" % current_xp
	)
	progress_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	progress_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	progress_label.add_theme_font_override("font", menu_button_font)
	progress_label.add_theme_font_size_override("font_size", 28 if mobile_table_layout else 18)
	progress_label.add_theme_color_override("font_color", _get_menu_palette().heading)
	menu_content.add_child(progress_label)

	var progress := ProgressBar.new()
	progress.name = "RewardProgressBar"
	progress.show_percentage = false
	progress.min_value = float(previous_threshold)
	progress.max_value = float(maxi(previous_threshold + 1, next_threshold))
	progress.value = float(current_xp if not next_reward.is_empty() else progress.max_value)
	progress.custom_minimum_size.y = 42.0 if mobile_table_layout else 28.0
	var palette := _get_menu_palette()
	progress.add_theme_stylebox_override("background", _create_flat_style(Color(palette.field, 0.95), Color(palette.border, 0.9), 2, 8, 2))
	progress.add_theme_stylebox_override("fill", _create_flat_style(Color(palette.border_bright, 0.95), palette.glow, 1, 8, 2))
	menu_content.add_child(progress)


func _create_reward_inventory_tile(title_text: String, unlocked_count: int, total_count: int, next_xp: int) -> PanelContainer:
	var palette := _get_menu_palette()
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(0.0, 148.0 if mobile_table_layout else 112.0)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.add_theme_stylebox_override("panel", _create_flat_style(Color(palette.panel_deep, 0.92), Color(palette.border, 0.92), 2, 10, 14))
	var column := VBoxContainer.new()
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	column.add_theme_constant_override("separation", 6)
	panel.add_child(column)

	var title_label := Label.new()
	title_label.text = tr(title_text)
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title_label.add_theme_font_override("font", menu_button_font)
	title_label.add_theme_font_size_override("font_size", 27 if mobile_table_layout else 19)
	title_label.add_theme_color_override("font_color", palette.heading)
	column.add_child(title_label)

	var count_label := Label.new()
	count_label.text = tr("Открыто: %d из %d") % [unlocked_count, total_count]
	count_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	count_label.add_theme_font_override("font", menu_body_font)
	count_label.add_theme_font_size_override("font_size", 24 if mobile_table_layout else 16)
	count_label.add_theme_color_override("font_color", palette.text)
	column.add_child(count_label)

	var next_label := Label.new()
	next_label.text = tr("Всё открыто") if next_xp < 0 else tr("Следующая: %d XP") % next_xp
	next_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	next_label.add_theme_font_override("font", menu_body_font)
	next_label.add_theme_font_size_override("font_size", 21 if mobile_table_layout else 14)
	next_label.add_theme_color_override("font_color", palette.secondary)
	column.add_child(next_label)
	return panel


func _get_reward_category_total(category: String) -> int:
	var total := (RewardCatalogResource.STARTER_INVENTORY.get(category, []) as Array).size()
	for reward in RewardCatalogResource.get_all_rewards():
		if str(reward.get("category", "")) == category:
			total += 1
	return total


func _get_next_category_reward_xp(category: String, current_xp: int) -> int:
	for reward in RewardCatalogResource.get_all_rewards():
		if str(reward.get("category", "")) == category and int(reward.get("xp", 0)) > current_xp:
			return int(reward.get("xp", 0))
	return -1


func _format_reward_items(items: Array) -> String:
	var counts := {}
	for reward in items:
		var category := str((reward as Dictionary).get("category", ""))
		counts[category] = int(counts.get(category, 0)) + 1
	var labels := {
		RewardCatalogResource.CATEGORY_CARD_BACKS: "рубашки",
		RewardCatalogResource.CATEGORY_AVATARS: "аватары",
		RewardCatalogResource.CATEGORY_TABLE_THEMES: "темы стола",
		RewardCatalogResource.CATEGORY_REACTIONS: "реакции",
		RewardCatalogResource.CATEGORY_GIFTS: "подарки",
		RewardCatalogResource.CATEGORY_SOUNDBAR_FOLDERS: "папки звуков"
	}
	var parts: Array[String] = []
	for category in RewardCatalogResource.CATEGORY_ORDER:
		if int(counts.get(category, 0)) > 0:
			parts.append("%s: %d" % [tr(str(labels.get(category, category))), int(counts[category])])
	return " · ".join(parts)


func _on_connect_account_pressed() -> void:
	if remote_enet_match == null:
		return
	var host := _prepare_remote_game_server_host()
	if host.is_empty():
		if is_instance_valid(account_status_label):
			account_status_label.text = tr("REMOTE_LAN_TEST_ADDRESS")
		return
	remote_enet_match.account_avatar_index = configured_avatar_indices[HUMAN_PLAYER_INDEX] if configured_avatar_indices[HUMAN_PLAYER_INDEX] < BUILT_IN_AVATAR_COUNT else 0
	remote_enet_match.start_client(
		host,
		REMOTE_GAME_SERVER_PORT,
		configured_player_names[HUMAN_PLAYER_INDEX],
		remote_enet_session_token,
		remote_enet_saved_lobby_id,
		remote_account_device_token,
		"",
		"",
		remote_account_id
	)
	if is_instance_valid(account_status_label):
		account_status_label.text = tr("Подключаю аккаунт к серверу…")


func _on_restore_account_pressed() -> void:
	if remote_enet_match == null or not is_instance_valid(account_id_input) or not is_instance_valid(account_recovery_input):
		return
	if _get_remote_game_server_host().is_empty():
		account_status_label.text = tr("REMOTE_LAN_TEST_ADDRESS")
		return
	var recovery_id := account_id_input.text.strip_edges()
	var recovery_code := account_recovery_input.text.strip_edges()
	if recovery_id.is_empty() or recovery_code.is_empty():
		account_status_label.text = tr("Введи ID аккаунта и полный код восстановления.")
		return
	var host := _prepare_remote_game_server_host()
	remote_account_recovery_code = recovery_code
	remote_enet_match.start_client(
		host,
		REMOTE_GAME_SERVER_PORT,
		configured_player_names[HUMAN_PLAYER_INDEX],
		"",
		0,
		"",
		recovery_id,
		recovery_code
	)
	account_status_label.text = tr("Проверяю код восстановления…")


func _on_rotate_account_recovery_pressed() -> void:
	if remote_enet_match != null and remote_enet_match.rotate_account_recovery_code():
		remote_account_recovery_code = ""
		if is_instance_valid(account_status_label):
			account_status_label.text = tr("Создаю новый код восстановления…")


func _show_new_account_confirmation() -> void:
	account_menu_is_open = false
	_clear_children(menu_content)
	_add_menu_title("Новый аккаунт", "Сохранённый вход на этом устройстве будет заменён")
	_add_menu_label(
		"Продолжай только если сохранил ID и код восстановления старого аккаунта. Иначе вернуть его будет невозможно.",
		16,
		Color(0.95, 0.7, 0.52, 1.0)
	)
	_add_menu_button("Нет, вернуться", _show_account_menu, true)
	_add_menu_button("Да, создать новый аккаунт", _confirm_create_new_account)


func _confirm_create_new_account() -> void:
	remote_account_id = ""
	remote_account_device_token = ""
	remote_account_recovery_code = ""
	remote_enet_session_token = ""
	remote_enet_saved_lobby_id = 0
	_save_persistent_settings()
	account_menu_is_open = true
	if remote_enet_match != null and remote_enet_match.is_running():
		remote_enet_match.create_new_account()
	else:
		_on_connect_account_pressed()
	_show_account_menu()


func _on_copy_account_id_pressed() -> void:
	if not remote_account_id.is_empty():
		DisplayServer.clipboard_set(remote_account_id)


func _on_copy_account_recovery_pressed() -> void:
	if not remote_account_recovery_code.is_empty():
		DisplayServer.clipboard_set(remote_account_recovery_code)


func _create_profile_avatar_file_dialog() -> void:
	profile_avatar_file_dialog = FileDialog.new()
	profile_avatar_file_dialog.name = "ProfileAvatarFileDialog"
	profile_avatar_file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	profile_avatar_file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	profile_avatar_file_dialog.use_native_dialog = true
	profile_avatar_file_dialog.display_mode = FileDialog.DISPLAY_THUMBNAILS
	profile_avatar_file_dialog.add_theme_constant_override("thumbnail_size", 128)
	profile_avatar_file_dialog.filters = PackedStringArray(["*.png,*.jpg,*.jpeg,*.webp;Изображения"])
	profile_avatar_file_dialog.file_selected.connect(_on_profile_avatar_file_selected)
	add_child(profile_avatar_file_dialog)


func _create_bug_report_file_dialog() -> void:
	bug_report_file_dialog = FileDialog.new()
	bug_report_file_dialog.name = "BugReportFileDialog"
	bug_report_file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	bug_report_file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	bug_report_file_dialog.use_native_dialog = true
	bug_report_file_dialog.filters = PackedStringArray(["*.%s;Отчёт Project Joker" % BUG_REPORT_FILE_EXTENSION])
	bug_report_file_dialog.file_selected.connect(_on_bug_report_file_selected)
	add_child(bug_report_file_dialog)


func _open_bug_report_file_dialog() -> void:
	if is_bug_report_review_mode:
		return

	if bug_report_file_dialog != null:
		bug_report_file_dialog.popup_centered_ratio(0.75)


func _on_bug_report_file_selected(report_path: String) -> void:
	if _load_bug_report_from_path(report_path):
		is_pause_menu_open = false
		_hide_main_menu()
		_refresh_ui()
		return

	_build_main_menu_content()


func _on_save_bug_report_pressed() -> void:
	if game.current_round.state == Round.State.SETUP:
		if is_instance_valid(bug_report_status_label):
			bug_report_status_label.text = "Сначала начни или продолжи партию."
		return

	var report_directory := _ensure_bug_report_directory()
	if report_directory.is_empty():
		if is_instance_valid(bug_report_status_label):
			bug_report_status_label.text = "Не удалось создать папку для отчётов."
		return

	var description := ""
	if is_instance_valid(bug_report_description_input):
		description = bug_report_description_input.text.strip_edges()

	var timestamp := Time.get_datetime_string_from_system(false, true).replace(":", "-").replace(" ", "_")
	var report_file_name := "ProjectJoker_report_%s.%s" % [timestamp, BUG_REPORT_FILE_EXTENSION]
	var report_path := report_directory.path_join(report_file_name)
	var report_file := FileAccess.open(report_path, FileAccess.WRITE)
	if report_file == null:
		if is_instance_valid(bug_report_status_label):
			bug_report_status_label.text = "Не удалось сохранить файл отчёта."
		return

	var report_data := {
		"format": "project_joker_bug_report",
		"report_version": BUG_REPORT_FORMAT_VERSION,
		"game_version": GAME_VERSION,
		"created_at": Time.get_datetime_string_from_system(false, true),
		"description": description,
		"timeline": bug_report_timeline.duplicate(true),
		"session": _create_session_save_data()
	}
	report_file.store_var(report_data, false)
	_save_bug_report_summary(report_directory, timestamp, description)

	if is_instance_valid(bug_report_status_label):
		bug_report_status_label.text = "Отчёт сохранён: %s\nОтправь разработчику файл .%s и, если можешь, скриншот." % [report_file_name, BUG_REPORT_FILE_EXTENSION]


func _ensure_bug_report_directory() -> String:
	var report_directory := ProjectSettings.globalize_path(BUG_REPORT_DIRECTORY_PATH)
	if DirAccess.make_dir_recursive_absolute(report_directory) != OK:
		return ""

	return report_directory


func _open_bug_report_folder() -> void:
	var report_directory := _ensure_bug_report_directory()
	if report_directory.is_empty():
		if is_instance_valid(bug_report_status_label):
			bug_report_status_label.text = "Не удалось открыть папку отчётов."
		return

	OS.shell_open(report_directory)


func _save_bug_report_summary(report_directory: String, timestamp: String, description: String) -> void:
	var summary_path := report_directory.path_join("ProjectJoker_report_%s.txt" % timestamp)
	var summary_file := FileAccess.open(summary_path, FileAccess.WRITE)
	if summary_file == null:
		return

	var phase_text := phase_label.text if is_instance_valid(phase_label) else "—"
	var trump_text := trump_label.text if is_instance_valid(trump_label) else "—"
	var summary_lines := PackedStringArray([
		"Project Joker · отчёт об ошибке",
		"Версия игры: %s" % GAME_VERSION,
		"Создан: %s" % Time.get_datetime_string_from_system(false, true),
		"Этап: %s" % phase_text,
		"Козырь: %s" % trump_text,
		"Описание: %s" % (description if not description.is_empty() else "не указано"),
		"",
		"Последние действия:",
		"\n".join(recent_actions)
	])
	summary_file.store_string("\n".join(summary_lines))


func _capture_bug_report_timeline(label: String) -> void:
	if is_bug_report_review_mode or game.current_round.state == Round.State.SETUP:
		return

	bug_report_timeline.append({
		"label": label,
		"session": _create_session_save_data()
	})
	while bug_report_timeline.size() > BUG_REPORT_TIMELINE_LIMIT:
		bug_report_timeline.remove_at(0)


func _open_profile_avatar_file_dialog() -> void:
	if profile_avatar_file_dialog != null:
		profile_avatar_file_dialog.popup_centered_ratio(0.75)


func _on_profile_avatar_file_selected(source_path: String) -> void:
	var image: Image = Image.load_from_file(source_path)
	if image == null or image.is_empty():
		if is_instance_valid(profile_avatar_status_label):
			profile_avatar_status_label.text = tr("Не удалось прочитать картинку. Выбери PNG, JPG или WebP.")
		return

	var largest_side := maxi(image.get_width(), image.get_height())
	if largest_side > 512:
		var resize_scale := 512.0 / float(largest_side)
		var resized_width := maxi(1, roundi(float(image.get_width()) * resize_scale))
		var resized_height := maxi(1, roundi(float(image.get_height()) * resize_scale))
		image.resize(resized_width, resized_height, Image.INTERPOLATE_LANCZOS)

	var local_avatar_path := ProjectSettings.globalize_path(CUSTOM_PROFILE_AVATAR_PATH)
	var save_result: Error = image.save_png(local_avatar_path)
	if save_result != OK or not FileAccess.file_exists(CUSTOM_PROFILE_AVATAR_PATH):
		if is_instance_valid(profile_avatar_status_label):
			profile_avatar_status_label.text = tr("Не удалось сохранить личный аватар.")
		return

	pending_profile_avatar_path = CUSTOM_PROFILE_AVATAR_PATH
	if is_instance_valid(profile_avatar_selector):
		profile_avatar_selector.selected = CUSTOM_AVATAR_INDEX
	_update_profile_avatar_status()
	_update_profile_avatar_preview()


func _on_profile_avatar_selected(selected_index: int) -> void:
	if selected_index != CUSTOM_AVATAR_INDEX:
		pending_profile_avatar_path = ""
	_update_profile_avatar_status()
	_update_profile_avatar_preview()


func _on_reset_profile_avatar_pressed() -> void:
	pending_profile_avatar_path = ""
	if is_instance_valid(profile_avatar_selector):
		profile_avatar_selector.select(0)
	_update_profile_avatar_status()
	_update_profile_avatar_preview()


func _update_profile_avatar_status() -> void:
	if not is_instance_valid(profile_avatar_status_label):
		return

	if not pending_profile_avatar_path.is_empty():
		profile_avatar_status_label.text = tr("Личная картинка готова. Нажми «Сохранить профиль», чтобы применить её.")
	elif is_instance_valid(profile_avatar_selector) and profile_avatar_selector.selected == CUSTOM_AVATAR_INDEX:
		profile_avatar_status_label.text = tr("Сначала выбери файл PNG, JPG или WebP.")
	else:
		profile_avatar_status_label.text = tr("Используется один из встроенных авторских аватаров.")
	profile_avatar_status_label.visible = not mobile_table_layout or (is_instance_valid(profile_avatar_selector) and profile_avatar_selector.selected == CUSTOM_AVATAR_INDEX and pending_profile_avatar_path.is_empty())


func _update_profile_avatar_preview() -> void:
	if (
		not is_instance_valid(profile_avatar_preview)
		or not profile_avatar_preview.is_inside_tree()
		or not is_instance_valid(profile_avatar_preview_placeholder)
	):
		return

	var selected_avatar_index := 0
	if is_instance_valid(profile_avatar_selector):
		selected_avatar_index = clampi(profile_avatar_selector.selected, 0, CUSTOM_AVATAR_INDEX)

	var preview_path := _get_avatar_texture_path_for_index(selected_avatar_index, pending_profile_avatar_path)
	var preview_texture := _load_avatar_texture_from_path(preview_path)
	profile_avatar_preview.texture = preview_texture
	profile_avatar_preview_placeholder.visible = preview_texture == null
	profile_avatar_preview_placeholder.text = (
		tr("Выбери картинку").replace(" ", "\n")
		if selected_avatar_index == CUSTOM_AVATAR_INDEX
		else tr("Аватар не найден").replace(" ", "\n")
	)


func _create_profile_music_file_dialog() -> void:
	profile_music_file_dialog = FileDialog.new()
	profile_music_file_dialog.name = "ProfileMusicFileDialog"
	profile_music_file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILES
	profile_music_file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	profile_music_file_dialog.filters = PackedStringArray([
		"*.mp3;MP3",
		"*.ogg;Ogg Vorbis",
		"*.wav;WAV"
	])
	profile_music_file_dialog.files_selected.connect(_on_profile_music_files_selected)
	profile_music_file_dialog.dir_selected.connect(_on_profile_music_directory_selected)
	add_child(profile_music_file_dialog)


func _show_music_profile_menu() -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Музыка профиля", "Собери личный плейлист: он появится в плеере рядом с темами игры")
	_add_menu_label("Поддерживаются MP3, Ogg Vorbis и WAV до 40 МБ каждый. Файлы остаются на твоём компьютере: если переместить файл, игра просто пропустит его.", 14, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(10.0)

	profile_music_status_label = Label.new()
	profile_music_status_label.add_theme_font_size_override("font_size", 16)
	profile_music_status_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	profile_music_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	menu_content.add_child(profile_music_status_label)
	_update_profile_music_status()

	var playlist_scroll := ScrollContainer.new()
	playlist_scroll.custom_minimum_size = Vector2(0.0, 180.0)
	playlist_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	playlist_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	menu_content.add_child(playlist_scroll)
	_apply_minimal_scrollbar_style(playlist_scroll, true)

	profile_music_playlist_container = VBoxContainer.new()
	profile_music_playlist_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	profile_music_playlist_container.add_theme_constant_override("separation", 6)
	playlist_scroll.add_child(profile_music_playlist_container)
	_refresh_profile_music_playlist()

	_add_menu_spacer(8.0)
	_add_menu_button("Добавить файлы", _open_profile_music_file_dialog, true)
	_add_menu_button("Добавить папку с музыкой", _on_profile_music_folder_pressed)
	_add_menu_button("Очистить плейлист", _on_clear_profile_music_pressed)
	_add_menu_button("Назад к профилю", _show_profile_menu)


func _open_profile_music_file_dialog() -> void:
	is_music_file_dialog_opened_from_table = false
	_open_music_files_dialog()


func _on_music_add_pressed() -> void:
	is_music_file_dialog_opened_from_table = true
	_open_music_files_dialog()


func _on_profile_music_folder_pressed() -> void:
	is_music_file_dialog_opened_from_table = false
	_open_music_folder_dialog()


func _on_music_popup_folder_pressed() -> void:
	is_music_file_dialog_opened_from_table = true
	_open_music_folder_dialog()


func _open_music_files_dialog() -> void:
	if profile_music_file_dialog != null:
		profile_music_file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_FILES
		profile_music_file_dialog.popup_centered_ratio(0.75)


func _open_music_folder_dialog() -> void:
	if profile_music_file_dialog != null:
		profile_music_file_dialog.file_mode = FileDialog.FILE_MODE_OPEN_DIR
		profile_music_file_dialog.popup_centered_ratio(0.75)


func _on_profile_music_files_selected(selected_paths: PackedStringArray) -> void:
	var opened_from_table := is_music_file_dialog_opened_from_table
	is_music_file_dialog_opened_from_table = false
	var paths_to_add: Array[String] = []
	for selected_path in selected_paths:
		paths_to_add.append(selected_path)
	_add_custom_music_paths(paths_to_add, opened_from_table)


func _on_profile_music_directory_selected(selected_directory: String) -> void:
	var opened_from_table := is_music_file_dialog_opened_from_table
	is_music_file_dialog_opened_from_table = false
	var directory := DirAccess.open(selected_directory)
	if directory == null:
		_report_music_import(tr("MUSIC_IMPORT_FOLDER_FAILED"), opened_from_table)
		return

	var paths_to_add: Array[String] = []
	for file_name in directory.get_files():
		var file_path := selected_directory.path_join(file_name)
		if file_path.get_extension().to_lower() in ["mp3", "ogg", "wav"]:
			paths_to_add.append(file_path)
	paths_to_add.sort()

	if paths_to_add.is_empty():
		_report_music_import(tr("MUSIC_IMPORT_NO_FILES"), opened_from_table)
		return

	_add_custom_music_paths(paths_to_add, opened_from_table)


func _add_custom_music_paths(paths_to_add: Array[String], opened_from_table: bool) -> void:
	var added_paths: Array[String] = []
	var skipped_count := 0

	for music_path in paths_to_add:
		if custom_music_paths.has(music_path) or not _is_custom_music_path_supported(music_path):
			skipped_count += 1
			continue

		custom_music_paths.append(music_path)
		available_custom_music_paths.append(music_path)
		added_paths.append(music_path)

	if added_paths.is_empty():
		_report_music_import(tr("MUSIC_IMPORT_NO_NEW_TRACKS"), opened_from_table)
		return

	var first_added_path: String = added_paths[0]
	loaded_custom_music_path = ""
	custom_music_stream = null
	music_track_index = MUSIC_TRACK_COUNT + available_custom_music_paths.find(first_added_path)
	music_is_paused = false
	music_playback_position = 0.0
	music_playlist_page = 0
	music_playlist_search_query = ""
	_apply_selected_music_track()
	if not menu_overlay.visible:
		_start_background_music()
	_save_persistent_settings()
	_update_profile_music_status()
	_refresh_profile_music_playlist()
	_refresh_music_player()
	_refresh_music_controls_popup()

	var summary := tr("MUSIC_IMPORT_SUMMARY") % [added_paths.size(), skipped_count]
	_report_music_import(summary, opened_from_table)


func _report_music_import(status: String, opened_from_table: bool) -> void:
	if not opened_from_table and is_instance_valid(profile_music_status_label) and profile_music_status_label.is_inside_tree():
		profile_music_status_label.text = status
		return

	last_music_import_status = status
	_open_music_controls_popup()


func _on_clear_profile_music_pressed() -> void:
	custom_music_paths.clear()
	available_custom_music_paths.clear()
	loaded_custom_music_path = ""
	custom_music_stream = null
	music_playlist_page = 0
	music_playlist_search_query = ""
	last_music_import_status = tr("MUSIC_CUSTOM_PLAYLIST_CLEARED")
	if music_track_index >= MUSIC_TRACK_COUNT:
		music_track_index = 0
	_apply_selected_music_track()
	_save_persistent_settings()
	_update_profile_music_status()
	_refresh_profile_music_playlist()
	_refresh_music_player()
	_refresh_music_controls_popup()


func _on_remove_profile_music_pressed(track_path: String) -> void:
	custom_music_paths.erase(track_path)
	available_custom_music_paths.erase(track_path)
	if loaded_custom_music_path == track_path:
		loaded_custom_music_path = ""
		custom_music_stream = null
	_ensure_valid_music_track_index()
	music_playlist_page = 0
	_apply_selected_music_track()
	_save_persistent_settings()
	_update_profile_music_status()
	_refresh_profile_music_playlist()
	_refresh_music_player()
	_refresh_music_controls_popup()


func _update_profile_music_status() -> void:
	if not is_instance_valid(profile_music_status_label):
		return

	if custom_music_paths.is_empty():
		profile_music_status_label.text = tr("Сейчас доступны только три встроенные темы игры.")
		return

	var available_track_count := _get_available_custom_music_paths().size()
	profile_music_status_label.text = tr("В плейлисте: %d · доступны сейчас: %d.") % [custom_music_paths.size(), available_track_count]


func _refresh_profile_music_playlist() -> void:
	if not is_instance_valid(profile_music_playlist_container):
		return

	_clear_children(profile_music_playlist_container)
	if custom_music_paths.is_empty():
		var empty_label := Label.new()
		empty_label.text = tr("Личных треков пока нет.")
		empty_label.add_theme_font_size_override("font_size", 15)
		empty_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
		profile_music_playlist_container.add_child(empty_label)
		return

	var preview_count := mini(custom_music_paths.size(), PROFILE_PLAYLIST_PREVIEW_COUNT)
	for preview_index in preview_count:
		var track_path: String = custom_music_paths[preview_index]
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		profile_music_playlist_container.add_child(row)

		var track_label := Label.new()
		track_label.text = "♫ %s%s" % [
			_shorten_music_title(track_path.get_file()),
			"" if _is_custom_music_path_supported(track_path) else tr(" — файл не найден")
		]
		track_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		track_label.clip_text = true
		track_label.tooltip_text = track_path
		track_label.add_theme_font_size_override("font_size", 15)
		track_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0) if _is_custom_music_path_supported(track_path) else Color(0.9, 0.66, 0.48, 1.0))
		row.add_child(track_label)

		var remove_button := Button.new()
		remove_button.text = tr("Убрать")
		remove_button.custom_minimum_size = Vector2(82.0, 32.0)
		remove_button.add_theme_font_size_override("font_size", 14)
		remove_button.pressed.connect(_on_remove_profile_music_pressed.bind(track_path))
		row.add_child(remove_button)

	if custom_music_paths.size() > preview_count:
		var remaining_label := Label.new()
		remaining_label.text = tr("…ещё %d треков. Полный список с поиском — в плеере за столом.") % (custom_music_paths.size() - preview_count)
		remaining_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		remaining_label.add_theme_font_size_override("font_size", 14)
		remaining_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
		profile_music_playlist_container.add_child(remaining_label)


func _show_rules_menu(return_to_tutorial := false) -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_begin_mobile_reading_page()
	_add_menu_title("Правила партии", "")
	_add_menu_label("• В обычных, тёмных и бескозырных раздачах игроки заказывают число взяток. Последний заказ не может уравнять сумму заказов с числом карт.", 16)
	_add_menu_label("Подсчёт очков", 19, Color(0.97, 0.86, 0.55, 1.0))
	_add_menu_label("• Обычная: точный заказ больше 0 — +10 × заказ; недобор — −10 × недобор; перебор — +1 × лишняя взятка; 0/0 — +5.", 16)
	_add_menu_label("• Тёмная: точный заказ больше 0 — +15 × заказ; недобор — −10 × недобор; перебор — +1 × лишняя взятка; 0/0 — +50.", 16)
	_add_menu_label("• Бескозырка: точный заказ больше 0 — +15 × заказ; недобор — −10 × недобор; перебор — +1 × лишняя взятка; 0/0 — +5.", 16)
	_add_menu_label("• Золотая: заказов нет; ноль взяток — −50, иначе +20 за каждую взятку.", 16)
	_add_menu_label("• Мизерная: заказов нет; ноль взяток — +50, иначе −20 за каждую взятку.", 16)
	_add_menu_label("• Важно: при недоборе или переборе очки не складываются с наградой за точный заказ. Например, заказ 2 и взято 3 — это +1, а не +21.", 16, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_label("• Джокер можно использовать как сильнейшую карту или как сброс; при первом ходе он позволяет объявить масть и условие розыгрыша.", 16)
	_add_menu_label("• При равенстве очков выше место у игрока, который точнее выполнил заказы за всю партию.", 16)
	_add_menu_spacer(8.0)
	_add_menu_button("Назад", _show_tutorial_menu if return_to_tutorial else _return_from_menu_subpage)


func _show_tutorial_menu() -> void:
	if menu_overlay != null:
		menu_overlay.visible = true
	_clear_children(menu_content)
	_begin_mobile_reading_page()
	_add_menu_title("Обучение", "" if mobile_table_layout else "Короткие подсказки помогают освоиться за столом и не блокируют игру")
	if mobile_table_layout:
		_add_menu_label(tr("MOBILE_CARD_GESTURES"), 22)
	_add_settings_toggle(
		"TutorialHintsToggle",
		"Подсказки во время игры",
		"Показывает на столе короткие пояснения к текущему этапу и доступным действиям.",
		tutorial_enabled,
		_on_tutorial_toggled
	)
	_add_menu_spacer(8.0)
	_add_menu_label("• Заказы: перед розыгрышем назови, сколько взяток планируешь взять.", 16)
	_add_menu_label("• Розыгрыш: если масть захода есть на руке, её нужно положить. Если масти нет — действуют правила козыря и Джокера.", 16)
	_add_menu_label("• Джокер: при первом ходе можно объявить масть и условие; в середине взятки он может забирать или быть сбросом.", 16)
	_add_menu_label("• После раздачи сверяй заказ, взятые карты и очки в итогах справа или в расписке.", 16)
	_add_menu_spacer(10.0)
	_add_menu_button("Правила игры", _show_rules_menu.bind(true))
	_add_menu_button("Назад", _return_from_menu_subpage, true)
	_refresh_tutorial_panel()


func _show_settings_menu() -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title(tr("SETTINGS_TITLE"), tr("SETTINGS_SUBTITLE"))
	_add_menu_spacer(14.0)
	_add_menu_button(tr("SETTINGS_SOUND"), _show_sound_settings_menu)
	_add_menu_button(tr("SETTINGS_APPEARANCE"), _show_appearance_settings_menu)
	_add_menu_button(tr("SETTINGS_GAME"), _show_game_settings_menu)
	_add_menu_button(tr("SETTINGS_DISPLAY"), _show_display_settings_menu)
	_add_menu_button(tr("SETTINGS_LANGUAGE"), _show_language_settings_menu.bind(false))
	_add_menu_spacer(10.0)
	_add_menu_button(tr("MENU_BACK"), _return_from_menu_subpage)


func _show_language_settings_menu(first_launch := false) -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Оберіть мову · Choose language", "")
	_add_menu_spacer(10.0)
	for locale_code in SUPPORTED_INTERFACE_LOCALES:
		_add_menu_button(
			str(INTERFACE_LOCALE_NAMES.get(locale_code, locale_code)),
			_on_interface_locale_selected.bind(locale_code, first_launch),
			locale_code == interface_locale
		)
	if not first_launch:
		_add_menu_spacer(8.0)
		_add_menu_button(tr("MENU_BACK"), _show_settings_menu)


func _on_interface_locale_selected(locale_code: String, first_launch: bool, persist_selection := true) -> void:
	interface_locale = _normalize_interface_locale(locale_code)
	interface_locale_was_chosen = true
	TranslationServer.set_locale(interface_locale)
	if persist_selection:
		_save_persistent_settings()
	_refresh_localized_interface()
	if first_launch:
		_show_main_menu()
	else:
		_show_settings_menu()


func _normalize_interface_locale(locale_code: String) -> String:
	var normalized_locale := locale_code.strip_edges().replace("-", "_").to_lower()
	if normalized_locale.contains("_"):
		normalized_locale = normalized_locale.get_slice("_", 0)
	return normalized_locale if normalized_locale in SUPPORTED_INTERFACE_LOCALES else "en"


func _refresh_localized_interface() -> void:
	if not is_node_ready():
		return
	_relocalize_current_action_text()
	_relocalize_runtime_controls()
	if game != null:
		_refresh_ui()


func _relocalize_current_action_text() -> void:
	if game == null or game.current_round == null:
		return
	if pending_joker_card != null:
		action_text = tr("ACTION_CHOOSE_JOKER")
		return
	match game.current_round.state:
		Round.State.BIDDING:
			if game.current_round.current_player_index == HUMAN_PLAYER_INDEX:
				action_text = (
					tr("ACTION_DARK_BID")
					if _is_dark_round()
					else tr("ACTION_NO_TRUMP_BID")
					if _is_no_trump_round()
					else tr("ACTION_YOUR_BID")
				)
			elif game.current_round.current_player_index >= 0:
				action_text = tr("ACTION_PLAYER_BIDS") % game.players[game.current_round.current_player_index].display_name
		Round.State.PLAYING:
			var current_player_index := _get_current_player_index()
			if current_player_index == HUMAN_PLAYER_INDEX:
				action_text = tr("ACTION_YOUR_TURN")
			elif current_player_index >= 0 and current_player_index < game.players.size():
				action_text = tr("ACTION_PLAYER_TURN") % game.players[current_player_index].display_name
		Round.State.FINISHED:
			action_text = tr("ACTION_ROUND_FINISHED")
		_:
			action_text = tr("ACTION_PREPARING")


func _relocalize_runtime_controls() -> void:
	_relocalize_social_controls()
	if is_instance_valid(chat_panel):
		var chat_title := chat_panel.find_child("ChatTitle", true, false) as Label
		if is_instance_valid(chat_title):
			chat_title.text = tr("CHAT_TITLE")
	if is_instance_valid(chat_input):
		chat_input.placeholder_text = tr("CHAT_PLACEHOLDER")
	if is_instance_valid(chat_send_button):
		chat_send_button.text = tr("CHAT_SEND")
	if is_instance_valid(chat_status_label):
		chat_status_label.text = tr("CHAT_LIMIT")
	if is_instance_valid(chat_toggle_button):
		chat_toggle_button.tooltip_text = tr("CHAT_OPEN")
	if is_instance_valid(score_sheet_toggle_button):
		score_sheet_toggle_button.text = _get_score_sheet_button_text()
	if is_instance_valid(round_history_toggle_button):
		round_history_toggle_button.text = (
			tr("HISTORY_LAST_BUTTON")
			if match_history_mode == NetworkHost.HistoryMode.LAST_TRICK_ONLY
			else tr("HISTORY_BUTTON")
		)
	if is_instance_valid(hand_sort_by_suit_button):
		hand_sort_by_suit_button.text = tr("SORT_BY_SUIT")
	if is_instance_valid(hand_sort_trumps_left_button):
		hand_sort_trumps_left_button.text = tr("SORT_TRUMPS_LEFT")
	if is_instance_valid(undo_button):
		undo_button.text = tr("UNDO_MOVE")
	if is_instance_valid(mobile_sort_button):
		mobile_sort_button.text = tr("SORT_BY_SUIT" if hand_sort_mode == HandSortMode.BY_SUIT else "SORT_TRUMPS_LEFT")
	if is_instance_valid(mobile_bid_menu_button):
		mobile_bid_menu_button.text = tr("MOBILE_BID_BUTTON")
	if is_instance_valid(mobile_bid_popup):
		var mobile_bid_title := mobile_bid_popup.find_child("BidTitle", true, false) as Label
		if is_instance_valid(mobile_bid_title):
			mobile_bid_title.text = tr("MOBILE_BID_CHOOSE")
	if is_instance_valid(dealer_marker):
		dealer_marker.tooltip_text = tr("DEALER_TOOLTIP")
	if is_instance_valid(lead_marker):
		lead_marker.tooltip_text = tr("LEAD_TOOLTIP")
		var lead_label := lead_marker.get_child(0) as Label
		if is_instance_valid(lead_label):
			lead_label.text = tr("LEAD_MARKER")
	for turn_label in avatar_turn_labels:
		if is_instance_valid(turn_label):
			turn_label.text = tr("TURN_BADGE")
	_refresh_music_player()
	_refresh_music_controls_popup()


func _show_sound_settings_menu() -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Звук", "Отдельная громкость игровых эффектов и фоновой музыки")
	_add_menu_spacer(12.0)
	settings_sound_volume_value_label = _add_settings_volume_slider(
		"SoundVolumeSlider",
		"Звуки игры",
		sound_volume_percent,
		_on_sound_volume_slider_changed
	)
	settings_music_volume_value_label = _add_settings_volume_slider(
		"MusicVolumeSlider",
		"Музыка",
		music_volume_percent,
		_on_music_volume_slider_changed
	)
	_add_menu_spacer(14.0)
	_add_menu_button("Назад к настройкам", _show_settings_menu)


func _show_appearance_settings_menu() -> void:
	if mobile_table_layout:
		_mobile_settings().show_appearance()
		return
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Оформление", "Колода, сукно и окружение игрового стола")
	_add_menu_spacer(12.0)
	var deck_style_label := Label.new()
	deck_style_label.text = tr("Оформление карт")
	deck_style_label.add_theme_font_size_override("font_size", 18)
	deck_style_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(deck_style_label)

	var deck_style_selector := OptionButton.new()
	deck_style_selector.add_item(tr("Jumbo · четыре цвета"))
	deck_style_selector.add_item(tr("Классическая · четыре цвета"))
	deck_style_selector.add_item(tr("Компактная · четыре цвета"))
	deck_style_selector.add_item(tr("Jumbo · оригинальная (2 цвета)"))
	deck_style_selector.add_item(tr("Простая · первая версия"))
	deck_style_selector.add_item(tr("Классическая векторная · Full HD"))
	deck_style_selector.selected = card_deck_style
	deck_style_selector.custom_minimum_size = Vector2(0.0, 42.0)
	deck_style_selector.add_theme_font_size_override("font_size", 17)
	deck_style_selector.item_selected.connect(_on_card_deck_style_selected)
	menu_content.add_child(deck_style_selector)

	var deck_preview_label := Label.new()
	deck_preview_label.text = tr("Предпросмотр")
	deck_preview_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	deck_preview_label.add_theme_font_size_override("font_size", 15)
	deck_preview_label.add_theme_color_override("font_color", Color(0.97, 0.86, 0.55, 1.0))
	menu_content.add_child(deck_preview_label)

	card_deck_preview_container = HBoxContainer.new()
	card_deck_preview_container.alignment = BoxContainer.ALIGNMENT_CENTER
	card_deck_preview_container.add_theme_constant_override("separation", 8)
	menu_content.add_child(card_deck_preview_container)
	_refresh_card_deck_preview()

	var table_theme_label := Label.new()
	table_theme_label.text = tr("Оформление стола")
	table_theme_label.add_theme_font_size_override("font_size", 18)
	table_theme_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(table_theme_label)

	var felt_selector := OptionButton.new()
	felt_selector.name = "TableFeltThemeSelector"
	for felt_name in TABLE_FELT_NAMES:
		felt_selector.add_item(tr(felt_name))
	felt_selector.selected = table_felt_theme
	felt_selector.custom_minimum_size = Vector2(0.0, 42.0)
	felt_selector.add_theme_font_size_override("font_size", 17)
	felt_selector.item_selected.connect(_on_table_felt_theme_selected)
	menu_content.add_child(felt_selector)

	var surround_selector := OptionButton.new()
	surround_selector.name = "TableSurroundThemeSelector"
	for surround_name in TABLE_SURROUND_NAMES:
		surround_selector.add_item(tr(surround_name))
	surround_selector.selected = table_surround_theme
	surround_selector.custom_minimum_size = Vector2(0.0, 42.0)
	surround_selector.add_theme_font_size_override("font_size", 17)
	surround_selector.item_selected.connect(_on_table_surround_theme_selected)
	menu_content.add_child(surround_selector)

	table_theme_preview_surround = PanelContainer.new()
	table_theme_preview_surround.name = "TableThemePreview"
	table_theme_preview_surround.custom_minimum_size = Vector2(0.0, 126.0)
	menu_content.add_child(table_theme_preview_surround)
	var preview_margin := MarginContainer.new()
	preview_margin.add_theme_constant_override("margin_left", 28)
	preview_margin.add_theme_constant_override("margin_top", 20)
	preview_margin.add_theme_constant_override("margin_right", 28)
	preview_margin.add_theme_constant_override("margin_bottom", 20)
	table_theme_preview_surround.add_child(preview_margin)
	table_theme_preview_felt = Panel.new()
	table_theme_preview_felt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_margin.add_child(table_theme_preview_felt)
	_refresh_table_theme_preview()
	_add_menu_spacer(14.0)
	_add_menu_button("Назад к настройкам", _show_settings_menu)


func _show_game_settings_menu() -> void:
	if mobile_table_layout:
		_mobile_settings().show_game()
		return
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Игра", "Поведение ботов, подсказки и автоматические действия")
	_add_menu_spacer(12.0)
	var speed_label := Label.new()
	speed_label.text = tr("Скорость ходов ботов")
	speed_label.add_theme_font_size_override("font_size", 18)
	speed_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(speed_label)

	var speed_selector := OptionButton.new()
	speed_selector.add_item(tr("Медленно"))
	speed_selector.add_item(tr("Обычно"))
	speed_selector.add_item(tr("Быстро"))
	speed_selector.selected = bot_speed_index
	speed_selector.custom_minimum_size = Vector2(0.0, 42.0)
	speed_selector.add_theme_font_size_override("font_size", 17)
	speed_selector.item_selected.connect(_on_bot_speed_selected)
	menu_content.add_child(speed_selector)

	_add_settings_toggle(
		"SettingsTutorialToggle",
		"Режим обучения",
		"Показывает на столе подсказки по заказам, картам и этапам раздачи.",
		tutorial_enabled,
		_on_tutorial_toggled
	)
	_add_settings_toggle(
		"SettingsAutoTurnToggle",
		"Автоход · 45 секунд",
		"Если ты не ходишь 1 минуту 30 секунд, режим включится автоматически и останется активным. Отключить его можно здесь вручную.",
		auto_turn_enabled,
		_on_auto_turn_toggled
	)
	_add_menu_spacer(14.0)
	_add_menu_button("Назад к настройкам", _show_settings_menu)


func _show_display_settings_menu() -> void:
	if mobile_table_layout:
		_mobile_settings().show_display()
		return
	menu_overlay.visible = true
	_clear_children(menu_content)
	var palette := _get_menu_palette()
	_add_menu_title("Экран", "Параметры отображения игры")
	_add_menu_spacer(12.0)
	var ui_theme_label := Label.new()
	ui_theme_label.text = tr("Оформление интерфейса")
	ui_theme_label.add_theme_font_override("font", menu_button_font)
	ui_theme_label.add_theme_font_size_override("font_size", 18)
	ui_theme_label.add_theme_color_override("font_color", palette.text)
	menu_content.add_child(ui_theme_label)

	var ui_theme_selector := OptionButton.new()
	ui_theme_selector.name = "MenuUiThemeSelector"
	for ui_theme_name in MENU_UI_THEME_NAMES:
		ui_theme_selector.add_item(tr(ui_theme_name))
	ui_theme_selector.custom_minimum_size = Vector2(0.0, 44.0)
	ui_theme_selector.add_theme_font_size_override("font_size", 17)
	menu_content.add_child(ui_theme_selector)
	ui_theme_selector.selected = int(menu_ui_theme)
	ui_theme_selector.item_selected.connect(_on_menu_ui_theme_selected)
	_add_menu_label(
		"Меняет палитру меню. Игровой стол и карты не затрагиваются.",
		14,
		palette.secondary
	)
	_add_menu_spacer(12.0)


	var background_label := Label.new()
	background_label.text = tr("Фон главного меню")
	background_label.add_theme_font_override("font", menu_button_font)
	background_label.add_theme_font_size_override("font_size", 18)
	background_label.add_theme_color_override("font_color", palette.text)
	menu_content.add_child(background_label)

	var background_selector := OptionButton.new()
	background_selector.name = "MenuBackgroundThemeSelector"
	for background_name in MENU_BACKGROUND_THEME_NAMES:
		background_selector.add_item(tr(background_name))
	background_selector.selected = menu_background_theme
	background_selector.custom_minimum_size = Vector2(0.0, 42.0)
	background_selector.add_theme_font_size_override("font_size", 17)
	background_selector.item_selected.connect(_on_menu_background_theme_selected)
	menu_content.add_child(background_selector)
	_add_menu_label(
		"Автоматический режим использует системное время: день с 06:00 до 17:59, вечер — с 18:00 до 05:59.",
		14,
		palette.secondary
	)
	if not mobile_table_layout:
		_add_menu_spacer(14.0)
		_add_settings_toggle(
			"MusicPlayerVisibleToggle",
			"Показывать аудиоплеер",
			"Показывает или скрывает компактное управление фоновой музыкой на игровом экране.",
			not music_player_hidden,
			_on_music_player_display_toggled
		)
		_add_menu_spacer(10.0)
		_add_settings_toggle(
			"FullscreenToggle",
			"Полноэкранный режим",
			"Переключает игру между полноэкранным и развёрнутым оконным режимами.",
			DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN,
			_on_fullscreen_toggled
		)
	_add_menu_spacer(14.0)
	_add_menu_button("Назад к настройкам", _show_settings_menu, true)


func _show_final_session_menu() -> void:
	is_pause_menu_open = false
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Партия завершена", "Поздравляем — полный цикл из 32 раздач сыгран")
	_add_menu_label(_get_human_final_summary_text(), 18, Color(0.97, 0.86, 0.55, 1.0))
	_add_menu_label(_get_final_results_text(), 16, Color(0.91, 0.96, 0.91, 1.0))
	_add_menu_spacer(10.0)
	_add_menu_button("Открыть статистику", Callable(self, "_show_statistics_menu").bind(true))
	_add_menu_button("Сыграть ещё раз", _on_new_game_pressed, true)
	_add_menu_button("Вернуться в меню", _on_return_to_menu_pressed)


func _show_statistics_menu(return_to_final_menu := false, return_to_profile := false) -> void:
	statistics_return_to_final_menu = return_to_final_menu
	statistics_return_to_profile = return_to_profile
	_clear_children(menu_content)
	_ensure_current_season_statistics()
	if mobile_table_layout:
		_begin_mobile_reading_page()
		_refresh_menu_presentation(true)
		_add_menu_title("Рейтинг сезона", "")
		_add_menu_label(_get_current_season_name(), 38, Color(0.97, 0.86, 0.55, 1.0))
		_add_menu_label("В сезонный рейтинг входят только завершённые сетевые партии. Игры с ботами не влияют на позицию.", 32, Color(0.91, 0.96, 0.91, 1.0))
		_add_menu_spacer(18)
		_add_menu_label("Таблица всех онлайн-игроков появится здесь после подключения сезонного сервиса.", 32, Color(0.72, 0.85, 0.76, 1.0))
		_add_menu_spacer(22)
		_add_menu_button("Назад", _return_from_statistics_menu, true)
		_queue_menu_panel_fit()
		return
	_add_menu_title("Статистика", "Личные результаты и сезонный рейтинг")

	var season_games: int = int(local_statistics["season_games"])
	var season_wins: int = int(local_statistics["season_wins"])
	var season_losses: int = int(local_statistics["season_losses"])
	var season_mvp: int = int(local_statistics["season_mvp"])
	var season_points: float = float(local_statistics["season_points"])
	var season_total_games: int = maxi(season_games, int(local_statistics["season_total_games"]))
	var season_rating := _calculate_season_rating(season_points, season_games, season_mvp, season_total_games)
	_add_menu_label(_get_current_season_name(), 20, Color(0.97, 0.86, 0.55, 1.0))
	_add_menu_label(tr("SEASON_RATING_SUMMARY") % [season_rating, season_points, season_games, season_mvp], 18)
	_add_menu_label(tr("SEASON_WIN_LOSS") % [season_wins, season_losses], 16, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_label("Общее число игр сезона будет синхронизироваться между ПК и телефонами через сервер. До подключения сервера рейтинг показан предварительно.", 14, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(12.0)

	var completed_games: int = int(local_statistics["completed_games"])
	if completed_games <= 0:
		_add_menu_label("Пока нет завершённых партий. Статистика появится после полного цикла из 32 раздач.", 16, Color(0.72, 0.85, 0.76, 1.0))
	else:
		var wins: int = int(local_statistics["wins"])
		var win_rate := int(round(float(wins) * 100.0 / float(completed_games)))
		_add_menu_label(tr("Сыграно партий: %d") % completed_games, 20, Color(0.97, 0.86, 0.55, 1.0))
		_add_menu_label(tr("Победы: %d (%d%%)") % [wins, win_rate], 18)
		_add_menu_label(tr("Места: 2-е — %d · 3-е — %d · 4-е — %d") % [
			int(local_statistics["second_places"]),
			int(local_statistics["third_places"]),
			int(local_statistics["fourth_places"])
		], 16, Color(0.72, 0.85, 0.76, 1.0))

		if bool(local_statistics["has_best_score"]):
			_add_menu_label(tr("Лучший счёт: %d") % int(local_statistics["best_score"]), 18, Color(0.97, 0.86, 0.55, 1.0))

		_add_menu_spacer(10.0)
		_add_menu_label("Последняя партия", 18, Color(0.97, 0.86, 0.55, 1.0))
		var last_place: int = int(local_statistics["last_place"])
		var last_place_text := _get_place_text(last_place, bool(local_statistics["last_shared_place"]))
		_add_menu_label(tr("%s · счёт %d · точных заказов: %d") % [
			last_place_text,
			int(local_statistics["last_score"]),
			int(local_statistics["last_exact_orders"])
		], 16, Color(0.91, 0.96, 0.91, 1.0))

	_add_menu_spacer(14.0)
	_add_menu_button("Назад", _return_from_statistics_menu, true)


func _return_from_statistics_menu() -> void:
	if statistics_return_to_final_menu:
		_show_final_session_menu()
		return
	if statistics_return_to_profile:
		statistics_return_to_profile = false
		_show_profile_menu()
		return

	_return_from_menu_subpage()


func _get_current_season_key() -> String:
	var date_time := Time.get_datetime_dict_from_system()
	var month := int(date_time.get("month", 1))
	var season_id := "winter"
	if month >= 3 and month <= 5:
		season_id = "spring"
	elif month >= 6 and month <= 8:
		season_id = "summer"
	elif month >= 9 and month <= 11:
		season_id = "autumn"
	return "%d_%s" % [int(date_time.get("year", 2026)), season_id]


func _get_current_season_name() -> String:
	var month := int(Time.get_datetime_dict_from_system().get("month", 1))
	if month >= 3 and month <= 5:
		return tr("SEASON_SPRING")
	if month >= 6 and month <= 8:
		return tr("SEASON_SUMMER")
	if month >= 9 and month <= 11:
		return tr("SEASON_AUTUMN")
	return tr("SEASON_WINTER")


func _ensure_current_season_statistics() -> void:
	var current_key := _get_current_season_key()
	if str(local_statistics.get("season_key", "")) == current_key:
		return
	local_statistics["season_key"] = current_key
	local_statistics["season_games"] = 0
	local_statistics["season_wins"] = 0
	local_statistics["season_losses"] = 0
	local_statistics["season_mvp"] = 0
	local_statistics["season_points"] = 0.0
	local_statistics["season_total_games"] = 0


func _calculate_season_rating(points: float, player_games: int, mvp_count: int, total_season_games: int) -> float:
	if player_games <= 0 or total_season_games <= 0:
		return 0.0
	return (
		(points / float(player_games))
		* (0.1 * float(mvp_count) + 1.0)
		* ((float(player_games) / float(total_season_games)) * 1.3)
		* 100.0
	)


func _add_settings_volume_slider(
	slider_name: String,
	label_text: String,
	current_percent: int,
	callback: Callable
) -> Label:
	var palette := _get_menu_palette()
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	menu_content.add_child(row)

	var label := Label.new()
	label.text = tr(label_text)
	label.custom_minimum_size = Vector2(155.0, 40.0)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", menu_button_font)
	label.add_theme_font_size_override("font_size", 24 if mobile_table_layout else 18)
	label.add_theme_color_override("font_color", palette.text)
	row.add_child(label)

	var slider := HSlider.new()
	slider.name = slider_name
	slider.min_value = 0.0
	slider.max_value = 100.0
	slider.step = 1.0
	slider.value = clampi(current_percent, 0, 100)
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.custom_minimum_size = Vector2(240.0, 80.0 if mobile_table_layout else 40.0)
	slider.tooltip_text = "%s: 0–100%%" % tr(label_text)
	slider.value_changed.connect(callback)
	row.add_child(slider)

	var value_label := Label.new()
	value_label.text = "%d%%" % clampi(current_percent, 0, 100)
	value_label.custom_minimum_size = Vector2(58.0, 40.0)
	value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	value_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	value_label.add_theme_font_override("font", menu_body_font)
	value_label.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 17)
	value_label.add_theme_color_override("font_color", palette.heading)
	row.add_child(value_label)
	return value_label


func _add_settings_toggle(
	toggle_name: String,
	label_text: String,
	description_text: String,
	is_enabled: bool,
	callback: Callable
) -> BaseButton:
	if mobile_table_layout:
		return _mobile_settings().add_toggle(menu_content, toggle_name, label_text, description_text, is_enabled, callback)
	var palette := _get_menu_palette()
	var toggle := CheckButton.new()
	toggle.name = toggle_name
	toggle.text = tr(label_text)
	toggle.button_pressed = is_enabled
	toggle.custom_minimum_size = Vector2(0.0, 76.0 if mobile_table_layout else 38.0)
	toggle.add_theme_font_override("font", menu_button_font)
	toggle.add_theme_font_size_override("font_size", 24 if mobile_table_layout else 18)
	toggle.add_theme_color_override("font_color", palette.text)
	toggle.toggled.connect(callback)
	menu_content.add_child(toggle)

	_add_menu_label(description_text, 14, palette.secondary)
	return toggle


func _add_menu_title(title_text: String, subtitle_text: String) -> void:
	if mobile_table_layout:
		_refresh_menu_presentation(true)
		menu_scroll.scroll_vertical = 0
		call_deferred("_prepare_mobile_menu_fields", menu_content)
	var palette := _get_menu_palette()
	var title_label := Label.new()
	title_label.text = tr(title_text)
	title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_label.add_theme_font_override("font", menu_heading_font)
	title_label.add_theme_font_size_override("font_size", 54 if mobile_reading_page else 46)
	title_label.add_theme_color_override("font_color", palette.heading)
	title_label.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.92))
	title_label.add_theme_constant_override("shadow_offset_x", 2)
	title_label.add_theme_constant_override("shadow_offset_y", 3)
	menu_content.add_child(title_label)
	_queue_menu_panel_fit()

	if subtitle_text.is_empty():
		return
	var subtitle_label := Label.new()
	subtitle_label.text = tr(subtitle_text)
	subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	subtitle_label.add_theme_font_override("font", menu_body_font)
	subtitle_label.add_theme_font_size_override("font_size", 16)
	subtitle_label.add_theme_color_override("font_color", palette.secondary)
	menu_content.add_child(subtitle_label)
	_queue_menu_panel_fit()


func _prepare_mobile_menu_fields(node: Node) -> void:
	if not is_instance_valid(node):
		return
	# Inputs remain inputs, but their touch targets must match the phone UI.
	if node is OptionButton or node is LineEdit:
		node.custom_minimum_size.y = maxf(node.custom_minimum_size.y, 72.0)
		node.add_theme_font_size_override("font_size", maxi(24, node.get_theme_font_size("font_size")))
		if node is OptionButton:
			node.get_popup().add_theme_font_size_override("font_size", 24)
			node.get_popup().add_theme_constant_override("v_separation", 16)
	for child in node.get_children():
		_prepare_mobile_menu_fields(child)

func _add_menu_label(label_text: String, font_size: int, font_color: Color = Color(0.0, 0.0, 0.0, 0.0)) -> void:
	var palette := _get_menu_palette()
	var label := Label.new()
	label.text = tr(label_text)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_override("font", menu_body_font)
	label.add_theme_font_size_override("font_size", (36 if font_size > 16 else 32) if mobile_reading_page else font_size)
	label.add_theme_color_override("font_color", _resolve_menu_text_color(font_color, palette))
	menu_content.add_child(label)
	_queue_menu_panel_fit()


func _resolve_menu_text_color(requested_color: Color, palette: Dictionary) -> Color:
	if requested_color.a <= 0.0 or requested_color.is_equal_approx(Color(0.91, 0.96, 0.91, 1.0)):
		return palette.text
	if requested_color.is_equal_approx(Color(0.72, 0.85, 0.76, 1.0)):
		return palette.secondary
	if requested_color.is_equal_approx(Color(0.97, 0.86, 0.55, 1.0)):
		return palette.heading
	return requested_color


func _add_menu_spacer(height: float) -> void:
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0.0, height)
	spacer.set_meta("menu_spacer", true)
	menu_content.add_child(spacer)
	_queue_menu_panel_fit()


func _add_menu_button(label_text: String, callback: Callable, is_primary: bool = false) -> Button:
	var button := _create_menu_button(label_text, callback, is_primary)
	if mobile_table_layout:
		_apply_mobile_menu_tile_style(button)
		var grid := _get_mobile_menu_action_grid()
		grid.add_child(button)
		grid.columns = mini(3, grid.get_child_count())
	else:
		menu_content.add_child(button)
	_queue_menu_panel_fit()
	return button


func _get_mobile_menu_action_grid() -> GridContainer:
	# Adjacent menu actions share one tile grid, including a trailing Back
	# action separated by an old desktop spacer.
	var last_index := menu_content.get_child_count() - 1
	while last_index >= 0 and menu_content.get_child(last_index).has_meta("menu_spacer"):
		last_index -= 1
	if last_index >= 0:
		var previous := menu_content.get_child(last_index)
		if previous.has_meta("mobile_action_group"):
			while menu_content.get_child_count() > last_index + 1:
				var spacer := menu_content.get_child(last_index + 1)
				menu_content.remove_child(spacer)
				spacer.queue_free()
			return previous.get_child(0) as GridContainer
	var center := CenterContainer.new()
	center.set_meta("mobile_action_group", true)
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	menu_content.add_child(center)
	var grid := GridContainer.new()
	grid.add_theme_constant_override("h_separation", 18)
	grid.add_theme_constant_override("v_separation", 18)
	center.add_child(grid)
	return grid


func _create_menu_button(label_text: String, callback: Callable, is_primary: bool = false) -> Button:
	var palette := _get_menu_palette()
	var button := Button.new()
	button.text = tr(label_text)
	button.custom_minimum_size = Vector2(
		0.0,
		58.0 if is_primary and menu_button_style == MenuButtonStyle.LUXURY_BEVELED
		else 54.0 if menu_button_style == MenuButtonStyle.LUXURY_BEVELED
		else 56.0 if is_primary
		else 52.0
	)
	button.add_theme_font_override("font", menu_button_font)
	button.add_theme_font_size_override("font_size", 20)
	button.add_theme_color_override("font_color", palette.button_text)
	button.add_theme_color_override("font_hover_color", palette.glow)
	button.add_theme_color_override("font_pressed_color", palette.border_bright)
	button.add_theme_color_override("font_disabled_color", Color(palette.disabled, 0.82))
	_apply_beveled_menu_button_style(button, is_primary)
	button.pressed.connect(callback)
	return button


func _apply_classic_menu_button_style(button: Button, is_primary: bool) -> void:
	var palette := _get_menu_palette()
	var normal_style := _create_flat_style(
		Color(palette.button_primary, 0.99) if is_primary else Color(palette.button, 0.98),
		palette.border_bright if is_primary else Color(palette.border, 0.92),
		2,
		7,
		7 if is_primary else 3
	)
	normal_style.border_width_left = 3 if is_primary else 2
	normal_style.border_width_right = 3 if is_primary else 2
	normal_style.content_margin_left = 18.0
	normal_style.content_margin_right = 18.0
	button.add_theme_stylebox_override("normal", normal_style)
	var hover_style := _create_flat_style(palette.button_hover, palette.border_bright, 3, 7, 9)
	hover_style.content_margin_left = 18.0
	hover_style.content_margin_right = 18.0
	button.add_theme_stylebox_override("hover", hover_style)
	button.add_theme_stylebox_override("pressed", _create_flat_style(palette.button_pressed, palette.glow, 3, 7, 2))
	button.add_theme_stylebox_override("focus", _create_flat_style(Color(0.0, 0.0, 0.0, 0.0), Color(palette.glow, 0.84), 2, 7, 0))
	button.add_theme_stylebox_override("disabled", _create_flat_style(Color(palette.panel_deep, 0.84), Color(palette.disabled, 0.56), 1, 7, 0))


func _apply_beveled_menu_button_style(button: Button, is_primary: bool) -> void:
	var palette := _get_menu_palette()
	button.add_theme_stylebox_override(
		"normal",
		MenuUiThemeResource.beveled_button_style(menu_ui_theme, &"normal", is_primary)
	)
	button.add_theme_stylebox_override(
		"hover",
		MenuUiThemeResource.beveled_button_style(menu_ui_theme, &"hover", is_primary)
	)
	button.add_theme_stylebox_override(
		"pressed",
		MenuUiThemeResource.beveled_button_style(menu_ui_theme, &"pressed", is_primary)
	)
	button.add_theme_stylebox_override(
		"focus",
		MenuUiThemeResource.beveled_button_style(menu_ui_theme, &"focus", is_primary)
	)
	button.add_theme_stylebox_override(
		"disabled",
		MenuUiThemeResource.beveled_button_style(menu_ui_theme, &"disabled", is_primary)
	)
	button.add_theme_color_override("font_outline_color", Color(0.01, 0.025, 0.018, 0.92))
	button.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.72))
	button.add_theme_constant_override("outline_size", 1)
	button.add_theme_constant_override("shadow_offset_x", 0)
	button.add_theme_constant_override("shadow_offset_y", 2)
	button.add_theme_constant_override("shadow_outline_size", 2)
	button.add_theme_color_override("font_hover_color", palette.glow)


func _on_new_game_pressed() -> void:
	is_pause_menu_open = false
	_delete_saved_session()
	_reset_game_session()
	_hide_main_menu()
	_begin_local_first_turn_roll()


func _begin_local_first_turn_roll() -> void:
	local_first_turn_roll_random.randomize()
	local_first_turn_roll_active = true
	local_first_turn_roll_round = 0
	local_first_turn_roll_contenders.assign([0, 1, 2, 3])
	local_first_turn_roll_values.resize(PLAYER_NAMES.size())
	local_first_turn_roll_values.fill(-1)
	local_first_turn_roll_winner_index = -1
	local_first_turn_roll_generation += 1
	_refresh_ui()


func _on_first_turn_roll_action_pressed() -> void:
	var remote_roll_table_open := remote_enet_table_presentation and is_instance_valid(network_table_view) and network_table_view.visible
	if _is_steam_p2p_main_table_active() or remote_roll_table_open:
		var network_match = _get_active_network_match()
		if network_match == null:
			return
		if network_match.can_start_first_real_round():
			if network_match.start_first_real_round():
				first_turn_roll_panel.visible = false
				if remote_roll_table_open:
					_refresh_network_table_view()
				else:
					_refresh_steam_p2p_status()
			return
		if network_match.can_submit_first_turn_roll():
			network_match.submit_first_turn_roll()
			if remote_roll_table_open:
				_refresh_network_table_view()
			else:
				_refresh_network_main_table()
		return

	if not local_first_turn_roll_active:
		return
	if local_first_turn_roll_winner_index >= 0:
		local_first_turn_roll_active = false
		first_turn_roll_panel.visible = false
		_start_round()
		return
	if local_first_turn_roll_contenders.has(HUMAN_PLAYER_INDEX):
		_perform_local_first_turn_roll()


func _perform_local_first_turn_roll() -> void:
	if not local_first_turn_roll_active or local_first_turn_roll_winner_index >= 0:
		return
	local_first_turn_roll_round += 1
	local_first_turn_roll_values.fill(-1)
	var highest_value := -1
	var leaders: Array[int] = []
	for player_index in local_first_turn_roll_contenders:
		var roll_value := local_first_turn_roll_random.randi_range(1, 6)
		local_first_turn_roll_values[player_index] = roll_value
		if roll_value > highest_value:
			highest_value = roll_value
			leaders.assign([player_index])
		elif roll_value == highest_value:
			leaders.append(player_index)

	if leaders.size() == 1:
		local_first_turn_roll_winner_index = leaders[0]
		game.dealer_index = posmod(local_first_turn_roll_winner_index - 1, game.players.size())
	else:
		local_first_turn_roll_contenders.assign(leaders)
		if not local_first_turn_roll_contenders.has(HUMAN_PLAYER_INDEX):
			var current_generation := local_first_turn_roll_generation
			call_deferred("_continue_local_bot_first_turn_roll", current_generation)
	_refresh_first_turn_roll_panel()


func _continue_local_bot_first_turn_roll(expected_generation: int) -> void:
	await get_tree().create_timer(FIRST_TURN_ROLL_BOT_REROLL_DELAY_SECONDS).timeout
	if (
		expected_generation == local_first_turn_roll_generation
		and local_first_turn_roll_active
		and local_first_turn_roll_winner_index < 0
		and not local_first_turn_roll_contenders.has(HUMAN_PLAYER_INDEX)
	):
		_perform_local_first_turn_roll()


func _refresh_first_turn_roll_panel(network_state: Dictionary = {}, network_seats: Array = []) -> void:
	var is_network_roll := not network_state.is_empty()
	if not is_network_roll and not local_first_turn_roll_active:
		first_turn_roll_panel.visible = false
		return

	first_turn_roll_panel.visible = true
	round_results_panel.visible = false
	next_round_button.visible = false
	_clear_children(first_turn_roll_grid)

	var roll_round := int(network_state.get("roll_round", 0)) if is_network_roll else local_first_turn_roll_round
	var phase := int(network_state.get("phase", LoopbackNetwork.FirstTurnRollPhase.WAITING)) if is_network_roll else (
		LoopbackNetwork.FirstTurnRollPhase.COMPLETE
		if local_first_turn_roll_winner_index >= 0
		else LoopbackNetwork.FirstTurnRollPhase.WAITING
	)
	var contenders: Array = network_state.get("contenders", []) if is_network_roll else local_first_turn_roll_contenders
	var values: Array = network_state.get("values", []) if is_network_roll else local_first_turn_roll_values
	var submitted: Array = network_state.get("submitted", []) if is_network_roll else []
	var winner_player_index := int(network_state.get("winner_player_index", -1)) if is_network_roll else local_first_turn_roll_winner_index
	var player_names := _get_first_turn_roll_player_names(network_seats if is_network_roll else [])

	first_turn_roll_title.text = tr("ПЕРЕБРОС ЛИДЕРОВ") if roll_round > 1 and winner_player_index < 0 else tr("РОЗЫГРЫШ ПЕРВОГО ХОДА")
	first_turn_roll_subtitle.text = tr("Победитель первым заказывает и начинает игру")
	for player_index in (values.size() if is_network_roll and not values.is_empty() else player_names.size()):
		var is_contender := contenders.has(player_index)
		var roll_value := int(values[player_index]) if player_index < values.size() else -1
		var has_submitted := bool(submitted[player_index]) if player_index < submitted.size() else roll_value > 0
		var is_winner := player_index == winner_player_index
		_add_first_turn_roll_player_slot(
			player_names[player_index],
			roll_value,
			is_contender,
			has_submitted,
			is_winner,
			phase
		)

	if winner_player_index >= 0:
		first_turn_roll_status.text = tr("%s выигрывает и будет первым заказывать и ходить") % player_names[winner_player_index]
	elif phase == LoopbackNetwork.FirstTurnRollPhase.REVEAL:
		first_turn_roll_status.text = tr("Ничья у лидеров — сейчас будет переброс")
	elif is_network_roll:
		var submitted_count := 0
		for player_index in contenders:
			if player_index < submitted.size() and bool(submitted[player_index]):
				submitted_count += 1
		first_turn_roll_status.text = tr("Кубики готовы: %d из %d · значения откроются одновременно") % [submitted_count, contenders.size()]
	elif roll_round > 0:
		first_turn_roll_status.text = tr("Ничья у лидеров — нужен переброс")
	else:
		first_turn_roll_status.text = tr("Все участники бросают кубики одновременно")

	if is_network_roll:
		var network_match = _get_active_network_match()
		if winner_player_index >= 0:
			first_turn_roll_button.text = tr("Начать первую раздачу") if network_match != null and network_match.is_host() else tr("Ждём запуска раздачи хостом")
			first_turn_roll_button.disabled = network_match == null or not network_match.can_start_first_real_round()
		elif phase == LoopbackNetwork.FirstTurnRollPhase.REVEAL:
			first_turn_roll_button.text = tr("Готовим переброс…")
			first_turn_roll_button.disabled = true
		elif network_match != null and not contenders.has(network_match.get_test_table_viewer_index()):
			first_turn_roll_button.text = tr("Перебрасывают лидеры · ждём")
			first_turn_roll_button.disabled = true
		elif network_match != null and network_match.can_submit_first_turn_roll():
			first_turn_roll_button.text = tr("Перебросить кубик") if roll_round > 1 else tr("Бросить кубик")
			first_turn_roll_button.disabled = false
		else:
			first_turn_roll_button.text = tr("Кубик брошен ✓ · ждём остальных")
			first_turn_roll_button.disabled = true
	elif winner_player_index >= 0:
		first_turn_roll_button.text = tr("Начать первую раздачу")
		first_turn_roll_button.disabled = false
	elif local_first_turn_roll_contenders.has(HUMAN_PLAYER_INDEX):
		first_turn_roll_button.text = tr("Перебросить кубик") if roll_round > 0 else tr("Бросить кубик")
		first_turn_roll_button.disabled = false
	else:
		first_turn_roll_button.text = tr("Боты перебрасывают кубики…")
		first_turn_roll_button.disabled = true


func _get_first_turn_roll_player_names(network_seats: Array) -> Array[String]:
	var player_names: Array[String] = []
	player_names.resize(maxi(PLAYER_NAMES.size(), network_seats.size()))
	for player_index in player_names.size():
		player_names[player_index] = game.players[player_index].display_name if player_index < game.players.size() else tr("Игрок %d") % (player_index + 1)
	for seat_variant in network_seats:
		if not (seat_variant is Dictionary):
			continue
		var seat: Dictionary = seat_variant
		var player_index := int(seat.get("player_index", -1))
		if player_index >= 0 and player_index < player_names.size():
			player_names[player_index] = str(seat.get("display_name", player_names[player_index]))
	return player_names


func _add_first_turn_roll_player_slot(
	player_name: String,
	roll_value: int,
	is_contender: bool,
	has_submitted: bool,
	is_winner: bool,
	phase: int
) -> void:
	var slot := PanelContainer.new()
	slot.custom_minimum_size = Vector2(300.0, 264.0) if mobile_table_layout else Vector2(150.0, 132.0)
	slot.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var border_color := Color(1.0, 0.79, 0.24, 1.0) if is_winner else Color(0.47, 0.34, 0.12, 0.9) if is_contender else Color(0.2, 0.24, 0.2, 0.72)
	var slot_style := _create_flat_style(
		Color(0.15, 0.13, 0.035, 0.98) if is_winner else Color(0.025, 0.105, 0.065, 0.98),
		border_color,
		3 if is_winner else 1,
		9,
		4 if is_winner else 1
	)
	slot_style.content_margin_left = 8.0
	slot_style.content_margin_top = 8.0
	slot_style.content_margin_right = 8.0
	slot_style.content_margin_bottom = 8.0
	slot.add_theme_stylebox_override("panel", slot_style)
	first_turn_roll_grid.add_child(slot)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 3)
	slot.add_child(content)
	var name_label := Label.new()
	name_label.text = player_name
	name_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_label.add_theme_font_size_override("font_size", 30 if mobile_table_layout else 16)
	name_label.add_theme_color_override("font_color", Color(1.0, 0.9, 0.52, 1.0) if is_winner else Color(0.9, 0.96, 0.9, 1.0))
	content.add_child(name_label)

	var dice_view = Dice3DViewResource.new()
	if mobile_table_layout:
		dice_view.custom_minimum_size.y = 164
	content.add_child(dice_view)
	dice_view.configure(roll_value, is_contender, has_submitted, is_winner)

	var state_label := Label.new()
	state_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	state_label.add_theme_font_size_override("font_size", 26 if mobile_table_layout else 13)
	state_label.add_theme_color_override("font_color", Color(0.72, 0.83, 0.73, 1.0))
	if is_winner:
		state_label.text = tr("ПЕРВЫЙ ХОД")
	elif not is_contender:
		state_label.text = tr("вне переброса")
	elif has_submitted and roll_value < 0:
		state_label.text = tr("бросок сделан")
	else:
		state_label.text = tr("участвует")
	content.add_child(state_label)


func _on_return_to_menu_pressed() -> void:
	_delete_saved_session()
	_reset_game_session()
	_show_main_menu()


func _on_pause_menu_pressed() -> void:
	is_pause_menu_open = true
	menu_overlay.visible = true
	if _is_steam_p2p_main_table_active():
		_build_network_pause_menu_content()
		return
	if is_bug_report_review_mode:
		_build_bug_report_review_menu()
		return

	_build_pause_menu_content()


func _build_pause_menu_content() -> void:
	_clear_children(menu_content)
	if mobile_table_layout:
		_build_mobile_pause_menu_content(false)
		return
	_add_menu_title("Пауза", "Текущая локальная партия ждёт твоего решения")
	_add_menu_spacer(18.0)
	_add_menu_button("Продолжить", _resume_current_game, true)
	_add_menu_button("Обучение", _show_tutorial_menu)
	_add_menu_button("Профиль", _show_profile_menu)
	_add_menu_button("Статистика", _show_statistics_menu)
	_add_menu_button("Правила", _show_rules_menu)
	_add_menu_button("Настройки", _show_settings_menu)
	_add_menu_button("Сообщить об ошибке", _show_bug_report_menu)
	_add_menu_button("В главное меню", _show_save_and_menu_confirmation)
	_add_menu_button("Завершить партию", _show_end_session_confirmation)


func _build_network_pause_menu_content() -> void:
	_clear_children(menu_content)
	if mobile_table_layout:
		_build_mobile_pause_menu_content(true)
		return
	_add_menu_title("Сетевая пауза", "Сетевая раздача продолжается у хоста. Здесь можно безопасно вернуться в комнату или открыть личные настройки.")
	_add_menu_spacer(18.0)
	_add_menu_button("Продолжить", _resume_current_game, true)
	_add_menu_button(_get_network_room_return_label(), _return_to_network_lobby_from_main_table)
	_add_menu_button("Профиль", _show_profile_menu)
	_add_menu_button("Правила", _show_rules_menu)
	_add_menu_button("Настройки", _show_settings_menu)
	_add_menu_label("Расписка и история на столе показывают только публичные данные.", 14, Color(0.72, 0.85, 0.76, 1.0))


func _build_mobile_pause_menu_content(is_network_pause: bool) -> void:
	_refresh_menu_presentation(true)
	_add_menu_title("Сетевая пауза" if is_network_pause else "Пауза", "")
	_add_menu_spacer(8.0)
	_add_menu_button("Продолжить", _resume_current_game)
	if not is_network_pause:
		_add_menu_button("Обучение", _show_tutorial_menu)
	_add_menu_button("Профиль", _show_profile_menu)
	if not is_network_pause:
		_add_menu_button("Статистика", _show_statistics_menu)
	_add_menu_button("Настройки", _show_settings_menu)
	if is_network_pause:
		_add_menu_button(_get_network_room_return_label(), _return_to_network_lobby_from_main_table)
	else:
		_add_menu_button("В главное меню", _show_save_and_menu_confirmation)
		_add_menu_button("Завершить партию", _show_end_session_confirmation)
	_queue_menu_panel_fit()

func _get_network_room_return_label() -> String:
	return tr("Вернуться в интернет-комнату") if _is_remote_enet_main_table_active() else tr("Вернуться в Steam-комнату")


func _return_to_network_lobby_from_main_table() -> void:
	_reset_loopback_network_joker_selection()
	steam_p2p_main_table_presentation = false
	var return_to_remote: bool = remote_enet_table_presentation and remote_enet_match != null and remote_enet_match.is_in_room()
	remote_enet_main_table_presentation = false
	is_pause_menu_open = false
	if return_to_remote:
		_show_remote_enet_lobby()
	else:
		steam_p2p_table_presentation = false
		_show_steam_lobby_menu()


func _show_bug_report_menu() -> void:
	_clear_children(menu_content)
	_add_menu_title("Сообщить об ошибке", "Сохрани текущее состояние партии и отправь файл разработчику")
	_add_menu_label("В отчёт войдут ход раздачи, карты, заказы, история действий, настройки партии и версия игры. Личная музыка и личная картинка в файл не копируются.", 15, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(6.0)

	var description_label := Label.new()
	description_label.text = "Что произошло?"
	description_label.add_theme_font_size_override("font_size", 17)
	description_label.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	menu_content.add_child(description_label)

	bug_report_description_input = TextEdit.new()
	bug_report_description_input.custom_minimum_size = Vector2(0.0, 118.0)
	bug_report_description_input.placeholder_text = "Например: в бескозырке Джокер не дал выбрать сброс после хода Олега."
	bug_report_description_input.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	bug_report_description_input.add_theme_font_size_override("font_size", 16)
	menu_content.add_child(bug_report_description_input)

	bug_report_status_label = Label.new()
	bug_report_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	bug_report_status_label.add_theme_font_size_override("font_size", 14)
	bug_report_status_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	menu_content.add_child(bug_report_status_label)

	_add_menu_button("Сохранить отчёт", _on_save_bug_report_pressed, true)
	_add_menu_button("Открыть папку отчётов", _open_bug_report_folder)
	_add_menu_button("Назад", _build_pause_menu_content)


func _build_bug_report_review_menu() -> void:
	_clear_children(menu_content)
	_add_menu_title("Просмотр отчёта", "Партия открыта в режиме проверки")
	_add_menu_label("Ходы, заказы и карты заблокированы, чтобы не изменить присланное состояние. Обычное сохранение твоей партии не затрагивается.", 16, Color(0.72, 0.85, 0.76, 1.0))
	_add_menu_spacer(12.0)
	_add_menu_button("Вернуться в главное меню", _close_bug_report_review, true)


func _resume_current_game() -> void:
	is_pause_menu_open = false
	_hide_main_menu()
	_refresh_ui()
	if not _is_steam_p2p_main_table_active():
		_advance_automatic_actions()


func _show_save_and_menu_confirmation() -> void:
	_clear_children(menu_content)
	_add_menu_title("В главное меню?", "Текущая партия с ботами сохранится")
	_add_menu_label("Продолжить можно будет кнопкой «Продолжить партию» в главном меню — даже после закрытия приложения.", 22 if mobile_table_layout else 16)
	_add_menu_spacer(14.0)
	_add_menu_button("Сохранить и выйти", _save_and_return_to_main_menu)
	_add_menu_button("Остаться в игре", _resume_current_game)


func _save_and_return_to_main_menu() -> void:
	if _is_steam_p2p_main_table_active() or is_bug_report_review_mode:
		return
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Сохранение партии", "Завершаем текущую анимацию хода…")
	# New decisions are blocked by the menu. Finish the in-flight animation
	# or undo before serializing and replacing the live game.
	while is_processing_automatic_actions or is_trick_presentation_active or is_undo_vote_in_progress:
		await get_tree().process_frame
	_stop_human_turn_timer()
	_reset_turn_reminder()
	if game.current_round.state != Round.State.SETUP and not _is_full_game_complete():
		if not _save_current_session():
			_clear_children(menu_content)
			_add_menu_title("Не удалось сохранить", "Партия остаётся открытой. Попробуй ещё раз.")
			_add_menu_button("Повторить сохранение", _save_and_return_to_main_menu)
			_add_menu_button("Остаться в игре", _resume_current_game)
			return
	_reset_game_session()
	_show_main_menu()


func _show_end_session_confirmation() -> void:
	_clear_children(menu_content)
	_add_menu_title("Завершить партию?", "Текущая локальная партия будет сброшена")
	_add_menu_label("Завершение удалит сохранение этой партии. Если хочешь продолжить позже, выбери «Сохранить и выйти».", 22 if mobile_table_layout else 16)
	_add_menu_spacer(14.0)
	_add_menu_button("Сохранить и выйти", _save_and_return_to_main_menu)
	_add_menu_button("Завершить без сохранения", _confirm_end_current_session)
	_add_menu_button("Отмена", _build_pause_menu_content, true)


func _confirm_end_current_session() -> void:
	menu_overlay.visible = true
	_clear_children(menu_content)
	_add_menu_title("Завершение партии", "")
	while is_processing_automatic_actions or is_trick_presentation_active or is_undo_vote_in_progress:
		await get_tree().process_frame
	_delete_saved_session()
	_reset_game_session()
	_show_main_menu()


func _return_from_menu_subpage() -> void:
	if is_pause_menu_open:
		_build_pause_menu_content()
		return

	_build_main_menu_content()


func _on_quit_pressed() -> void:
	if not _is_steam_p2p_main_table_active() and not is_bug_report_review_mode:
		_save_current_session()
	get_tree().quit()


func _on_fullscreen_toggled(enabled: bool) -> void:
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if enabled else DisplayServer.WINDOW_MODE_MAXIMIZED
	)
	_save_persistent_settings()


func _on_menu_background_theme_selected(selected_index: int) -> void:
	menu_background_theme = clampi(
		selected_index,
		MenuBackgroundTheme.AUTO,
		MenuBackgroundTheme.NIGHT_CITY
	)
	_refresh_menu_background()
	_save_persistent_settings()


func _on_menu_ui_theme_selected(selected_index: int) -> void:
	menu_ui_theme = clampi(
		selected_index,
		MenuUiThemeStyle.CLASSIC_EMERALD,
		MenuUiThemeStyle.NIGHT_CITY_BLUE
	)
	_refresh_menu_ui_theme()
	_save_persistent_settings()
	_show_display_settings_menu.call_deferred()


func _on_menu_button_style_selected(selected_index: int) -> void:
	menu_button_style = clampi(
		selected_index,
		MenuButtonStyle.CLASSIC,
		MenuButtonStyle.LUXURY_BEVELED
	)
	_save_persistent_settings()
	_show_display_settings_menu.call_deferred()


func _on_tutorial_toggled(enabled: bool) -> void:
	tutorial_enabled = enabled
	_save_persistent_settings()
	_refresh_tutorial_panel()


func _on_auto_turn_toggled(enabled: bool) -> void:
	auto_turn_enabled = enabled
	_save_persistent_settings()

	var network_match = _get_active_network_match()
	if _is_steam_p2p_main_table_active() and network_match != null and network_match.has_method(&"set_local_auto_turn_enabled"):
		network_match.call(&"set_local_auto_turn_enabled", enabled)
		_reset_turn_reminder()
		_refresh_ui()
		return

	if auto_turn_enabled:
		_start_human_turn_timer()
	else:
		_stop_human_turn_timer()

	_refresh_ui()


func _on_tutorial_disable_pressed() -> void:
	tutorial_enabled = false
	_save_persistent_settings()
	_refresh_tutorial_panel()
	if menu_overlay != null and menu_overlay.visible:
		_show_tutorial_menu()


func _on_bot_speed_selected(selected_index: int) -> void:
	bot_speed_index = clampi(selected_index, 0, BOT_SPEED_COUNT - 1)
	_save_persistent_settings()


func _on_card_deck_style_selected(selected_index: int) -> void:
	card_deck_style = clampi(
		selected_index,
		CardArtworkResource.DeckStyle.JUMBO_FOUR_COLOR,
		CardArtworkResource.DeckStyle.VECTOR_CLASSIC
	)
	CardArtworkResource.set_deck_style(card_deck_style)
	_save_persistent_settings()
	_refresh_ui()
	_refresh_card_deck_preview()


func _on_table_felt_theme_selected(selected_index: int) -> void:
	table_felt_theme = clampi(selected_index, TableFeltTheme.GREEN, TableFeltTheme.BURGUNDY)
	_apply_table_theme()
	_save_persistent_settings()


func _on_table_surround_theme_selected(selected_index: int) -> void:
	table_surround_theme = clampi(selected_index, TableSurroundTheme.DARK_GREEN, TableSurroundTheme.WARM_FABRIC)
	_apply_table_theme()
	_save_persistent_settings()


func _refresh_table_theme_preview() -> void:
	if not is_instance_valid(table_theme_preview_surround) or not is_instance_valid(table_theme_preview_felt):
		return
	var surround_style := _create_flat_style(_get_surround_color(), _get_table_rim_color().lightened(0.28), 2, 12, 3)
	surround_style.content_margin_left = 0.0
	surround_style.content_margin_top = 0.0
	surround_style.content_margin_right = 0.0
	surround_style.content_margin_bottom = 0.0
	table_theme_preview_surround.add_theme_stylebox_override("panel", surround_style)
	table_theme_preview_felt.add_theme_stylebox_override(
		"panel",
		_create_flat_style(_get_felt_color(), _get_felt_border_color(), 3, 42, 0)
	)


func _refresh_card_deck_preview() -> void:
	if not is_instance_valid(card_deck_preview_container):
		return
	_clear_children(card_deck_preview_container)
	var preview_cards: Array[Card] = [
		_create_card(Card.Suit.CLUBS, Card.Rank.ACE),
		_create_card(Card.Suit.SPADES, Card.Rank.KING),
		_create_card(Card.Suit.HEARTS, Card.Rank.QUEEN),
		_create_card(Card.Suit.DIAMONDS, Card.Rank.TEN),
		_create_card(Card.Suit.CLUBS, Card.Rank.SIX, true)
	]
	for card in preview_cards:
		var card_view := CardView.new()
		card_view.set_card_size(Vector2(92.0, 134.0) if mobile_table_layout else Vector2(62.0, 90.0))
		card_view.set_card(card)
		card_deck_preview_container.add_child(card_view)


func _on_sound_volume_selected(selected_index: int) -> void:
	sound_volume_index = clampi(selected_index, 0, SOUND_VOLUME_COUNT - 1)
	sound_volume_percent = _get_sound_volume_percent_for_index(sound_volume_index)
	_apply_sound_volume()
	_save_persistent_settings()


func _on_sound_volume_slider_changed(value: float) -> void:
	sound_volume_percent = clampi(roundi(value), 0, 100)
	sound_volume_index = _get_sound_volume_index_for_percent(sound_volume_percent)
	_apply_sound_volume()
	_save_persistent_settings()
	if is_instance_valid(settings_sound_volume_value_label):
		settings_sound_volume_value_label.text = "%d%%" % sound_volume_percent


func _on_music_volume_selected(selected_index: int) -> void:
	music_volume_index = clampi(selected_index, 0, MUSIC_VOLUME_COUNT - 1)
	music_volume_percent = _get_music_volume_percent_for_index(music_volume_index)
	_apply_music_volume()
	if music_volume_percent == 0:
		_stop_background_music()
	elif not menu_overlay.visible:
		_start_background_music()
	_save_persistent_settings()
	_refresh_music_player()
	_refresh_music_controls_popup()
	if is_instance_valid(settings_music_volume_value_label):
		settings_music_volume_value_label.text = "%d%%" % music_volume_percent


func _on_music_previous_pressed() -> void:
	_select_music_track(-1)


func _on_music_play_pause_pressed() -> void:
	if music_is_paused:
		music_is_paused = false
		if not menu_overlay.visible:
			_start_background_music()
	else:
		if background_music_player != null and background_music_player.playing:
			music_playback_position = background_music_player.get_playback_position()
		music_is_paused = true
		_stop_background_music()
	_save_persistent_settings()
	_refresh_music_player()


func _on_music_next_pressed() -> void:
	_select_music_track(1)


func _on_music_repeat_pressed() -> void:
	music_repeat_enabled = not music_repeat_enabled
	_save_persistent_settings()
	_refresh_music_controls_popup()


func _on_music_shuffle_pressed() -> void:
	music_shuffle_enabled = not music_shuffle_enabled
	_save_persistent_settings()
	_refresh_music_controls_popup()


func _on_music_playlist_search_changed(search_text: String) -> void:
	music_playlist_search_query = search_text.strip_edges().to_lower()
	music_playlist_page = 0
	_refresh_music_controls_popup()


func _on_music_playlist_previous_page_pressed() -> void:
	music_playlist_page = maxi(0, music_playlist_page - 1)
	_refresh_music_controls_popup()


func _on_music_playlist_next_page_pressed() -> void:
	var filtered_track_indices := _get_filtered_music_track_indices()
	var total_pages: int = maxi(1, ceili(float(filtered_track_indices.size()) / float(MUSIC_PLAYLIST_PAGE_SIZE)))
	music_playlist_page = mini(total_pages - 1, music_playlist_page + 1)
	_refresh_music_controls_popup()


func _on_music_playlist_pressed() -> void:
	if music_controls_popup == null:
		return

	if music_controls_popup.visible:
		music_controls_popup.hide()
		return

	_open_music_controls_popup()


func _open_music_controls_popup() -> void:
	if music_controls_popup == null:
		return

	_refresh_music_controls_popup()
	var popup_size := Vector2i(340, 610)
	var viewport_size := get_viewport_rect().size
	var popup_left := mini(316, maxi(20, roundi(viewport_size.x - float(popup_size.x) - 20.0)))
	var popup_top := mini(140, maxi(20, roundi(viewport_size.y - float(popup_size.y) - 20.0)))
	music_controls_popup.popup(Rect2i(Vector2i(popup_left, popup_top), popup_size))


func _on_music_volume_slider_changed(value: float) -> void:
	music_volume_percent = clampi(roundi(value), 0, 100)
	music_volume_index = _get_music_volume_index_for_percent(music_volume_percent)
	_apply_music_volume()
	if music_volume_percent == 0:
		_stop_background_music()
	elif not menu_overlay.visible and not music_is_paused:
		_start_background_music()
	_save_persistent_settings()
	_refresh_music_player()
	_refresh_music_controls_popup()
	if is_instance_valid(settings_music_volume_value_label):
		settings_music_volume_value_label.text = "%d%%" % music_volume_percent


func _on_music_popup_track_pressed(selected_index: int) -> void:
	if selected_index < 0 or selected_index >= _get_available_music_track_count():
		return

	music_track_index = selected_index
	music_is_paused = false
	music_playback_position = 0.0
	_apply_selected_music_track()
	if not menu_overlay.visible:
		_start_background_music()
	_save_persistent_settings()
	_refresh_music_player()
	_refresh_music_controls_popup()
	if music_controls_popup != null:
		music_controls_popup.hide()


func _select_music_track(direction: int) -> void:
	var available_track_count := _get_available_music_track_count()
	music_track_index += direction
	if music_track_index < 0:
		music_track_index = available_track_count - 1
	elif music_track_index >= available_track_count:
		music_track_index = 0

	music_playback_position = 0.0
	_apply_selected_music_track()
	if not menu_overlay.visible and not music_is_paused:
		_start_background_music()
	_save_persistent_settings()
	_refresh_music_player()
	_refresh_music_controls_popup()


func _load_persistent_settings() -> void:
	var config := ConfigFile.new()
	if config.load(persistent_settings_path) != OK:
		interface_locale = "en"
		interface_locale_was_chosen = false
		TranslationServer.set_locale(interface_locale)
		return

	# Старое поле `chosen` не отличало реальный выбор от автоматически
	# записанной локали прототипа. Новый флаг появляется только после нажатия
	# языка в настройках; до этого любая установка получает базовый English.
	interface_locale_was_chosen = bool(config.get_value("localization", "user_selected", false))
	interface_locale = (
		_normalize_interface_locale(str(config.get_value("localization", "locale", "en")))
		if interface_locale_was_chosen
		else "en"
	)
	TranslationServer.set_locale(interface_locale)

	for player_index in PLAYER_NAMES.size():
		var saved_name: String = str(config.get_value("players", "name_%d" % player_index, configured_player_names[player_index]))
		configured_player_names[player_index] = _sanitize_player_name(saved_name, str(PLAYER_NAMES[player_index]))
		var saved_avatar: int = int(config.get_value("players", "avatar_%d" % player_index, configured_avatar_indices[player_index]))
		var max_avatar_index := CUSTOM_AVATAR_INDEX if player_index == HUMAN_PLAYER_INDEX else BUILT_IN_AVATAR_COUNT - 1
		configured_avatar_indices[player_index] = clampi(saved_avatar, 0, max_avatar_index)

	var saved_custom_avatar_path: String = str(config.get_value("players", "custom_avatar_path", ""))
	if saved_custom_avatar_path.begins_with("user://") and FileAccess.file_exists(saved_custom_avatar_path):
		custom_profile_avatar_path = saved_custom_avatar_path
	else:
		custom_profile_avatar_path = ""

	if configured_avatar_indices[HUMAN_PLAYER_INDEX] == CUSTOM_AVATAR_INDEX and custom_profile_avatar_path.is_empty():
		configured_avatar_indices[HUMAN_PLAYER_INDEX] = 0

	var saved_difficulty: int = int(config.get_value("game", "bot_difficulty", BotDifficulty.NORMAL))
	bot_difficulty = clampi(saved_difficulty, 0, BOT_DIFFICULTY_COUNT - 1)
	var saved_speed: int = int(config.get_value("game", "bot_speed", bot_speed_index))
	bot_speed_index = clampi(saved_speed, 0, BOT_SPEED_COUNT - 1)
	var saved_card_deck_style: int = int(config.get_value("display", "card_deck_style", card_deck_style))
	card_deck_style = clampi(
		saved_card_deck_style,
		CardArtworkResource.DeckStyle.JUMBO_FOUR_COLOR,
		CardArtworkResource.DeckStyle.VECTOR_CLASSIC
	)
	table_felt_theme = clampi(
		int(config.get_value("display", "table_felt_theme", table_felt_theme)),
		TableFeltTheme.GREEN,
		TableFeltTheme.BURGUNDY
	)
	table_surround_theme = clampi(
		int(config.get_value("display", "table_surround_theme", table_surround_theme)),
		TableSurroundTheme.DARK_GREEN,
		TableSurroundTheme.WARM_FABRIC
	)
	menu_background_theme = clampi(
		int(config.get_value("display", "menu_background_theme", MenuBackgroundTheme.AUTO)),
		MenuBackgroundTheme.AUTO,
		MenuBackgroundTheme.NIGHT_CITY
	)
	menu_ui_theme = clampi(
		int(config.get_value("display", "menu_ui_theme", MenuUiThemeStyle.CLASSIC_EMERALD)),
		MenuUiThemeStyle.CLASSIC_EMERALD,
		MenuUiThemeStyle.NIGHT_CITY_BLUE
	)
	menu_button_style = MenuButtonStyle.LUXURY_BEVELED
	match_history_mode = clampi(
		int(config.get_value("game", "history_mode", match_history_mode)),
		NetworkHost.HistoryMode.FULL,
		NetworkHost.HistoryMode.LAST_TRICK_ONLY
	)
	local_match_mode = str(config.get_value("game", "local_match_mode", SteamBridge.MATCH_MODE_CLASSIC))
	if local_match_mode != SteamBridge.MATCH_MODE_TEAMS_2V2:
		local_match_mode = SteamBridge.MATCH_MODE_CLASSIC
	active_online_lobby_id = maxi(0, int(config.get_value("online", "active_lobby_id", 0)))
	active_online_host_steam_id = maxi(0, int(config.get_value("online", "active_host_steam_id", 0)))
	active_online_match_started = bool(config.get_value("online", "active_match_started", false))
	if _is_lan_test_build():
		remote_lan_saved_host = _validated_lan_host(str(config.get_value("lan_test", "host", "")))
		remote_lan_test_host = remote_lan_saved_host
		if not remote_lan_saved_host.is_empty():
			remote_enet_session_token = str(config.get_value("lan_test", "session_token", ""))
			remote_enet_saved_lobby_id = maxi(0, int(config.get_value("lan_test", "lobby_id", 0)))
			remote_account_id = str(config.get_value("lan_test", "account_id", ""))
			remote_account_device_token = str(config.get_value("lan_test", "device_token", ""))
	else:
		remote_enet_session_token = str(config.get_value("online", "remote_session_token", ""))
		remote_enet_saved_lobby_id = maxi(0, int(config.get_value("online", "remote_lobby_id", 0)))
		remote_account_id = str(config.get_value("account", "account_id", ""))
		remote_account_device_token = str(config.get_value("account", "device_token", ""))
	tutorial_enabled = bool(config.get_value("game", "tutorial_enabled", tutorial_enabled))
	auto_turn_enabled = bool(config.get_value("game", "auto_turn_enabled", auto_turn_enabled))
	var audio_defaults_are_current := int(config.get_value("audio", "defaults_version", 0)) >= AUDIO_DEFAULTS_VERSION
	if audio_defaults_are_current:
		var saved_sound_volume: int = int(config.get_value("audio", "sound_volume", sound_volume_index))
		sound_volume_index = clampi(saved_sound_volume, 0, SOUND_VOLUME_COUNT - 1)
		var saved_sound_percent: int = int(config.get_value("audio", "sound_volume_percent", -1))
		sound_volume_percent = clampi(saved_sound_percent, 0, 100) if saved_sound_percent >= 0 else _get_sound_volume_percent_for_index(sound_volume_index)
		sound_volume_index = _get_sound_volume_index_for_percent(sound_volume_percent)
		var saved_music_volume: int = int(config.get_value("audio", "music_volume", music_volume_index))
		music_volume_index = clampi(saved_music_volume, 0, MUSIC_VOLUME_COUNT - 1)
		var saved_music_percent: int = int(config.get_value("audio", "music_volume_percent", -1))
		music_volume_percent = clampi(saved_music_percent, 0, 100) if saved_music_percent >= 0 else _get_music_volume_percent_for_index(music_volume_index)
		music_volume_index = _get_music_volume_index_for_percent(music_volume_percent)
	else:
		sound_volume_index = 3
		sound_volume_percent = 100
		music_volume_index = 3
		music_volume_percent = 100
	var saved_music_track: int = int(config.get_value("audio", "music_track", music_track_index))
	music_track_index = maxi(0, saved_music_track)
	music_is_paused = false if mobile_table_layout else bool(config.get_value("audio", "music_paused", false))
	music_player_hidden = bool(config.get_value("audio", "music_player_hidden", false))
	music_repeat_enabled = false if mobile_table_layout else bool(config.get_value("audio", "music_repeat", false))
	music_shuffle_enabled = false if mobile_table_layout else bool(config.get_value("audio", "music_shuffle", false))
	custom_music_paths.clear()
	var saved_custom_music_paths: Variant = config.get_value("audio", "custom_music_paths", PackedStringArray())
	if saved_custom_music_paths is PackedStringArray or saved_custom_music_paths is Array:
		for saved_path_variant in saved_custom_music_paths:
			var saved_path := str(saved_path_variant)
			if not saved_path.is_empty() and not custom_music_paths.has(saved_path):
				custom_music_paths.append(saved_path)

	if custom_music_paths.is_empty():
		var legacy_custom_music_path := str(config.get_value("audio", "custom_music_path", ""))
		if not legacy_custom_music_path.is_empty():
			custom_music_paths.append(legacy_custom_music_path)
	_refresh_available_custom_music_paths()
	# Личные файлы лежат вне сборки и могут быть повреждены, перенесены или
	# недоступны на другом устройстве. Никогда не открываем такой трек до меню:
	# при старте используем только одну из трёх встроенных тем.
	if music_track_index >= MUSIC_TRACK_COUNT:
		music_track_index = 0
	_load_local_statistics(config)

	if not mobile_table_layout:
		var fullscreen_enabled: bool = bool(config.get_value("display", "fullscreen", false))
		DisplayServer.window_set_mode(
			DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen_enabled else DisplayServer.WINDOW_MODE_MAXIMIZED
		)


func _save_persistent_settings() -> void:
	if not persistent_settings_writes_enabled:
		return
	var config := ConfigFile.new()

	config.set_value("localization", "locale", interface_locale)
	config.set_value("localization", "chosen", interface_locale_was_chosen)
	config.set_value("localization", "user_selected", interface_locale_was_chosen)

	for player_index in PLAYER_NAMES.size():
		config.set_value("players", "name_%d" % player_index, configured_player_names[player_index])
		config.set_value("players", "avatar_%d" % player_index, configured_avatar_indices[player_index])
	config.set_value("players", "custom_avatar_path", custom_profile_avatar_path)

	config.set_value("game", "bot_difficulty", bot_difficulty)
	config.set_value("game", "bot_speed", bot_speed_index)
	config.set_value("game", "tutorial_enabled", tutorial_enabled)
	config.set_value("game", "auto_turn_enabled", auto_turn_enabled)
	config.set_value("game", "history_mode", match_history_mode)
	config.set_value("game", "local_match_mode", local_match_mode)
	config.set_value("online", "active_lobby_id", active_online_lobby_id)
	config.set_value("online", "active_host_steam_id", active_online_host_steam_id)
	config.set_value("online", "active_match_started", active_online_match_started)
	if _is_lan_test_build():
		if not remote_lan_saved_host.is_empty():
			config.set_value("lan_test", "host", remote_lan_saved_host)
			config.set_value("lan_test", "session_token", remote_enet_session_token)
			config.set_value("lan_test", "lobby_id", remote_enet_saved_lobby_id)
			config.set_value("lan_test", "account_id", remote_account_id)
			config.set_value("lan_test", "device_token", remote_account_device_token)
	else:
		config.set_value("online", "remote_session_token", remote_enet_session_token)
		config.set_value("online", "remote_lobby_id", remote_enet_saved_lobby_id)
		config.set_value("account", "account_id", remote_account_id)
		config.set_value("account", "device_token", remote_account_device_token)
	config.set_value("display", "card_deck_style", card_deck_style)
	config.set_value("display", "table_felt_theme", table_felt_theme)
	config.set_value("display", "table_surround_theme", table_surround_theme)
	config.set_value("display", "menu_background_theme", menu_background_theme)
	config.set_value("display", "menu_ui_theme", menu_ui_theme)
	config.set_value("audio", "sound_volume", sound_volume_index)
	config.set_value("audio", "sound_volume_percent", sound_volume_percent)
	config.set_value("audio", "music_volume", music_volume_index)
	config.set_value("audio", "music_volume_percent", music_volume_percent)
	config.set_value("audio", "defaults_version", AUDIO_DEFAULTS_VERSION)
	config.set_value("audio", "music_track", music_track_index)
	config.set_value("audio", "music_paused", music_is_paused)
	config.set_value("audio", "music_player_hidden", music_player_hidden)
	config.set_value("audio", "music_repeat", music_repeat_enabled)
	config.set_value("audio", "music_shuffle", music_shuffle_enabled)
	var saved_custom_music_paths := PackedStringArray()
	for custom_music_path in custom_music_paths:
		saved_custom_music_paths.append(custom_music_path)
	config.set_value("audio", "custom_music_paths", saved_custom_music_paths)
	_save_local_statistics(config)
	config.set_value(
		"display",
		"fullscreen",
		DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
	)
	config.save(persistent_settings_path)


func _load_local_statistics(config: ConfigFile) -> void:
	local_statistics["completed_games"] = maxi(0, int(config.get_value("statistics", "completed_games", 0)))
	local_statistics["wins"] = maxi(0, int(config.get_value("statistics", "wins", 0)))
	local_statistics["second_places"] = maxi(0, int(config.get_value("statistics", "second_places", 0)))
	local_statistics["third_places"] = maxi(0, int(config.get_value("statistics", "third_places", 0)))
	local_statistics["fourth_places"] = maxi(0, int(config.get_value("statistics", "fourth_places", 0)))
	local_statistics["best_score"] = int(config.get_value("statistics", "best_score", 0))
	local_statistics["has_best_score"] = bool(config.get_value("statistics", "has_best_score", false))
	local_statistics["last_place"] = clampi(int(config.get_value("statistics", "last_place", 0)), 0, PLAYER_NAMES.size())
	local_statistics["last_score"] = int(config.get_value("statistics", "last_score", 0))
	local_statistics["last_exact_orders"] = maxi(0, int(config.get_value("statistics", "last_exact_orders", 0)))
	local_statistics["last_shared_place"] = bool(config.get_value("statistics", "last_shared_place", false))
	local_statistics["season_key"] = str(config.get_value("statistics", "season_key", ""))
	local_statistics["season_games"] = maxi(0, int(config.get_value("statistics", "season_games", 0)))
	local_statistics["season_wins"] = maxi(0, int(config.get_value("statistics", "season_wins", 0)))
	local_statistics["season_losses"] = maxi(0, int(config.get_value("statistics", "season_losses", 0)))
	local_statistics["season_mvp"] = maxi(0, int(config.get_value("statistics", "season_mvp", 0)))
	local_statistics["season_points"] = maxf(0.0, float(config.get_value("statistics", "season_points", 0.0)))
	local_statistics["season_total_games"] = maxi(0, int(config.get_value("statistics", "season_total_games", 0)))
	_ensure_current_season_statistics()


func _save_local_statistics(config: ConfigFile) -> void:
	config.set_value("statistics", "completed_games", int(local_statistics["completed_games"]))
	config.set_value("statistics", "wins", int(local_statistics["wins"]))
	config.set_value("statistics", "second_places", int(local_statistics["second_places"]))
	config.set_value("statistics", "third_places", int(local_statistics["third_places"]))
	config.set_value("statistics", "fourth_places", int(local_statistics["fourth_places"]))
	config.set_value("statistics", "best_score", int(local_statistics["best_score"]))
	config.set_value("statistics", "has_best_score", bool(local_statistics["has_best_score"]))
	config.set_value("statistics", "last_place", int(local_statistics["last_place"]))
	config.set_value("statistics", "last_score", int(local_statistics["last_score"]))
	config.set_value("statistics", "last_exact_orders", int(local_statistics["last_exact_orders"]))
	config.set_value("statistics", "last_shared_place", bool(local_statistics["last_shared_place"]))
	config.set_value("statistics", "season_key", str(local_statistics["season_key"]))
	config.set_value("statistics", "season_games", int(local_statistics["season_games"]))
	config.set_value("statistics", "season_wins", int(local_statistics["season_wins"]))
	config.set_value("statistics", "season_losses", int(local_statistics["season_losses"]))
	config.set_value("statistics", "season_mvp", int(local_statistics["season_mvp"]))
	config.set_value("statistics", "season_points", float(local_statistics["season_points"]))
	config.set_value("statistics", "season_total_games", int(local_statistics["season_total_games"]))


func _has_saved_session() -> bool:
	return FileAccess.file_exists(session_save_path)


func _save_current_session() -> bool:
	if is_bug_report_review_mode or game.current_round.state == Round.State.SETUP or _is_full_game_complete():
		return false

	var save_file := FileAccess.open(session_save_path, FileAccess.WRITE)
	if save_file == null:
		push_error("Не удалось открыть файл сохранения партии.")
		return false

	var save_data := _create_session_save_data()
	save_data["bug_report_timeline"] = bug_report_timeline.duplicate(true)
	save_file.store_var(save_data, false)
	save_file.flush()
	var saved_ok := save_file.get_error() == OK
	save_file.close()
	return saved_ok


func _delete_saved_session() -> void:
	if _has_saved_session():
		DirAccess.remove_absolute(ProjectSettings.globalize_path(session_save_path))


func _create_session_save_data() -> Dictionary:
	var actions: Array[String] = []
	for action in recent_actions:
		actions.append(action)

	return {
		"version": SESSION_SAVE_VERSION,
		"player_names": configured_player_names.duplicate(),
		"avatar_indices": configured_avatar_indices.duplicate(),
		"bot_difficulty": bot_difficulty,
		"history_mode": match_history_mode,
		"local_match_mode": local_match_mode,
		"game": _serialize_game_state(),
		"normal_round_index": normal_round_index,
		"dark_round_index": dark_round_index,
		"no_trump_round_index": no_trump_round_index,
		"golden_round_index": golden_round_index,
		"misere_round_index": misere_round_index,
		"round_history": round_history.duplicate(true),
		"recent_actions": actions,
		"last_trick_text": last_trick_text,
		"action_text": action_text,
		"pending_joker_card": _serialize_optional_card(pending_joker_card),
		"pending_joker_suit": pending_joker_suit,
		"hand_sort_mode": hand_sort_mode,
		"score_sheet_visible": is_score_sheet_visible,
		"round_history_visible": is_round_history_visible
	}


func _serialize_game_state() -> Dictionary:
	var player_states: Array[Dictionary] = []

	for player in game.players:
		player_states.append({
			"hand": _serialize_cards(player.hand),
			"bid": player.bid,
			"tricks_taken": player.tricks_taken,
			"total_score": player.total_score,
			"exact_orders_completed": player.exact_orders_completed
		})

	return {
		"players": player_states,
		"deck_cards": _serialize_cards(game.deck.cards),
		"round": {
			"number": game.current_round.number,
			"cards_per_player": game.current_round.cards_per_player,
			"round_type": game.current_round.round_type,
			"trump": game.current_round.trump,
			"dealer_index": game.current_round.dealer_index,
			"player_count": game.current_round.player_count,
			"current_player_index": game.current_round.current_player_index,
			"lead_player_index": game.current_round.lead_player_index,
			"bids": game.current_round.bids.duplicate(),
			"bids_made": game.current_round.bids_made,
			"tricks_played": game.current_round.tricks_played,
			"state": game.current_round.state
		},
		"active_trick": _serialize_active_trick(),
		"trump_card": _serialize_optional_card(game.trump_card),
		"last_completed_trick_cards": _serialize_cards(game.last_completed_trick_cards),
		"last_completed_trick_played_by": game.last_completed_trick_played_by.duplicate(),
		"played_cards_this_round": _serialize_cards(game.played_cards_this_round),
		"played_cards_by_this_round": game.played_cards_by_this_round.duplicate(),
		"played_lead_suits_this_round": game.played_lead_suits_this_round.duplicate(),
		"last_completed_trick_joker_mode": game.last_completed_trick_joker_mode,
		"last_completed_trick_declared_suit": game.last_completed_trick_declared_suit,
		"last_completed_trick_forced_card_rank": game.last_completed_trick_forced_card_rank,
		"dealer_index": game.dealer_index,
		"last_trick_winner_index": game.last_trick_winner_index,
		"round_number": game.round_number,
		"cards_are_dealt": game.cards_are_dealt
	}


func _serialize_active_trick() -> Dictionary:
	if game.active_trick == null:
		return {}

	return {
		"player_count": game.active_trick.player_count,
		"trump": game.active_trick.trump,
		"leader_index": game.active_trick.leader_index,
		"current_player_index": game.active_trick.current_player_index,
		"lead_suit": game.active_trick.lead_suit,
		"joker_mode": game.active_trick.joker_mode,
		"declared_suit": game.active_trick.declared_suit,
		"forced_card_rank": game.active_trick.forced_card_rank,
		"played_cards": _serialize_cards(game.active_trick.played_cards),
		"played_by": game.active_trick.played_by.duplicate()
	}


func _serialize_cards(cards: Array[Card]) -> Array[Dictionary]:
	var serialized_cards: Array[Dictionary] = []

	for card in cards:
		serialized_cards.append(_serialize_card(card))

	return serialized_cards


func _serialize_optional_card(card: Card) -> Dictionary:
	return {} if card == null else _serialize_card(card)


func _serialize_card(card: Card) -> Dictionary:
	return {
		"suit": card.suit,
		"rank": card.rank,
		"is_joker": card.is_joker
	}


func _on_continue_saved_game_pressed() -> void:
	if not _load_saved_session():
		_delete_saved_session()
		_build_main_menu_content()
		return

	is_pause_menu_open = false
	_hide_main_menu()
	_refresh_ui()
	_advance_automatic_actions()


func _load_saved_session() -> bool:
	if not _has_saved_session():
		return false

	var save_file := FileAccess.open(session_save_path, FileAccess.READ)
	if save_file == null:
		return false

	var saved_data: Variant = save_file.get_var(false)
	if not (saved_data is Dictionary):
		return false

	var save_data: Dictionary = saved_data
	var restored := _restore_session_from_data(save_data, true)
	if restored:
		bug_report_timeline = _deserialize_bug_report_timeline(save_data.get("bug_report_timeline", []))
	return restored


func _restore_session_from_data(save_data: Dictionary, persist_settings: bool) -> bool:
	if int(save_data.get("version", 0)) != SESSION_SAVE_VERSION:
		return false

	var saved_names: Array = save_data.get("player_names", [])
	var saved_avatars: Array = save_data.get("avatar_indices", [])
	var game_data_variant: Variant = save_data.get("game", {})
	if saved_names.size() != PLAYER_NAMES.size() or saved_avatars.size() != PLAYER_NAMES.size() or not (game_data_variant is Dictionary):
		return false

	configured_player_names.clear()
	configured_avatar_indices.clear()
	for player_index in PLAYER_NAMES.size():
		var restored_name: String = str(saved_names[player_index])
		configured_player_names.append(_sanitize_player_name(restored_name, str(PLAYER_NAMES[player_index])))
		var max_avatar_index := CUSTOM_AVATAR_INDEX if player_index == HUMAN_PLAYER_INDEX else BUILT_IN_AVATAR_COUNT - 1
		configured_avatar_indices.append(clampi(int(saved_avatars[player_index]), 0, max_avatar_index))

	if configured_avatar_indices[HUMAN_PLAYER_INDEX] == CUSTOM_AVATAR_INDEX and custom_profile_avatar_path.is_empty():
		configured_avatar_indices[HUMAN_PLAYER_INDEX] = 0

	bot_difficulty = clampi(int(save_data.get("bot_difficulty", BotDifficulty.NORMAL)), 0, BOT_DIFFICULTY_COUNT - 1)
	match_history_mode = NetworkHost.HistoryMode.FULL
	local_match_mode = str(save_data.get("local_match_mode", SteamBridge.MATCH_MODE_CLASSIC))
	if local_match_mode != SteamBridge.MATCH_MODE_TEAMS_2V2:
		local_match_mode = SteamBridge.MATCH_MODE_CLASSIC
	var restored_game := _deserialize_game_state(game_data_variant, configured_player_names)
	if restored_game == null:
		return false

	game = restored_game
	last_announced_round_type = game.current_round.round_type
	last_announced_round_number = game.current_round.number
	normal_round_index = int(save_data.get("normal_round_index", 0))
	dark_round_index = int(save_data.get("dark_round_index", -1))
	no_trump_round_index = int(save_data.get("no_trump_round_index", -1))
	golden_round_index = int(save_data.get("golden_round_index", -1))
	misere_round_index = int(save_data.get("misere_round_index", -1))
	last_trick_text = str(save_data.get("last_trick_text", "Взятка ещё не началась"))
	action_text = str(save_data.get("action_text", "Партия продолжена."))
	hand_sort_mode = clampi(int(save_data.get("hand_sort_mode", HandSortMode.BY_SUIT)), HandSortMode.BY_SUIT, HandSortMode.TRUMPS_LEFT)
	is_score_sheet_visible = bool(save_data.get("score_sheet_visible", false))
	is_round_history_visible = false if mobile_table_layout else bool(save_data.get("round_history_visible", false))

	round_history.clear()
	var saved_round_history: Array = save_data.get("round_history", [])
	for record in saved_round_history:
		if record is Dictionary:
			round_history.append(record)

	recent_actions.clear()
	var saved_actions: Array = save_data.get("recent_actions", [])
	for saved_action in saved_actions:
		recent_actions.append(str(saved_action))

	is_processing_automatic_actions = false
	test_checkpoints.clear()
	pending_test_checkpoint.clear()
	var pending_joker_data_variant: Variant = save_data.get("pending_joker_card", {})
	pending_joker_card = null
	if pending_joker_data_variant is Dictionary:
		pending_joker_card = _deserialize_optional_card(pending_joker_data_variant)
	pending_joker_suit = clampi(int(save_data.get("pending_joker_suit", -1)), -1, Card.Suit.DIAMONDS)
	_reset_trick_presentation()
	_restore_next_round_button()
	if persist_settings:
		_save_persistent_settings()
	return true


func _load_bug_report_from_path(report_path: String) -> bool:
	var report_file := FileAccess.open(report_path, FileAccess.READ)
	if report_file == null:
		return false

	var report_data_variant: Variant = report_file.get_var(false)
	if not (report_data_variant is Dictionary):
		return false

	var report_data: Dictionary = report_data_variant
	if str(report_data.get("format", "")) != "project_joker_bug_report":
		return false
	if int(report_data.get("report_version", 0)) != BUG_REPORT_FORMAT_VERSION:
		return false

	var session_data_variant: Variant = report_data.get("session", {})
	if not (session_data_variant is Dictionary):
		return false

	_capture_configuration_before_bug_report_review()
	var session_data: Dictionary = session_data_variant
	bug_report_review_timeline = _deserialize_bug_report_timeline(report_data.get("timeline", []))
	bug_report_review_timeline.append({
		"label": "Момент создания отчёта",
		"session": session_data.duplicate(true)
	})
	bug_report_review_index = bug_report_review_timeline.size() - 1
	bug_report_review_description = str(report_data.get("description", "")).strip_edges()
	is_bug_report_review_mode = true
	if not _show_bug_report_timeline_state(bug_report_review_index):
		is_bug_report_review_mode = false
		bug_report_review_timeline.clear()
		bug_report_review_index = -1
		bug_report_review_description = ""
		_restore_configuration_after_bug_report_review()
		return false

	return true


func _deserialize_bug_report_timeline(timeline_data: Variant) -> Array[Dictionary]:
	var timeline: Array[Dictionary] = []
	if not (timeline_data is Array):
		return timeline

	for timeline_item_variant in timeline_data:
		if not (timeline_item_variant is Dictionary):
			continue
		var timeline_item: Dictionary = timeline_item_variant
		var timeline_session_variant: Variant = timeline_item.get("session", {})
		if not (timeline_session_variant is Dictionary):
			continue
		timeline.append({
			"label": str(timeline_item.get("label", "Предыдущее состояние")),
			"session": (timeline_session_variant as Dictionary).duplicate(true)
		})

	return timeline


func _show_bug_report_timeline_state(index: int) -> bool:
	if index < 0 or index >= bug_report_review_timeline.size():
		return false

	var timeline_item: Dictionary = bug_report_review_timeline[index]
	var session_data_variant: Variant = timeline_item.get("session", {})
	if not (session_data_variant is Dictionary):
		return false

	if not _restore_session_from_data(session_data_variant, false):
		return false

	bug_report_review_index = index
	if configured_avatar_indices[HUMAN_PLAYER_INDEX] == CUSTOM_AVATAR_INDEX:
		# Личная картинка автора отчёта не передаётся и не должна подменяться
		# личной картинкой разработчика при просмотре чужого отчёта.
		configured_avatar_indices[HUMAN_PLAYER_INDEX] = 0
	_restore_next_round_button()
	_stop_human_turn_timer()
	if bug_report_review_index == bug_report_review_timeline.size() - 1 and not bug_report_review_description.is_empty():
		recent_actions.append("Описание ошибки: %s" % bug_report_review_description)
	action_text = "Отчёт: %d из %d" % [bug_report_review_index + 1, bug_report_review_timeline.size()]
	_refresh_ui()

	return true


func _on_bug_report_timeline_previous_pressed() -> void:
	_show_bug_report_timeline_state(bug_report_review_index - 1)


func _on_bug_report_timeline_next_pressed() -> void:
	_show_bug_report_timeline_state(bug_report_review_index + 1)


func _capture_configuration_before_bug_report_review() -> void:
	report_restore_player_names = configured_player_names.duplicate()
	report_restore_avatar_indices = configured_avatar_indices.duplicate()
	report_restore_bot_difficulty = bot_difficulty


func _restore_configuration_after_bug_report_review() -> void:
	if report_restore_player_names.size() == PLAYER_NAMES.size():
		configured_player_names = report_restore_player_names.duplicate()
	if report_restore_avatar_indices.size() == PLAYER_NAMES.size():
		configured_avatar_indices = report_restore_avatar_indices.duplicate()
	bot_difficulty = report_restore_bot_difficulty
	report_restore_player_names.clear()
	report_restore_avatar_indices.clear()


func _close_bug_report_review() -> void:
	if not is_bug_report_review_mode:
		return

	is_bug_report_review_mode = false
	is_pause_menu_open = false
	_stop_human_turn_timer()
	_restore_configuration_after_bug_report_review()
	bug_report_review_timeline.clear()
	bug_report_review_index = -1
	bug_report_review_description = ""
	_reset_game_session()
	_show_main_menu()


func _deserialize_game_state(game_data: Dictionary, player_names: Array[String]) -> Game:
	var player_states: Array = game_data.get("players", [])
	var round_data_variant: Variant = game_data.get("round", {})
	if player_states.size() != PLAYER_NAMES.size() or not (round_data_variant is Dictionary):
		return null

	var restored_game := Game.new(player_names)
	var restored_player_states: Array[Dictionary] = []
	for player_state_variant in player_states:
		if not (player_state_variant is Dictionary):
			return null
		var player_state: Dictionary = player_state_variant
		var hand_data: Array = player_state.get("hand", [])
		restored_player_states.append({
			"hand": _deserialize_cards(hand_data),
			"bid": int(player_state.get("bid", -1)),
			"tricks_taken": int(player_state.get("tricks_taken", 0)),
			"total_score": int(player_state.get("total_score", 0)),
			"exact_orders_completed": int(player_state.get("exact_orders_completed", 0))
		})

	var round_data: Dictionary = round_data_variant
	var active_trick_data: Dictionary = game_data.get("active_trick", {})
	var trump_card_data: Dictionary = game_data.get("trump_card", {})
	var deck_cards_data: Array = game_data.get("deck_cards", [])
	var last_cards_data: Array = game_data.get("last_completed_trick_cards", [])
	var played_by_data: Array = game_data.get("last_completed_trick_played_by", [])
	var round_played_cards_data: Array = game_data.get("played_cards_this_round", [])
	var round_played_by_data: Array = game_data.get("played_cards_by_this_round", [])
	var bids_data: Array = round_data.get("bids", [])

	restored_game.restore_snapshot({
		"players": restored_player_states,
		"deck_cards": _deserialize_cards(deck_cards_data),
		"round": {
			"number": int(round_data.get("number", 0)),
			"cards_per_player": int(round_data.get("cards_per_player", 0)),
			"round_type": int(round_data.get("round_type", Round.RoundType.NORMAL)),
			"trump": int(round_data.get("trump", Round.TrumpSuit.NONE)),
			"dealer_index": int(round_data.get("dealer_index", -1)),
			"player_count": int(round_data.get("player_count", PLAYER_NAMES.size())),
			"current_player_index": int(round_data.get("current_player_index", -1)),
			"lead_player_index": int(round_data.get("lead_player_index", -1)),
			"bids": bids_data,
			"bids_made": int(round_data.get("bids_made", 0)),
			"tricks_played": int(round_data.get("tricks_played", 0)),
			"state": int(round_data.get("state", Round.State.SETUP))
		},
		"active_trick": _deserialize_active_trick(active_trick_data),
		"trump_card": _deserialize_optional_card(trump_card_data),
		"last_completed_trick_cards": _deserialize_cards(last_cards_data),
		"last_completed_trick_played_by": played_by_data,
		"played_cards_this_round": _deserialize_cards(round_played_cards_data),
		"played_cards_by_this_round": round_played_by_data,
		"played_lead_suits_this_round": game_data.get("played_lead_suits_this_round", []),
		"last_completed_trick_joker_mode": int(game_data.get("last_completed_trick_joker_mode", Trick.JokerMode.NONE)),
		"last_completed_trick_declared_suit": int(game_data.get("last_completed_trick_declared_suit", -1)),
		"last_completed_trick_forced_card_rank": int(game_data.get("last_completed_trick_forced_card_rank", Trick.ForcedCardRank.NONE)),
		"dealer_index": int(game_data.get("dealer_index", -1)),
		"last_trick_winner_index": int(game_data.get("last_trick_winner_index", -1)),
		"round_number": int(game_data.get("round_number", 0)),
		"cards_are_dealt": bool(game_data.get("cards_are_dealt", false))
	})

	return restored_game


func _deserialize_active_trick(trick_data: Dictionary) -> Dictionary:
	if trick_data.is_empty():
		return {}

	var played_cards_data: Array = trick_data.get("played_cards", [])
	var played_by_data: Array = trick_data.get("played_by", [])
	return {
		"player_count": int(trick_data.get("player_count", PLAYER_NAMES.size())),
		"trump": int(trick_data.get("trump", Round.TrumpSuit.NONE)),
		"leader_index": int(trick_data.get("leader_index", -1)),
		"current_player_index": int(trick_data.get("current_player_index", -1)),
		"lead_suit": int(trick_data.get("lead_suit", -1)),
		"joker_mode": int(trick_data.get("joker_mode", Trick.JokerMode.NONE)),
		"declared_suit": int(trick_data.get("declared_suit", -1)),
		"forced_card_rank": int(trick_data.get("forced_card_rank", Trick.ForcedCardRank.NONE)),
		"played_cards": _deserialize_cards(played_cards_data),
		"played_by": played_by_data
	}


func _deserialize_cards(cards_data: Array) -> Array[Card]:
	var cards: Array[Card] = []

	for card_data_variant in cards_data:
		if not (card_data_variant is Dictionary):
			continue
		var card: Card = _deserialize_card(card_data_variant)
		if card != null:
			cards.append(card)

	return cards


func _deserialize_optional_card(card_data: Dictionary) -> Card:
	return null if card_data.is_empty() else _deserialize_card(card_data)


func _deserialize_card(card_data: Dictionary) -> Card:
	var card := Card.new()
	card.suit = clampi(int(card_data.get("suit", Card.Suit.CLUBS)), Card.Suit.CLUBS, Card.Suit.DIAMONDS)
	card.rank = clampi(int(card_data.get("rank", Card.Rank.SIX)), Card.Rank.SIX, Card.Rank.ACE)
	card.is_joker = bool(card_data.get("is_joker", false))
	return card


func _restore_next_round_button() -> void:
	var round_is_finished := game.current_round.state == Round.State.FINISHED
	next_round_button.visible = round_is_finished
	next_round_button.disabled = is_bug_report_review_mode

	if not round_is_finished:
		return

	if _is_full_game_complete():
		next_round_button.text = "Партия завершена"
		next_round_button.disabled = true
	elif _is_normal_round() and normal_round_index >= NORMAL_ROUND_COUNT - 1:
		next_round_button.text = "Начать тёмную серию"
	elif _is_dark_round() and dark_round_index >= DARK_ROUND_COUNT - 1:
		next_round_button.text = "Начать бескозырную серию"
	elif _is_no_trump_round() and no_trump_round_index >= NO_TRUMP_ROUND_COUNT - 1:
		next_round_button.text = "Начать золотую серию"
	elif _is_golden_round() and golden_round_index >= GOLDEN_ROUND_COUNT - 1:
		next_round_button.text = "Начать мизерную серию"
	else:
		next_round_button.text = "Следующая раздача"


func _get_bot_action_delay() -> float:
	match bot_speed_index:
		0:
			return 0.75
		2:
			return 0.2

	return 0.45


func _create_sound_players() -> void:
	sound_streams[SoundEffect.DEAL] = [
		preload("res://Assets/Audio/KenneyCasino/card-shuffle.ogg")
	]
	sound_streams[SoundEffect.CARD] = [
		preload("res://Assets/Audio/KenneyCasino/card-place-1.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-place-2.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-place-3.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-place-4.ogg")
	]
	sound_streams[SoundEffect.TRICK] = [
		preload("res://Assets/Audio/KenneyCasino/card-shove-1.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-shove-2.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-shove-3.ogg"),
		preload("res://Assets/Audio/KenneyCasino/card-shove-4.ogg")
	]
	sound_streams[SoundEffect.TURN_START] = [
		preload("res://Assets/Audio/KenneyCasino/chip-lay-1.ogg"),
		preload("res://Assets/Audio/KenneyCasino/chip-lay-2.ogg"),
		preload("res://Assets/Audio/KenneyCasino/chip-lay-3.ogg")
	]
	sound_streams[SoundEffect.TURN_REMINDER] = [
		preload("res://Assets/Audio/KenneyCasino/chips-collide-1.ogg"),
		preload("res://Assets/Audio/KenneyCasino/chips-collide-2.ogg"),
		preload("res://Assets/Audio/KenneyCasino/chips-collide-3.ogg"),
		preload("res://Assets/Audio/KenneyCasino/chips-collide-4.ogg")
	]
	# После мягкого первого напоминания используем собственный короткий
	# восходящий звон: он заметнее фишек и не требует отдельного аудио-ассета.
	sound_streams[SoundEffect.TURN_REMINDER_URGENT] = _create_double_reminder_chime()

	for player_number in 3:
		var player := AudioStreamPlayer.new()
		player.name = "SoundEffectPlayer%d" % player_number
		player.bus = &"Master"
		add_child(player)
		sound_players.append(player)

	for player_number in 3:
		var soundpad_player := AudioStreamPlayer.new()
		soundpad_player.name = "SoundpadPlayer%d" % player_number
		soundpad_player.bus = &"Master"
		soundpad_player.set_meta("source_player_index", -1)
		soundpad_player.set_meta("source_relative_slot", -1)
		soundpad_player.finished.connect(_on_soundpad_player_finished.bind(soundpad_player))
		add_child(soundpad_player)
		soundpad_players.append(soundpad_player)

	_apply_sound_volume()


func _create_procedural_sound(
	start_frequency: float,
	end_frequency: float,
	duration: float,
	amplitude: float,
	overtone_mix: float
) -> AudioStreamWAV:
	var mix_rate := 22050
	var sample_count: int = maxi(1, roundi(duration * mix_rate))
	var data := PackedByteArray()
	data.resize(sample_count * 2)
	var phase := 0.0

	for sample_index in sample_count:
		var progress: float = float(sample_index) / float(sample_count)
		var frequency := lerpf(start_frequency, end_frequency, progress)
		phase = fposmod(phase + frequency / float(mix_rate), 1.0)
		var tone := sin(phase * TAU)
		var overtone := sin(phase * TAU * 2.03)
		var attack := minf(progress / 0.012, 1.0)
		var release := pow(maxf(0.0, 1.0 - progress), 1.7)
		var sample: float = (tone + overtone * overtone_mix) * attack * release * amplitude
		_write_pcm_sample(data, sample_index, sample)

	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = mix_rate
	stream.stereo = false
	stream.data = data
	return stream


func _create_double_reminder_chime() -> AudioStreamWAV:
	var mix_rate := 22050
	var duration := 0.46
	var sample_count := roundi(duration * mix_rate)
	var data := PackedByteArray()
	data.resize(sample_count * 2)
	var strike_starts := [0.0, 0.19]
	var strike_frequencies := [1320.0, 1660.0]

	for sample_index in sample_count:
		var time_seconds := float(sample_index) / float(mix_rate)
		var sample := 0.0
		for strike_index in strike_starts.size():
			var elapsed: float = time_seconds - float(strike_starts[strike_index])
			if elapsed < 0.0 or elapsed >= 0.27:
				continue
			var frequency: float = float(strike_frequencies[strike_index])
			var attack := minf(elapsed / 0.004, 1.0)
			var release := pow(maxf(0.0, 1.0 - elapsed / 0.27), 2.35)
			var fundamental := sin(TAU * frequency * elapsed)
			var bell_overtone := sin(TAU * frequency * 2.42 * elapsed) * 0.46
			var shimmer := sin(TAU * frequency * 3.87 * elapsed) * 0.18
			sample += (fundamental + bell_overtone + shimmer) * attack * release * 0.36
		_write_pcm_sample(data, sample_index, clampf(sample, -1.0, 1.0))

	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = mix_rate
	stream.stereo = false
	stream.data = data
	return stream


func _play_sound(effect: SoundEffect) -> void:
	if sound_volume_percent <= 0 or sound_volume_index == 0 or not sound_streams.has(effect):
		return

	var sound_player := _get_available_sound_player()
	if sound_player == null:
		return

	var sound_entry: Variant = sound_streams[effect]
	var stream: AudioStream
	if sound_entry is Array:
		var variants: Array = sound_entry
		if not variants.is_empty():
			stream = variants.pick_random() as AudioStream
	else:
		stream = sound_entry as AudioStream
	if stream == null:
		return

	sound_player.stream = stream
	sound_player.play()


func _get_available_sound_player() -> AudioStreamPlayer:
	for player in sound_players:
		if not player.playing:
			return player

	if sound_players.is_empty():
		return null

	var player := sound_players[next_sound_player_index]
	next_sound_player_index = (next_sound_player_index + 1) % sound_players.size()
	return player


func _play_soundpad_stream(
	stream: AudioStream,
	source_player_index := -1,
	source_relative_slot := -1
) -> void:
	if stream == null or sound_volume_percent <= 0 or sound_volume_index == 0:
		return

	var soundpad_player := _get_available_soundpad_player()
	if soundpad_player == null:
		return

	soundpad_player.stream = stream
	soundpad_player.set_meta("source_player_index", source_player_index)
	soundpad_player.set_meta("source_relative_slot", source_relative_slot)
	_set_soundpad_actor_playing(source_relative_slot, true)
	soundpad_player.play()


func _get_available_soundpad_player() -> AudioStreamPlayer:
	for player in soundpad_players:
		if not player.playing:
			return player

	if soundpad_players.is_empty():
		return null

	var player := soundpad_players[next_soundpad_player_index]
	next_soundpad_player_index = (next_soundpad_player_index + 1) % soundpad_players.size()
	_release_soundpad_player_indicator(player)
	player.stop()
	return player


func _on_soundpad_player_finished(player: AudioStreamPlayer) -> void:
	_release_soundpad_player_indicator(player)


func _release_soundpad_player_indicator(player: AudioStreamPlayer) -> void:
	if not is_instance_valid(player):
		return
	var relative_slot := int(player.get_meta("source_relative_slot", -1))
	player.set_meta("source_player_index", -1)
	player.set_meta("source_relative_slot", -1)
	_set_soundpad_actor_playing(relative_slot, false)


func _set_soundpad_actor_playing(relative_slot: int, is_playing: bool) -> void:
	if relative_slot < 0 or relative_slot >= avatar_soundpad_indicators.size():
		return
	var active_count := int(soundpad_active_indicator_counts.get(relative_slot, 0))
	active_count = active_count + 1 if is_playing else maxi(0, active_count - 1)
	if active_count > 0:
		soundpad_active_indicator_counts[relative_slot] = active_count
	else:
		soundpad_active_indicator_counts.erase(relative_slot)
	avatar_soundpad_indicators[relative_slot].visible = active_count > 0


func _stop_soundpad_for_network_player(player_index: int) -> void:
	for player in soundpad_players:
		if int(player.get_meta("source_player_index", -1)) != player_index:
			continue
		_release_soundpad_player_indicator(player)
		player.stop()


func _stop_all_soundpad_playback() -> void:
	for player in soundpad_players:
		_release_soundpad_player_indicator(player)
		player.stop()
	soundpad_active_indicator_counts.clear()
	for indicator in avatar_soundpad_indicators:
		indicator.visible = false


func _apply_sound_volume() -> void:
	var volume_db := _get_sound_volume_db()

	for player in sound_players:
		player.volume_db = volume_db

	for player in soundpad_players:
		player.volume_db = volume_db


func _get_sound_volume_db() -> float:
	if sound_volume_percent <= 0:
		return -80.0

	return lerpf(-32.0, -8.0, float(sound_volume_percent) / 100.0)


func _get_sound_volume_percent_for_index(selected_index: int) -> int:
	match selected_index:
		0:
			return 0
		1:
			return 30
		2:
			return 60
		3:
			return 100

	return 60


func _get_sound_volume_index_for_percent(percent: int) -> int:
	if percent <= 0:
		return 0
	if percent <= 35:
		return 1
	if percent <= 75:
		return 2
	return 3


func _create_background_music_player() -> void:
	background_music_player = AudioStreamPlayer.new()
	background_music_player.name = "BackgroundMusicPlayer"
	background_music_player.bus = &"Master"
	for track_index in MUSIC_TRACK_COUNT:
		background_music_streams.append(_create_background_music_stream(track_index))
	_ensure_valid_music_track_index()
	background_music_player.stream = _get_selected_music_stream()
	background_music_player.finished.connect(_on_background_music_finished)
	add_child(background_music_player)
	_apply_music_volume()


func _create_background_music_stream(track_index: int) -> AudioStreamWAV:
	var mix_rate := 22050
	var duration := 12.0
	var sample_count: int = roundi(duration * mix_rate)
	var data := PackedByteArray()
	data.resize(sample_count * 2)
	var chords: Array[Array] = []
	var step_duration := 0.5
	var pad_gain := 0.1
	var arpeggio_gain := 0.075
	var bass_gain := 0.045

	match track_index:
		1:
			chords = [
				[146.83, 174.61, 220.0, 293.66],
				[110.0, 146.83, 174.61, 220.0],
				[130.81, 164.81, 196.0, 261.63],
				[123.47, 146.83, 196.0, 246.94]
			]
			step_duration = 0.75
			pad_gain = 0.085
			arpeggio_gain = 0.06
			bass_gain = 0.055
		2:
			chords = [
				[196.0, 246.94, 293.66, 392.0],
				[174.61, 220.0, 261.63, 349.23],
				[164.81, 207.65, 246.94, 329.63],
				[146.83, 196.0, 246.94, 293.66]
			]
			step_duration = 0.375
			pad_gain = 0.07
			arpeggio_gain = 0.09
			bass_gain = 0.035
		_:
			chords = [
				[164.81, 196.0, 246.94, 293.66],
				[130.81, 164.81, 196.0, 261.63],
				[196.0, 246.94, 293.66, 392.0],
				[146.83, 174.61, 220.0, 293.66]
			]

	var chord_duration := duration / float(chords.size())

	for sample_index in sample_count:
		var time: float = float(sample_index) / float(mix_rate)
		var progress: float = time / duration
		var chord_index: int = mini(int(time / chord_duration), chords.size() - 1)
		var chord: Array = chords[chord_index]
		var chord_time := fmod(time, chord_duration)
		var chord_fade := sin(PI * chord_time / chord_duration)
		var pad := 0.0
		for note in chord:
			pad += sin(TAU * float(note) * time)
		pad /= float(chord.size())

		var step_index: int = int(time / step_duration) % chord.size()
		var step_time := fmod(time, step_duration)
		var arpeggio_envelope := pow(sin(PI * step_time / step_duration), 1.6)
		var arpeggio := sin(TAU * float(chord[step_index]) * 2.0 * time) * arpeggio_envelope
		if track_index == 1:
			arpeggio = (arpeggio * 0.72 + sin(TAU * float(chord[step_index]) * 3.0 * time) * 0.28 * arpeggio_envelope)
		elif track_index == 2:
			arpeggio = sin(TAU * float(chord[step_index]) * 3.0 * time) * arpeggio_envelope
		var bass := sin(TAU * float(chord[0]) * 0.5 * time)
		var loop_fade := pow(sin(PI * progress), 0.5)
		var sample: float = (pad * pad_gain * chord_fade + arpeggio * arpeggio_gain + bass * bass_gain) * loop_fade
		_write_pcm_sample(data, sample_index, sample)

	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = mix_rate
	stream.stereo = false
	stream.loop_mode = AudioStreamWAV.LOOP_DISABLED
	stream.loop_begin = 0
	stream.loop_end = sample_count
	stream.data = data
	return stream


func _write_pcm_sample(data: PackedByteArray, sample_index: int, sample: float) -> void:
	var sample_value: int = clampi(roundi(clampf(sample, -1.0, 1.0) * 32767.0), -32767, 32767)
	var unsigned_sample: int = sample_value if sample_value >= 0 else sample_value + 65536
	data[sample_index * 2] = unsigned_sample & 0xff
	data[sample_index * 2 + 1] = (unsigned_sample >> 8) & 0xff


func _start_background_music() -> void:
	if background_music_player == null or music_volume_percent == 0 or music_is_paused or background_music_player.playing:
		return

	background_music_player.play(music_playback_position)
	music_playback_position = 0.0


func _stop_background_music() -> void:
	if background_music_player != null:
		background_music_player.stop()


func _apply_selected_music_track() -> void:
	if background_music_player == null or background_music_streams.is_empty():
		return

	_ensure_valid_music_track_index()
	_stop_background_music()
	music_playback_position = 0.0
	background_music_player.stream = _get_selected_music_stream()


func _on_background_music_finished() -> void:
	if music_is_paused or menu_overlay.visible:
		return

	if music_repeat_enabled:
		background_music_player.play()
		return

	var available_track_count := _get_available_music_track_count()
	if available_track_count <= 0:
		return

	if music_shuffle_enabled and available_track_count > 1:
		var next_track_index := music_track_index
		while next_track_index == music_track_index:
			next_track_index = bot_random.randi_range(0, available_track_count - 1)
		music_track_index = next_track_index
	else:
		music_track_index = (music_track_index + 1) % available_track_count

	music_playback_position = 0.0
	_apply_selected_music_track()
	_start_background_music()
	_save_persistent_settings()
	_refresh_music_player()
	_refresh_music_controls_popup()


func _apply_music_volume() -> void:
	if background_music_player != null:
		background_music_player.volume_db = _get_music_volume_db()


func _get_music_volume_db() -> float:
	if music_volume_percent <= 0:
		return -80.0

	return lerpf(-36.0, -15.0, float(music_volume_percent) / 100.0)


func _get_music_volume_percent_for_index(selected_index: int) -> int:
	match selected_index:
		0:
			return 0
		1:
			return 30
		2:
			return 60
		3:
			return 100

	return 30


func _get_music_volume_index_for_percent(percent: int) -> int:
	if percent <= 0:
		return 0
	if percent <= 35:
		return 1
	if percent <= 75:
		return 2
	return 3


func _get_music_track_label() -> String:
	return _get_music_track_label_for_index(music_track_index)


func _get_music_track_label_for_index(track_index: int) -> String:
	return _shorten_music_title(_get_full_music_track_label_for_index(track_index))


func _get_full_music_track_label_for_index(track_index: int) -> String:
	if track_index >= MUSIC_TRACK_COUNT:
		var custom_track_index := track_index - MUSIC_TRACK_COUNT
		var available_custom_tracks := _get_available_custom_music_paths()
		if custom_track_index >= 0 and custom_track_index < available_custom_tracks.size():
			return available_custom_tracks[custom_track_index].get_file()

	match track_index:
		1:
			return tr("MUSIC_TRACK_NIGHT_DECK")
		2:
			return tr("MUSIC_TRACK_WARM_CIRCLE")

	return tr("MUSIC_TRACK_QUIET_TABLE")


func _shorten_music_title(title: String) -> String:
	if title.length() <= MAX_MUSIC_TITLE_LENGTH:
		return title

	return "%s…" % title.left(MAX_MUSIC_TITLE_LENGTH - 1)


func _get_filtered_music_track_indices() -> Array[int]:
	var filtered_indices: Array[int] = []
	for track_index in _get_available_music_track_count():
		var track_title := _get_full_music_track_label_for_index(track_index).to_lower()
		if music_playlist_search_query.is_empty() or track_title.contains(music_playlist_search_query):
			filtered_indices.append(track_index)

	return filtered_indices


func _get_available_music_track_count() -> int:
	return MUSIC_TRACK_COUNT if mobile_table_layout else MUSIC_TRACK_COUNT + _get_available_custom_music_paths().size()


func _ensure_valid_music_track_index() -> void:
	if music_track_index < 0 or music_track_index >= _get_available_music_track_count():
		music_track_index = 0


func _get_selected_music_stream() -> AudioStream:
	if music_track_index >= MUSIC_TRACK_COUNT:
		var custom_track_index := music_track_index - MUSIC_TRACK_COUNT
		if custom_track_index >= 0 and custom_track_index < available_custom_music_paths.size():
			var selected_custom_path := available_custom_music_paths[custom_track_index]
			if custom_music_stream == null or loaded_custom_music_path != selected_custom_path:
				custom_music_stream = _load_custom_music_stream_from_path(selected_custom_path)
				loaded_custom_music_path = selected_custom_path if custom_music_stream != null else ""
			if custom_music_stream != null:
				return custom_music_stream

			available_custom_music_paths.erase(selected_custom_path)
			music_track_index = clampi(MUSIC_TRACK_COUNT + custom_track_index, 0, _get_available_music_track_count() - 1)
			loaded_custom_music_path = ""
			custom_music_stream = null
			_save_persistent_settings()
			return _get_selected_music_stream()

	return background_music_streams[clampi(music_track_index, 0, MUSIC_TRACK_COUNT - 1)]


func _get_available_custom_music_paths() -> Array[String]:
	return available_custom_music_paths


func _refresh_available_custom_music_paths() -> void:
	available_custom_music_paths.clear()
	for custom_music_path in custom_music_paths:
		available_custom_music_paths.append(custom_music_path)
	loaded_custom_music_path = ""
	custom_music_stream = null


func _is_custom_music_path_supported(custom_music_path: String) -> bool:
	if custom_music_path.is_empty() or not FileAccess.file_exists(custom_music_path):
		return false

	var file_size := FileAccess.get_size(custom_music_path)
	if file_size <= 0 or file_size > MAX_CUSTOM_MUSIC_FILE_SIZE_BYTES:
		return false

	return custom_music_path.get_extension().to_lower() in ["mp3", "ogg", "wav"]


func _load_custom_music_stream_from_path(custom_music_path: String) -> AudioStream:
	if not _is_custom_music_path_supported(custom_music_path):
		return null

	match custom_music_path.get_extension().to_lower():
		"mp3":
			var mp3_stream: AudioStreamMP3 = AudioStreamMP3.load_from_file(custom_music_path)
			if mp3_stream == null:
				return null
			mp3_stream.loop = false
			return mp3_stream
		"ogg":
			var ogg_stream: AudioStreamOggVorbis = AudioStreamOggVorbis.load_from_file(custom_music_path)
			if ogg_stream == null:
				return null
			ogg_stream.loop = false
			return ogg_stream
		"wav":
			var wav_stream: AudioStreamWAV = AudioStreamWAV.load_from_file(custom_music_path)
			if wav_stream == null:
				return null
			wav_stream.loop_mode = AudioStreamWAV.LOOP_DISABLED
			return wav_stream
		_:
			return null


func _create_music_controls_popup() -> void:
	music_controls_popup = PopupPanel.new()
	music_controls_popup.name = "MusicControlsPopup"
	music_controls_popup.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.02, 0.075, 0.05, 0.98), Color(0.7, 0.52, 0.16, 0.95), 2, 10, 4)
	)
	add_child(music_controls_popup)

	var margins := MarginContainer.new()
	margins.add_theme_constant_override("margin_left", 14)
	margins.add_theme_constant_override("margin_top", 12)
	margins.add_theme_constant_override("margin_right", 14)
	margins.add_theme_constant_override("margin_bottom", 12)
	music_controls_popup.add_child(margins)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	margins.add_child(content)

	music_popup_volume_title = Label.new()
	music_popup_volume_title.add_theme_font_size_override("font_size", 16)
	music_popup_volume_title.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	content.add_child(music_popup_volume_title)

	music_popup_volume_label = Label.new()
	music_popup_volume_label.add_theme_font_size_override("font_size", 14)
	music_popup_volume_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	content.add_child(music_popup_volume_label)

	music_popup_volume_slider = HSlider.new()
	music_popup_volume_slider.min_value = 0.0
	music_popup_volume_slider.max_value = 100.0
	music_popup_volume_slider.step = 1.0
	music_popup_volume_slider.custom_minimum_size = Vector2(0.0, 28.0)
	music_popup_volume_slider.value_changed.connect(_on_music_volume_slider_changed)
	content.add_child(music_popup_volume_slider)

	var play_modes := HBoxContainer.new()
	play_modes.add_theme_constant_override("separation", 8)
	content.add_child(play_modes)

	music_popup_repeat_button = Button.new()
	music_popup_repeat_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	music_popup_repeat_button.custom_minimum_size = Vector2(0.0, 32.0)
	music_popup_repeat_button.add_theme_font_size_override("font_size", 14)
	music_popup_repeat_button.pressed.connect(_on_music_repeat_pressed)
	play_modes.add_child(music_popup_repeat_button)

	music_popup_shuffle_button = Button.new()
	music_popup_shuffle_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	music_popup_shuffle_button.custom_minimum_size = Vector2(0.0, 32.0)
	music_popup_shuffle_button.add_theme_font_size_override("font_size", 14)
	music_popup_shuffle_button.pressed.connect(_on_music_shuffle_pressed)
	play_modes.add_child(music_popup_shuffle_button)

	var playlist_actions := HBoxContainer.new()
	playlist_actions.add_theme_constant_override("separation", 8)
	content.add_child(playlist_actions)

	music_popup_folder_button = Button.new()
	music_popup_folder_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	music_popup_folder_button.custom_minimum_size = Vector2(0.0, 32.0)
	music_popup_folder_button.add_theme_font_size_override("font_size", 14)
	music_popup_folder_button.pressed.connect(_on_music_popup_folder_pressed)
	playlist_actions.add_child(music_popup_folder_button)
	if mobile_table_layout:
		music_popup_folder_button.visible = false

	music_popup_clear_button = Button.new()
	music_popup_clear_button.custom_minimum_size = Vector2(112.0, 32.0)
	music_popup_clear_button.add_theme_font_size_override("font_size", 14)
	music_popup_clear_button.pressed.connect(_on_clear_profile_music_pressed)
	playlist_actions.add_child(music_popup_clear_button)
	if mobile_table_layout:
		music_popup_clear_button.visible = false

	music_popup_import_label = Label.new()
	music_popup_import_label.add_theme_font_size_override("font_size", 14)
	music_popup_import_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	music_popup_import_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	content.add_child(music_popup_import_label)
	if mobile_table_layout:
		music_popup_import_label.visible = false

	music_popup_playlist_title = Label.new()
	music_popup_playlist_title.add_theme_font_size_override("font_size", 16)
	music_popup_playlist_title.add_theme_color_override("font_color", Color(0.91, 0.96, 0.91, 1.0))
	content.add_child(music_popup_playlist_title)

	music_popup_search_input = LineEdit.new()
	music_popup_search_input.custom_minimum_size = Vector2(0.0, 32.0)
	music_popup_search_input.add_theme_font_size_override("font_size", 15)
	music_popup_search_input.text_changed.connect(_on_music_playlist_search_changed)
	content.add_child(music_popup_search_input)
	if mobile_table_layout:
		music_popup_search_input.visible = false

	var page_controls := HBoxContainer.new()
	page_controls.add_theme_constant_override("separation", 8)
	content.add_child(page_controls)

	music_popup_previous_page_button = Button.new()
	music_popup_previous_page_button.text = "◀"
	music_popup_previous_page_button.custom_minimum_size = Vector2(44.0, 30.0)
	music_popup_previous_page_button.pressed.connect(_on_music_playlist_previous_page_pressed)
	page_controls.add_child(music_popup_previous_page_button)

	music_popup_page_label = Label.new()
	music_popup_page_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	music_popup_page_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	music_popup_page_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	music_popup_page_label.add_theme_font_size_override("font_size", 14)
	music_popup_page_label.add_theme_color_override("font_color", Color(0.72, 0.85, 0.76, 1.0))
	page_controls.add_child(music_popup_page_label)

	music_popup_next_page_button = Button.new()
	music_popup_next_page_button.text = "▶"
	music_popup_next_page_button.custom_minimum_size = Vector2(44.0, 30.0)
	music_popup_next_page_button.pressed.connect(_on_music_playlist_next_page_pressed)
	page_controls.add_child(music_popup_next_page_button)
	if mobile_table_layout:
		page_controls.visible = false

	var playlist_scroll := ScrollContainer.new()
	playlist_scroll.custom_minimum_size = Vector2(0.0, 240.0)
	playlist_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	playlist_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	content.add_child(playlist_scroll)
	_apply_minimal_scrollbar_style(playlist_scroll)

	music_popup_playlist_container = VBoxContainer.new()
	music_popup_playlist_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	music_popup_playlist_container.add_theme_constant_override("separation", 5)
	playlist_scroll.add_child(music_popup_playlist_container)


func _create_tutorial_panel() -> void:
	tutorial_panel = PanelContainer.new()
	tutorial_panel.name = "TutorialPanel"
	tutorial_panel.z_index = 85
	tutorial_panel.visible = false
	tutorial_panel.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.028, 0.085, 0.055, 0.97), Color(0.78, 0.62, 0.24, 0.95), 2, 10, 4)
	)
	add_child(tutorial_panel)
	# Нижняя левая зона рядом с твоей рукой: здесь подсказка не закрывает
	# историю, карточки игроков, ставки и карты на столе.
	_set_control_layout(tutorial_panel, 0.0, 1.0, 0.0, 1.0, 40.0, -430.0, 380.0, -230.0)

	var margins := MarginContainer.new()
	margins.add_theme_constant_override("margin_left", 14)
	margins.add_theme_constant_override("margin_top", 12)
	margins.add_theme_constant_override("margin_right", 14)
	margins.add_theme_constant_override("margin_bottom", 12)
	tutorial_panel.add_child(margins)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 8)
	margins.add_child(content)

	tutorial_title_label = Label.new()
	tutorial_title_label.text = tr("TUTORIAL_HINT_TITLE")
	tutorial_title_label.add_theme_font_size_override("font_size", 17)
	tutorial_title_label.add_theme_color_override("font_color", Color(0.97, 0.86, 0.55, 1.0))
	content.add_child(tutorial_title_label)

	tutorial_text_label = Label.new()
	tutorial_text_label.custom_minimum_size = Vector2(0.0, 76.0)
	tutorial_text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tutorial_text_label.add_theme_font_size_override("font_size", 14)
	tutorial_text_label.add_theme_color_override("font_color", Color(0.88, 0.94, 0.88, 1.0))
	content.add_child(tutorial_text_label)

	tutorial_disable_button = Button.new()
	tutorial_disable_button.text = tr("TUTORIAL_HINT_DISABLE")
	tutorial_disable_button.custom_minimum_size = Vector2(0.0, 30.0)
	tutorial_disable_button.add_theme_font_size_override("font_size", 14)
	tutorial_disable_button.tooltip_text = tr("TUTORIAL_HINT_ENABLE_TOOLTIP")
	tutorial_disable_button.pressed.connect(_on_tutorial_disable_pressed)
	content.add_child(tutorial_disable_button)


func _queue_phone_tutorial_fit() -> void:
	call_deferred("_fit_phone_tutorial")


func _fit_phone_tutorial() -> void:
	if not mobile_table_layout or not is_instance_valid(tutorial_panel):
		return
	# Wrapped text can briefly report a tall minimum during a locale/layout change.
	# Shrink back after the container has measured the final width.
	tutorial_panel.size.y = maxf(218.0, tutorial_panel.get_combined_minimum_size().y)


func _refresh_tutorial_panel() -> void:
	if not is_instance_valid(tutorial_panel) or not is_instance_valid(tutorial_text_label):
		return

	tutorial_title_label.text = tr("TUTORIAL_HINT_TITLE")
	tutorial_disable_button.text = tr("TUTORIAL_HINT_DISABLE")
	tutorial_disable_button.tooltip_text = tr("TUTORIAL_HINT_ENABLE_TOOLTIP")
	var is_table_visible := menu_overlay != null and not menu_overlay.visible
	# Во время выбора условия Джокера важнее показать все кнопки решения.
	# Подсказка появится снова сразу после подтверждения выбора.
	var can_show_tutorial := tutorial_enabled and is_table_visible and game.current_round.state != Round.State.SETUP and pending_joker_card == null
	if mobile_table_layout:
		can_show_tutorial = can_show_tutorial and not sticker_picker.visible and not is_instance_valid(mobile_player_profile) and mobile_avatar_action_slot < 0
	tutorial_panel.visible = can_show_tutorial
	if not can_show_tutorial:
		return

	tutorial_text_label.text = _get_tutorial_hint_text()


func _get_tutorial_hint_text() -> String:
	match game.current_round.state:
		Round.State.BIDDING:
			if _is_dark_round():
				return tr("TUTORIAL_HINT_DARK")
			if game.current_round.current_player_index == HUMAN_PLAYER_INDEX:
				return tr("TUTORIAL_HINT_BID")
			return tr("TUTORIAL_HINT_OTHER_BID")
		Round.State.PLAYING:
			if pending_joker_card != null:
				return tr("TUTORIAL_HINT_JOKER_LEAD") if game.active_trick == null else tr("TUTORIAL_HINT_JOKER_REPLY")
			if _get_current_player_index() == HUMAN_PLAYER_INDEX:
				return tr("TUTORIAL_HINT_LEAD") if game.active_trick == null else tr("TUTORIAL_HINT_REPLY")
			return tr("TUTORIAL_HINT_OTHER_TURN")
		Round.State.FINISHED:
			return tr("TUTORIAL_HINT_FINISHED")
	return tr("TUTORIAL_HINT_WAIT")


func _refresh_music_controls_popup() -> void:
	if not is_instance_valid(music_popup_volume_title) or not is_instance_valid(music_popup_volume_label) or not is_instance_valid(music_popup_volume_slider) or not is_instance_valid(music_popup_repeat_button) or not is_instance_valid(music_popup_shuffle_button) or not is_instance_valid(music_popup_folder_button) or not is_instance_valid(music_popup_clear_button) or not is_instance_valid(music_popup_import_label) or not is_instance_valid(music_popup_playlist_title) or not is_instance_valid(music_popup_search_input) or not is_instance_valid(music_popup_previous_page_button) or not is_instance_valid(music_popup_next_page_button) or not is_instance_valid(music_popup_page_label) or not is_instance_valid(music_popup_playlist_container):
		return

	music_popup_volume_title.text = tr("MUSIC_VOLUME_TITLE")
	music_popup_volume_label.text = "%d%%" % music_volume_percent
	music_popup_volume_slider.set_value_no_signal(music_volume_percent)
	music_popup_repeat_button.text = tr("MUSIC_REPEAT_STATE") % tr("MUSIC_ON" if music_repeat_enabled else "MUSIC_OFF")
	music_popup_repeat_button.tooltip_text = tr("MUSIC_REPEAT_TOOLTIP")
	music_popup_shuffle_button.text = tr("MUSIC_SHUFFLE_STATE") % tr("MUSIC_ON" if music_shuffle_enabled else "MUSIC_OFF")
	music_popup_shuffle_button.tooltip_text = tr("MUSIC_SHUFFLE_TOOLTIP")
	music_popup_folder_button.text = tr("MUSIC_ADD_FOLDER")
	music_popup_clear_button.text = tr("MUSIC_CLEAR_CUSTOM")
	music_popup_clear_button.tooltip_text = tr("MUSIC_CLEAR_CUSTOM_TOOLTIP")
	music_popup_playlist_title.text = tr("MUSIC_PLAYLIST")
	music_popup_search_input.placeholder_text = tr("MUSIC_SEARCH_PLACEHOLDER")
	music_popup_import_label.text = last_music_import_status
	music_popup_import_label.visible = not last_music_import_status.is_empty()
	music_popup_clear_button.disabled = custom_music_paths.is_empty()
	if music_popup_search_input.text != music_playlist_search_query:
		music_popup_search_input.set_text(music_playlist_search_query)
	_clear_children(music_popup_playlist_container)

	var filtered_track_indices := _get_filtered_music_track_indices()
	var total_pages: int = maxi(1, ceili(float(filtered_track_indices.size()) / float(MUSIC_PLAYLIST_PAGE_SIZE)))
	music_playlist_page = clampi(music_playlist_page, 0, total_pages - 1)
	var first_result_index := music_playlist_page * MUSIC_PLAYLIST_PAGE_SIZE
	var last_result_index := mini(first_result_index + MUSIC_PLAYLIST_PAGE_SIZE, filtered_track_indices.size())
	music_popup_previous_page_button.disabled = music_playlist_page <= 0
	music_popup_next_page_button.disabled = music_playlist_page >= total_pages - 1
	if filtered_track_indices.is_empty():
		music_popup_page_label.text = tr("MUSIC_NOT_FOUND")
	else:
		music_popup_page_label.text = tr("MUSIC_PAGE_RANGE") % [first_result_index + 1, last_result_index, filtered_track_indices.size()]

	for result_index in range(first_result_index, last_result_index):
		var track_index: int = filtered_track_indices[result_index]
		var track_button := Button.new()
		track_button.text = "%s%s" % ["✓ " if track_index == music_track_index else "   ", _get_music_track_label_for_index(track_index)]
		track_button.tooltip_text = _get_full_music_track_label_for_index(track_index)
		track_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		track_button.custom_minimum_size = Vector2(0.0, 34.0)
		track_button.add_theme_font_size_override("font_size", 15)
		track_button.pressed.connect(_on_music_popup_track_pressed.bind(track_index))
		music_popup_playlist_container.add_child(track_button)


func _refresh_music_player() -> void:
	var is_table_visible := menu_overlay != null and not menu_overlay.visible
	music_player_panel.visible = is_table_visible and not music_player_hidden and not mobile_table_layout

	music_track_label.text = "♫ %s · %d%%" % [_get_music_track_label(), music_volume_percent]
	music_track_label.tooltip_text = _get_full_music_track_label_for_index(music_track_index)
	music_play_pause_button.text = tr("MUSIC_PLAY") if music_is_paused else tr("MUSIC_PAUSE")
	music_previous_button.disabled = false
	music_play_pause_button.disabled = false
	music_next_button.disabled = false
	music_playlist_button.disabled = false
	music_add_button.disabled = mobile_table_layout


func _reset_game_session() -> void:
	_stop_human_turn_timer()
	_reset_turn_reminder()
	_stop_all_soundpad_playback()
	for score_tween_variant in player_score_tweens.values():
		var score_tween := score_tween_variant as Tween
		if is_instance_valid(score_tween):
			score_tween.kill()
	player_score_tweens.clear()
	displayed_player_scores.clear()
	local_first_turn_roll_generation += 1
	local_first_turn_roll_active = false
	local_first_turn_roll_round = 0
	local_first_turn_roll_contenders.clear()
	local_first_turn_roll_values.clear()
	local_first_turn_roll_winner_index = -1
	if is_instance_valid(first_turn_roll_panel):
		first_turn_roll_panel.visible = false
	game = Game.new(configured_player_names)
	game_statistics_recorded_for_current_session = false
	statistics_return_to_final_menu = false
	normal_round_index = 0
	dark_round_index = -1
	no_trump_round_index = -1
	golden_round_index = -1
	misere_round_index = -1
	last_announced_round_type = -1
	last_announced_round_number = -1
	is_processing_automatic_actions = false
	is_score_sheet_visible = false
	is_round_history_visible = false
	hand_sort_mode = HandSortMode.BY_SUIT
	round_history.clear()
	recent_actions.clear()
	bug_report_timeline.clear()
	test_checkpoints.clear()
	pending_test_checkpoint.clear()
	undo_requests_for_current_decision = 0
	is_undo_vote_in_progress = false
	_reset_undo_vote_states()
	pending_joker_card = null
	pending_joker_suit = -1
	_reset_trick_presentation()


func _start_round() -> void:
	_reset_trick_presentation()
	pending_joker_card = null
	pending_joker_suit = -1
	last_trick_text = tr("TRICK_NOT_STARTED")
	recent_actions.clear()
	test_checkpoints.clear()
	pending_test_checkpoint.clear()
	undo_requests_for_current_decision = 0
	is_undo_vote_in_progress = false
	_reset_undo_vote_states()

	var cards_per_player := _get_cards_per_player_for_current_round()
	var trump := _get_trump_for_current_round()
	var round_type := _get_current_round_type()

	if not game.start_round(cards_per_player, round_type, trump, not _is_dark_round()):
		action_text = tr("ROUND_START_FAILED")
		_refresh_ui()
		return

	_play_sound(SoundEffect.DEAL)
	_show_stage_announcement_if_needed(round_type, game.current_round.number)

	if _is_misere_round():
		action_text = tr("ROUND_START_NO_BIDS") % [
			tr("ROUND_MISERE"),
			misere_round_index + 1,
			MISERE_ROUND_COUNT,
			game.players[game.dealer_index].display_name
		]
	elif _is_golden_round():
		action_text = tr("ROUND_START_NO_BIDS") % [
			tr("ROUND_GOLDEN"),
			golden_round_index + 1,
			GOLDEN_ROUND_COUNT,
			game.players[game.dealer_index].display_name
		]
	elif _is_no_trump_round():
		action_text = tr("ROUND_START_WITH_DEALER") % [
			tr("ROUND_NO_TRUMP"),
			no_trump_round_index + 1,
			NO_TRUMP_ROUND_COUNT,
			game.players[game.dealer_index].display_name
		]
	elif _is_dark_round():
		action_text = tr("ROUND_START_DARK") % [
			tr("ROUND_DARK"),
			dark_round_index + 1,
			DARK_ROUND_COUNT,
			game.players[game.dealer_index].display_name
		]
	else:
		action_text = tr("ROUND_START_WITH_DEALER") % [
			tr("ROUND_NORMAL"),
			normal_round_index + 1,
			NORMAL_ROUND_COUNT,
			game.players[game.dealer_index].display_name
		]
	if game.current_round.number == 1 and local_first_turn_roll_winner_index >= 0:
		action_text += tr("ROUND_FIRST_PLAYER") % game.players[local_first_turn_roll_winner_index].display_name
	_add_history_round_start(
		"ROUND_START_NO_BIDS" if _is_misere_round() or _is_golden_round() else "ROUND_START_DARK" if _is_dark_round() else "ROUND_START_WITH_DEALER",
		"ROUND_MISERE" if _is_misere_round() else "ROUND_GOLDEN" if _is_golden_round() else "ROUND_NO_TRUMP" if _is_no_trump_round() else "ROUND_DARK" if _is_dark_round() else "ROUND_NORMAL",
		misere_round_index + 1 if _is_misere_round() else golden_round_index + 1 if _is_golden_round() else no_trump_round_index + 1 if _is_no_trump_round() else dark_round_index + 1 if _is_dark_round() else normal_round_index + 1,
		MISERE_ROUND_COUNT if _is_misere_round() else GOLDEN_ROUND_COUNT if _is_golden_round() else NO_TRUMP_ROUND_COUNT if _is_no_trump_round() else DARK_ROUND_COUNT if _is_dark_round() else NORMAL_ROUND_COUNT,
		game.players[game.dealer_index].display_name,
		game.players[local_first_turn_roll_winner_index].display_name if game.current_round.number == 1 and local_first_turn_roll_winner_index >= 0 else ""
	)
	next_round_button.visible = false
	next_round_button.disabled = false
	_refresh_ui()
	_save_current_session()
	_advance_automatic_actions()


func _is_local_menu_blocking_play() -> bool:
	return is_instance_valid(menu_overlay) and menu_overlay.visible and not _is_steam_p2p_main_table_active()


func _advance_automatic_actions() -> void:
	if is_bug_report_review_mode or is_processing_automatic_actions or _is_local_menu_blocking_play():
		return

	is_processing_automatic_actions = true

	while true:
		if _is_local_menu_blocking_play():
			is_processing_automatic_actions = false
			return
		if pending_play_presentation:
			is_trick_presentation_active = true
			_refresh_ui()
			await _present_pending_play()
			is_trick_presentation_active = false
			continue

		if game.current_round.state == Round.State.BIDDING:
			if game.current_round.current_player_index == HUMAN_PLAYER_INDEX:
				_prepare_test_checkpoint()
				if _is_dark_round():
					action_text = tr("ACTION_DARK_BID")
				elif _is_no_trump_round():
					action_text = tr("ACTION_NO_TRUMP_BID")
				else:
					action_text = tr("ACTION_YOUR_BID")
				is_processing_automatic_actions = false
				_start_human_turn_timer()
				_refresh_ui()
				return

			if not _play_automatic_bid():
				is_processing_automatic_actions = false
				_refresh_ui()
				return

			_refresh_ui()
			await get_tree().create_timer(_get_bot_action_delay()).timeout
			continue

		if game.current_round.state == Round.State.PLAYING:
			if game.is_round_complete():
				is_processing_automatic_actions = false
				_finish_round()
				return

			if _get_current_player_index() == HUMAN_PLAYER_INDEX:
				if _try_apply_local_premove():
					if pending_joker_card != null:
						is_processing_automatic_actions = false
						_start_human_turn_timer()
						_refresh_ui()
						return
					continue
				_prepare_test_checkpoint()
				action_text = tr("ACTION_YOUR_TURN")
				is_processing_automatic_actions = false
				_start_human_turn_timer()
				_refresh_ui()
				return

			await get_tree().create_timer(_get_bot_action_delay()).timeout
			if _is_local_menu_blocking_play():
				is_processing_automatic_actions = false
				return

			if not _play_automatic_card():
				is_processing_automatic_actions = false
				_refresh_ui()
				return

			continue

		_refresh_ui()
		is_processing_automatic_actions = false
		return


func _play_automatic_bid() -> bool:
	var player_index := game.current_round.current_player_index
	var bid := _choose_automatic_bid(player_index)
	var cards_were_hidden := _is_dark_round() and not game.cards_are_dealt

	_capture_bug_report_timeline("Перед заказом %s" % game.players[player_index].display_name)
	if not game.place_bid(player_index, bid):
		action_text = tr("ACTION_AUTOMATIC_BID_FAILED")
		return false

	action_text = tr("ACTION_PLAYER_BID") % [game.players[player_index].display_name, bid]
	_add_history_event("ACTION_PLAYER_BID", [game.players[player_index].display_name, bid])
	_announce_dark_cards_dealt(cards_were_hidden)
	_save_current_session()
	return true


func _play_automatic_card() -> bool:
	var player_index := _get_current_player_index()
	var player := game.players[player_index]
	var card := _choose_automatic_card(player)

	if card == null:
		action_text = tr("ACTION_AUTO_CARD_MISSING")
		return false

	var played_successfully := false
	var is_leading_joker := card.is_joker and game.active_trick == null
	var joker_mode: Trick.JokerMode = Trick.JokerMode.NONE
	var declared_suit := -1
	_capture_bug_report_timeline("Перед ходом %s: %s" % [player.display_name, card.get_card_name()])

	if card.is_joker:
		joker_mode = _choose_automatic_joker_mode(player)
		declared_suit = _choose_automatic_joker_suit(player, joker_mode == Trick.JokerMode.NORMAL_CARD_WINS)
		played_successfully = game.play_card(
			player_index,
			card,
			joker_mode,
			declared_suit
		)
	else:
		played_successfully = game.play_card(player_index, card)

	if not played_successfully:
		action_text = tr("ACTION_AUTO_CARD_INVALID")
		return false

	_record_play(player.display_name, card, player_index)
	if card.is_joker:
		_add_history_joker_rule(joker_mode, declared_suit, Trick.ForcedCardRank.NONE, is_leading_joker)
	_save_current_session()
	return true


func _on_bid_pressed(bid: int) -> void:
	mobile_bid_selection_open = false
	if is_instance_valid(mobile_bid_popup):
		mobile_bid_popup.visible = false
	if is_bug_report_review_mode:
		return

	var cards_were_hidden := _is_dark_round() and not game.cards_are_dealt

	if not game.current_round.can_place_bid(HUMAN_PLAYER_INDEX, bid):
		action_text = tr("ACTION_BID_UNAVAILABLE")
		_refresh_ui()
		return

	_capture_bug_report_timeline("Перед твоим заказом")
	_commit_test_checkpoint()
	if not game.place_bid(HUMAN_PLAYER_INDEX, bid):
		action_text = tr("ACTION_BID_UNAVAILABLE")
		_refresh_ui()
		return

	_stop_human_turn_timer()
	action_text = tr("ACTION_YOU_BID") % bid
	_add_history_event("ACTION_PLAYER_BID", [game.players[HUMAN_PLAYER_INDEX].display_name, bid])
	_announce_dark_cards_dealt(cards_were_hidden)
	_save_current_session()
	_refresh_ui()
	_advance_automatic_actions()


func _on_card_pressed(card: Card) -> void:
	if is_bug_report_review_mode or card == null or not _is_card_available_to_human(card):
		return
	if not _is_human_turn():
		_handle_local_premove_card_pressed(card)
		return

	_clear_local_premove()
	if card.is_joker:
		_capture_bug_report_timeline("Перед выбором условия Джокера")
		pending_joker_card = card
		pending_joker_suit = -1
		action_text = tr("ACTION_CHOOSE_JOKER")
		_refresh_ui()
		return

	_capture_bug_report_timeline("Перед твоим ходом: %s" % card.get_card_name())
	_commit_test_checkpoint()
	if not game.play_card(HUMAN_PLAYER_INDEX, card):
		action_text = tr("ACTION_CARD_UNAVAILABLE")
		_refresh_ui()
		return

	_stop_human_turn_timer()
	_record_play(game.players[HUMAN_PLAYER_INDEX].display_name, card, HUMAN_PLAYER_INDEX)
	_save_current_session()
	_advance_automatic_actions()


func _on_joker_suit_pressed(suit: int) -> void:
	if is_bug_report_review_mode or pending_joker_card == null or game.active_trick != null:
		return

	_capture_bug_report_timeline("Перед объявлением масти Джокера")
	pending_joker_suit = suit
	action_text = tr("ACTION_CHOOSE_JOKER_SUIT") % _get_suit_symbol(suit)
	_refresh_ui()


func _on_joker_choice(
	mode: Trick.JokerMode,
	declared_suit: int = -1,
	forced_card_rank: Trick.ForcedCardRank = Trick.ForcedCardRank.NONE
) -> void:
	if is_bug_report_review_mode or pending_joker_card == null:
		return

	var is_leading_joker := game.active_trick == null

	_capture_bug_report_timeline("Перед ходом Джокером")
	_commit_test_checkpoint()
	if not game.play_card(HUMAN_PLAYER_INDEX, pending_joker_card, mode, declared_suit, forced_card_rank):
		action_text = tr("ACTION_JOKER_FAILED")
		pending_joker_card = null
		pending_joker_suit = -1
		_refresh_ui()
		return

	_stop_human_turn_timer()
	_record_play(game.players[HUMAN_PLAYER_INDEX].display_name, pending_joker_card, HUMAN_PLAYER_INDEX)
	_add_history_joker_rule(mode, declared_suit, forced_card_rank, is_leading_joker)
	pending_joker_card = null
	pending_joker_suit = -1
	_save_current_session()
	_advance_automatic_actions()


func _on_undo_pressed() -> void:
	if _is_steam_p2p_main_table_active():
		var network_match = _get_active_network_match()
		if network_match != null and network_match.has_method(&"request_undo"):
			network_match.call(&"request_undo")
		_refresh_network_main_table()
		return

	if not _can_request_undo():
		return

	undo_requests_for_current_decision += 1
	is_undo_vote_in_progress = true
	is_processing_automatic_actions = true
	_reset_undo_vote_states()
	action_text = tr("ACTION_UNDO_VOTING")
	_refresh_ui()
	_process_local_undo_vote()


func _on_submit_network_undo_vote_pressed(approved: bool) -> void:
	var network_match = _get_active_network_match()
	if network_match == null or not network_match.has_method(&"submit_undo_vote"):
		return
	network_match.call(&"submit_undo_vote", approved)
	_refresh_network_main_table()


func _reset_network_table_after_undo_restore() -> void:
	network_round_result_key = ""
	network_round_finish_presentation_key = ""
	network_round_finish_presentation_active = false
	network_collected_trick_key = ""
	network_public_event_stream_key = ""
	network_last_public_event_id = -1
	network_card_event_queue.clear()
	network_card_play_presentation_active = false
	_reset_trick_presentation()


func _process_local_undo_vote() -> void:
	# В одиночной партии все три соперника — локальные боты. Они всегда
	# подтверждают возврат, но делают это по очереди, чтобы галочки у
	# аватаров успели появиться и игрок видел результат голосования.
	for player_index in range(1, game.players.size()):
		await get_tree().create_timer(LOCAL_UNDO_VOTE_INTERVAL_SECONDS).timeout
		undo_vote_states[player_index] = UndoVoteState.APPROVED
		action_text = tr("ACTION_UNDO_APPROVED") % game.players[player_index].display_name
		_refresh_ui()

	await get_tree().create_timer(LOCAL_UNDO_VOTE_RESULT_HOLD_SECONDS).timeout
	var checkpoint: Dictionary = test_checkpoints.pop_back()
	_stop_human_turn_timer()
	game.restore_snapshot(checkpoint["game"])
	_reset_trick_presentation()
	pending_joker_card = null
	pending_joker_suit = -1
	last_trick_text = checkpoint["last_trick_text"]
	action_text = tr("ACTION_UNDO_DONE")
	recent_actions = checkpoint["recent_actions"].duplicate()
	bug_report_timeline.clear()
	pending_test_checkpoint = _create_test_checkpoint()
	is_processing_automatic_actions = false
	is_undo_vote_in_progress = false
	_save_current_session()
	_refresh_ui()


func _on_score_sheet_toggle_pressed() -> void:
	is_score_sheet_visible = not is_score_sheet_visible
	_save_current_session()
	_refresh_ui()


func _on_score_sheet_backdrop_gui_input(event: InputEvent) -> void:
	if not is_score_sheet_visible:
		return

	var mouse_button_event: InputEventMouseButton = event as InputEventMouseButton
	if mouse_button_event == null:
		return

	if mouse_button_event.button_index == MOUSE_BUTTON_LEFT and mouse_button_event.pressed:
		_on_score_sheet_toggle_pressed()


func _on_music_player_visibility_toggle_pressed() -> void:
	music_player_hidden = not music_player_hidden
	if music_player_hidden and is_instance_valid(music_controls_popup):
		music_controls_popup.hide()

	_save_persistent_settings()
	_refresh_ui()
	_build_pause_menu_content()


func _on_music_player_display_toggled(should_show: bool) -> void:
	music_player_hidden = not should_show
	if music_player_hidden and is_instance_valid(music_controls_popup):
		music_controls_popup.hide()
	_save_persistent_settings()
	_refresh_ui()


func _on_round_history_toggle_pressed() -> void:
	is_round_history_visible = not is_round_history_visible
	_save_current_session()
	_refresh_ui()


func _on_hand_sort_by_suit_pressed() -> void:
	if is_bug_report_review_mode or is_processing_automatic_actions:
		return

	hand_sort_mode = HandSortMode.BY_SUIT
	_save_current_session()
	_refresh_ui()


func _on_hand_sort_trumps_left_pressed() -> void:
	if is_bug_report_review_mode or is_processing_automatic_actions:
		return

	hand_sort_mode = HandSortMode.TRUMPS_LEFT
	_save_current_session()
	_refresh_ui()


func _on_next_round_pressed() -> void:
	if _is_steam_p2p_main_table_active():
		_on_start_next_network_round_from_table_pressed()
		return

	if is_bug_report_review_mode or _is_local_menu_blocking_play() or not _can_start_next_round():
		return

	_reset_network_round_countdown()
	_capture_bug_report_timeline("Перед началом следующей раздачи")
	game.advance_dealer()

	if normal_round_index < NORMAL_ROUND_COUNT - 1:
		normal_round_index += 1
	elif dark_round_index < 0:
		dark_round_index = 0
	elif dark_round_index < DARK_ROUND_COUNT - 1:
		dark_round_index += 1
	elif no_trump_round_index < 0:
		no_trump_round_index = 0
	elif no_trump_round_index < NO_TRUMP_ROUND_COUNT - 1:
		no_trump_round_index += 1
	elif golden_round_index < 0:
		golden_round_index = 0
	elif golden_round_index < GOLDEN_ROUND_COUNT - 1:
		golden_round_index += 1
	elif misere_round_index < 0:
		misere_round_index = 0
	elif misere_round_index < MISERE_ROUND_COUNT - 1:
		misere_round_index += 1
	else:
		return

	# Возврат относится только к решениям текущей раздачи.
	test_checkpoints.clear()
	pending_test_checkpoint.clear()
	undo_requests_for_current_decision = 0
	_reset_undo_vote_states()
	_start_round()


func _on_start_next_network_round_from_table_pressed() -> void:
	var network_match = _get_active_network_match()
	if network_match == null or not network_match.is_host() or not network_match.has_method(&"start_next_scheduled_round"):
		return
	if not bool(network_match.call(&"start_next_scheduled_round")):
		return

	_reset_loopback_network_joker_selection()
	network_round_result_key = ""
	network_round_finish_presentation_key = ""
	network_round_finish_presentation_active = false
	_refresh_network_main_table()


func _finish_round() -> void:
	var round_scores := game.finish_round()

	if round_scores.is_empty():
		action_text = "Не удалось завершить раздачу."
		_refresh_ui()
		return

	_record_completed_round(round_scores)

	var result_lines := PackedStringArray()

	for player_index in game.players.size():
		var player := game.players[player_index]
		var round_score: int = round_scores[player_index]
		result_lines.append(_format_round_result_plain_text(
			player.display_name,
			player.bid,
			player.tricks_taken,
			round_score,
			player.total_score,
			_round_uses_bids()
		))

	action_text = "%s\n%s" % [tr("RESULT_ROUND_COMPLETE"), "\n".join(result_lines)]
	next_round_button.visible = true

	if _is_normal_round() and normal_round_index >= NORMAL_ROUND_COUNT - 1:
		next_round_button.text = "Начать тёмную серию"
		next_round_button.disabled = false
		_add_history_event("HISTORY_NORMAL_SERIES_DONE")
	elif _is_dark_round() and dark_round_index >= DARK_ROUND_COUNT - 1:
		next_round_button.text = "Начать бескозырную серию"
		next_round_button.disabled = false
		_add_history_event("HISTORY_DARK_SERIES_DONE")
	elif _is_no_trump_round() and no_trump_round_index >= NO_TRUMP_ROUND_COUNT - 1:
		next_round_button.text = "Начать золотую серию"
		next_round_button.disabled = false
		_add_history_event("HISTORY_NO_TRUMP_SERIES_DONE")
	elif _is_golden_round() and golden_round_index >= GOLDEN_ROUND_COUNT - 1:
		next_round_button.text = "Начать мизерную серию"
		next_round_button.disabled = false
		_add_history_event("HISTORY_GOLDEN_SERIES_DONE")
	elif _is_misere_round() and misere_round_index >= MISERE_ROUND_COUNT - 1:
		next_round_button.text = "Партия завершена"
		next_round_button.disabled = true
		_add_history_event("HISTORY_MISERE_SERIES_DONE")
		is_score_sheet_visible = true
		action_text += "\nИтоговые места открыты в расписке."
	else:
		next_round_button.text = "Следующая раздача"
		_add_history_event("HISTORY_NEXT_DEALER", [game.players[(game.dealer_index + 1) % game.players.size()].display_name])

	_refresh_ui()

	if _is_full_game_complete():
		_record_completed_game_statistics()
		_delete_saved_session()
		_show_final_session_menu()
	else:
		_save_current_session()


func _record_play(player_name: String, card: Card, player_index: int) -> void:
	_add_history_card_play(player_name, card)
	_play_sound(SoundEffect.CARD)
	pending_play_presentation = true
	pending_card_animation_player_index = player_index
	pending_trick_winner_player_index = -1

	if game.active_trick == null:
		show_last_completed_trick = true
		pending_trick_winner_player_index = game.last_trick_winner_index
		last_trick_text = "%s %s" % [
			tr("ACTION_PLAYER_PLAYED") % [player_name, _get_localized_card_name(card)],
			tr("ACTION_TRICK_WINNER") % game.players[game.last_trick_winner_index].display_name,
		]
		_add_history_event("ACTION_TRICK_WINNER", [game.players[game.last_trick_winner_index].display_name])
	else:
		last_trick_text = _get_active_trick_text()


func _present_pending_play() -> void:
	var card_player_index: int = pending_card_animation_player_index
	var winner_player_index: int = pending_trick_winner_player_index
	pending_play_presentation = false
	pending_card_animation_player_index = -1
	pending_trick_winner_player_index = -1

	await _animate_played_card(card_player_index)

	if winner_player_index < 0:
		return

	_set_trick_winner_highlight(winner_player_index, true)
	action_text = tr("ACTION_TRICK_WINNER") % game.players[winner_player_index].display_name
	action_label.text = action_text
	if _did_local_joker_win_last_trick(winner_player_index):
		_show_joker_celebration(winner_player_index)
	await get_tree().create_timer(TRICK_WINNER_HOLD_DURATION).timeout
	_set_trick_winner_highlight(winner_player_index, false)
	_play_sound(SoundEffect.TRICK)
	await _animate_trick_collection(winner_player_index)
	show_last_completed_trick = false
	_refresh_table()


func _animate_played_card(player_index: int) -> void:
	if player_index < 0 or player_index >= trick_card_views.size():
		return

	var card_view: CardView = trick_card_views[player_index]
	if not card_view.visible:
		return

	await get_tree().process_frame
	var target_position: Vector2 = card_view.global_position
	var target_rotation := card_view.rotation
	var source_position: Vector2 = _get_played_card_source_global_position(player_index, card_view.size)
	card_view.pivot_offset = card_view.size * 0.5
	card_view.global_position = source_position
	card_view.rotation = target_rotation + deg_to_rad(_get_card_flight_start_angle(player_index))
	card_view.scale = Vector2(0.78, 0.78)
	card_view.modulate = Color(1.0, 1.0, 1.0, 0.86)
	var tween: Tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(card_view, "global_position", target_position, CARD_FLY_DURATION).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(card_view, "rotation", target_rotation, CARD_FLY_DURATION).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(card_view, "scale", Vector2.ONE, CARD_FLY_DURATION).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(card_view, "modulate", Color.WHITE, CARD_FLY_DURATION)
	await tween.finished


func _get_played_card_source_global_position(player_index: int, card_size: Vector2) -> Vector2:
	var source_control: Control = hand_container

	if player_index != HUMAN_PLAYER_INDEX:
		var bot_holder_index: int = player_index - 1
		if bot_holder_index >= 0 and bot_holder_index < bot_card_back_holders.size():
			source_control = bot_card_back_holders[bot_holder_index]
		elif player_index >= 0 and player_index < avatar_badges.size():
			source_control = avatar_badges[player_index]

	var source_rect: Rect2 = source_control.get_global_rect()
	return source_rect.get_center() - card_size * 0.5


func _get_card_flight_start_angle(relative_slot: int) -> float:
	var start_angles := [-5.0, 7.0, -4.0, -7.0]
	return float(start_angles[clampi(relative_slot, 0, start_angles.size() - 1)])


func _animate_trick_collection(winner_player_index: int) -> void:
	if winner_player_index < 0 or winner_player_index >= avatar_badges.size():
		return

	var card_size := Vector2(108.0, 132.0)
	var destination_position: Vector2 = _get_trick_collection_target_global_position(winner_player_index, card_size)
	var tween: Tween = create_tween()
	var has_visible_cards := false
	tween.set_parallel(true)

	for player_index in trick_card_views.size():
		var card_view: CardView = trick_card_views[player_index]
		if not card_view.visible:
			continue

		has_visible_cards = true
		card_view.pivot_offset = card_view.size * 0.5
		var stack_offset := Vector2(float(player_index * 3), float(player_index * 2))
		tween.tween_property(card_view, "global_position", destination_position + stack_offset, TRICK_COLLECTION_DURATION).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tween.tween_property(card_view, "rotation", deg_to_rad(float(player_index - winner_player_index) * 4.0), TRICK_COLLECTION_DURATION)
		tween.tween_property(card_view, "scale", Vector2(0.36, 0.36), TRICK_COLLECTION_DURATION)
		tween.tween_property(card_view, "modulate", Color(1.0, 1.0, 1.0, 0.0), TRICK_COLLECTION_DURATION)

	if has_visible_cards:
		await tween.finished

	for card_view in trick_card_views:
		card_view.visible = false
		card_view.rotation = 0.0
		card_view.scale = Vector2.ONE
		card_view.modulate = Color.WHITE


func _get_trick_collection_target_global_position(player_index: int, card_size: Vector2) -> Vector2:
	var target_rect: Rect2 = avatar_badges[player_index].get_global_rect()
	return target_rect.get_center() - card_size * 0.5


func _set_trick_winner_highlight(player_index: int, highlighted: bool) -> void:
	if player_index < 0 or player_index >= trick_card_views.size():
		return

	trick_card_views[player_index].set_winner_highlight(highlighted)


func _reset_trick_presentation() -> void:
	is_trick_presentation_active = false
	pending_play_presentation = false
	pending_card_animation_player_index = -1
	pending_trick_winner_player_index = -1
	show_last_completed_trick = false
	_reset_joker_celebration()

	for card_view in trick_card_views:
		card_view.set_winner_highlight(false)
		card_view.visible = false
		card_view.rotation = 0.0
		card_view.scale = Vector2.ONE
		card_view.modulate = Color.WHITE


func _refresh_ui() -> void:
	if _is_steam_p2p_main_table_active():
		_refresh_network_main_table()
		return

	_position_action_label_for_table_mode(false)
	_refresh_header()
	_refresh_deck_visual()
	_refresh_player_panels()
	_refresh_table()
	_refresh_history()
	_refresh_round_history_panel()
	_refresh_round_results()
	_refresh_bid_controls()
	_refresh_mobile_action_dock()
	_refresh_joker_controls()
	_refresh_hand_sort_controls()
	_refresh_hand()
	_refresh_undo_button()
	_refresh_score_sheet()
	_refresh_music_player()
	_refresh_tutorial_panel()
	_refresh_turn_timer_indicator()
	_refresh_reaction_controls()
	_refresh_sticker_controls()
	_refresh_soundpad_controls()
	_refresh_chat_controls()
	_refresh_social_action_buttons()
	_refresh_first_turn_roll_panel()
	call_deferred("_align_social_controls_to_local_player_panel")


func _position_action_label_for_table_mode(is_network_table: bool) -> void:
	if mobile_table_layout:
		var viewport_size := get_viewport_rect().size
		PhoneTable.rect(action_label, Rect2(viewport_size.x * 0.5 - 440, viewport_size.y - 444, 880, 34))
		return
	var top_offset := -326.0 if mobile_table_layout else (-262.0 if is_network_table else -274.0)
	var bottom_offset := -294.0 if mobile_table_layout else (-220.0 if is_network_table else -232.0)
	_set_control_layout(
		action_label,
		0.5,
		1.0,
		0.5,
		1.0,
		-490.0,
		top_offset,
		490.0,
		bottom_offset
	)


func _align_social_controls_to_local_player_panel() -> void:
	if mobile_table_layout:
		PhoneTable.social(self)
		return
	if (
		not is_instance_valid(social_controls_container)
		or player_panels.is_empty()
		or not is_instance_valid(player_panels[HUMAN_PLAYER_INDEX])
	):
		return
	var local_panel: Control = player_panels[HUMAN_PLAYER_INDEX]
	var desired_center_y := local_panel.position.y + local_panel.size.y * 0.5
	social_controls_container.position.y = desired_center_y - social_controls_container.size.y * 0.5


func _refresh_header() -> void:
	match game.current_round.state:
		Round.State.BIDDING:
			phase_label.text = _get_phase_text(
				tr("TABLE_PHASE_BLIND_BIDDING") if _is_dark_round() else tr("TABLE_PHASE_BIDDING")
			)
		Round.State.PLAYING:
			phase_label.text = _get_phase_text(tr("TABLE_PHASE_PLAYING"))
		Round.State.FINISHED:
			phase_label.text = _get_phase_text(tr("TABLE_PHASE_FINISHED"))
		_:
			phase_label.text = tr("TABLE_PHASE_SETUP")

	if _is_misere_round():
		trump_label.text = _get_special_trump_text(tr("ROUND_MISERE"))
	elif _is_golden_round():
		trump_label.text = _get_special_trump_text(tr("ROUND_GOLDEN"))
	elif _is_no_trump_round():
		trump_label.text = tr("TRUMP_NO_TRUMP")
	elif _is_dark_round() and not game.cards_are_dealt:
		trump_label.text = tr("TRUMP_DARK") % [
			tr("ROUND_DARK"),
			_get_localized_trump_name(game.current_round.trump),
		]
	elif game.trump_card == null:
		trump_label.text = tr("TRUMP_FIXED") % _get_localized_trump_name(game.current_round.trump)
	elif game.trump_card.is_joker:
		trump_label.text = tr("TRUMP_OPEN_JOKER") % _get_localized_card_name(game.trump_card)
	else:
		trump_label.text = tr("TRUMP_OPEN_CARD") % [
			_get_localized_card_name(game.trump_card),
			_get_localized_trump_name(game.current_round.trump),
		]
	trump_label.text = _format_suit_symbols_for_dark_ui(trump_label.text)
	var should_show_action_label := is_bug_report_review_mode or (
		game.current_round.state == Round.State.PLAYING
		and pending_joker_card == null
		and (
			_get_current_player_index() == HUMAN_PLAYER_INDEX
			or is_trick_presentation_active
			or local_premove_candidate != null
			or local_premove_card != null
		)
	)
	action_label.visible = should_show_action_label
	action_label.text = action_text
	pause_menu_button.disabled = false


func _refresh_player_panels() -> void:
	for extra in range(game.players.size(), player_panels.size()):
		player_panels[extra].visible = false
	for player_index in game.players.size():
		player_panels[player_index].visible = true
		_place_player_panel(player_panels[player_index], player_index)
		var player := game.players[player_index]
		var is_current := (
			not is_trick_presentation_active
			and _get_current_player_index() == player_index
			and game.current_round.state != Round.State.FINISHED
		)
		var marker := tr("PLAYER_TURN_PREFIX") if is_current else ""
		player_panels[player_index].add_theme_stylebox_override("panel", _get_player_panel_style(player_index, is_current))
		player_labels[player_index].text = "%s%s" % [marker, player.display_name]

		if _round_uses_bids():
			var bid_text := "—" if player.bid < 0 else str(player.bid)
			_set_player_stats_label(player_stats_labels[player_index], bid_text, player.tricks_taken, true)
		else:
			_set_player_stats_label(player_stats_labels[player_index], "—", player.tricks_taken, false)
		var displayed_score := player.total_score
		var score_prefix := ""
		if _is_local_team_match():
			var team_id := _get_local_player_team_id(player_index)
			displayed_score = _get_local_team_score(team_id)
			score_prefix = _get_local_team_name(team_id)
		player_score_labels[player_index].tooltip_text = "%s: %d" % [tr("TEAM_TOTAL_SCORE"), displayed_score] if not score_prefix.is_empty() else ""
		_set_player_score_display(
			player_index,
			displayed_score,
			game.current_round.state == Round.State.FINISHED,
			score_prefix
		)

	_refresh_bot_card_backs()
	_refresh_player_avatar_badges()
	_refresh_undo_vote_badges()
	_refresh_table_markers()


func _is_local_team_match() -> bool:
	return local_match_mode == SteamBridge.MATCH_MODE_TEAMS_2V2


func _get_local_player_team_id(player_index: int) -> int:
	return posmod(player_index, 2)


func _get_local_team_name(team_id: int) -> String:
	return tr("Команда Золото") if team_id == 0 else tr("Команда Изумруд")


func _get_local_team_score(team_id: int) -> int:
	var total_score := 0
	for player_index in game.players.size():
		if _get_local_player_team_id(player_index) == team_id:
			total_score += game.players[player_index].total_score
	return total_score


func _set_player_stats_label(
	stats_label: RichTextLabel,
	bid_text: String,
	tricks_taken: int,
	uses_bids: bool
) -> void:
	if not is_instance_valid(stats_label):
		return
	if mobile_table_layout and stats_label.get_meta("phone_side_panel", false):
		stats_label.add_theme_font_size_override("normal_font_size", 22)
		var bid_line := "%s [b][color=#ffd65a]%s[/color][/b]\n" % [tr("PLAYER_ORDER"), bid_text] if uses_bids else ""
		stats_label.text = "[center]%s%s [b]%d[/b][/center]" % [bid_line, tr("PLAYER_TAKEN"), tricks_taken]
		return
	if mobile_table_layout:
		stats_label.add_theme_font_size_override("normal_font_size", 18)
		stats_label.text = _get_player_stats_bbcode(bid_text, tricks_taken, uses_bids, 18, 23)
		return
	var available_width := stats_label.size.x - 10.0
	if available_width <= 80.0:
		available_width = 184.0
	var size_candidates := (
		[
			Vector2i(20, 27),
			Vector2i(19, 26),
			Vector2i(18, 25),
			Vector2i(17, 24),
			Vector2i(16, 23),
			Vector2i(15, 22),
			Vector2i(14, 21)
		]
		if mobile_table_layout
		else [
			Vector2i(17, 23),
			Vector2i(16, 22),
			Vector2i(15, 21),
			Vector2i(14, 20),
			Vector2i(13, 19),
			Vector2i(12, 18),
			Vector2i(11, 17)
		]
	)
	# Казахские подписи заметно длиннее остальных; сразу начинаем с компактной
	# пары, а затем всё равно проверяем фактическую ширину RichTextLabel.
	var first_candidate := 3 if interface_locale == "kz" else 0
	for candidate_index in range(first_candidate, size_candidates.size()):
		var font_sizes: Vector2i = size_candidates[candidate_index]
		stats_label.add_theme_font_size_override("normal_font_size", font_sizes.x)
		stats_label.text = _get_player_stats_bbcode(
			bid_text,
			tricks_taken,
			uses_bids,
			font_sizes.x,
			font_sizes.y
		)
		if stats_label.get_content_width() <= available_width:
			return


func _get_player_stats_bbcode(
	bid_text: String,
	tricks_taken: int,
	uses_bids: bool,
	label_font_size := 17,
	value_font_size := 23
) -> String:
	if uses_bids:
		return (
			"[center][font_size=%d][color=#dce8dc]%s[/color][/font_size] "
			+ "[font_size=%d][b][color=#ffd65a]%s[/color][/b][/font_size]"
			+ "  [font_size=%d][color=#77927f]•[/color]  [color=#dce8dc]%s[/color][/font_size] "
			+ "[font_size=%d][b][color=#ffffff]%d[/color][/b][/font_size][/center]"
		) % [label_font_size, tr("PLAYER_ORDER"), value_font_size, bid_text, label_font_size, tr("PLAYER_TAKEN"), value_font_size, tricks_taken]
	return (
		"[center][font_size=%d][color=#dce8dc]%s[/color][/font_size] "
		+ "[font_size=%d][b][color=#ffffff]%d[/color][/b][/font_size][/center]"
	) % [label_font_size, tr("PLAYER_TAKEN"), value_font_size, tricks_taken]


func _fit_mobile_side_team_score(score_label: Label, preferred_size: int) -> void:
	if not mobile_table_layout or not score_label.get_meta("phone_side_panel", false):
		return
	var available_width := maxf(score_label.size.x, 282.0) - 8.0
	var font := score_label.get_theme_font("font")
	for candidate in [preferred_size, 18, 16, 14]:
		if font.get_string_size(score_label.text, HORIZONTAL_ALIGNMENT_LEFT, -1, candidate).x <= available_width:
			score_label.add_theme_font_size_override("font_size", candidate)
			return
	score_label.add_theme_font_size_override("font_size", 14)


func _set_player_score_display(player_slot: int, target_score: int, animate_change: bool, score_prefix: String = "") -> void:
	if player_slot < 0 or player_slot >= player_score_labels.size():
		return
	while displayed_player_scores.size() <= player_slot:
		displayed_player_scores.append(UNSET_SCORE_DISPLAY)

	var score_label: Label = player_score_labels[player_slot]
	var previous_score := displayed_player_scores[player_slot]
	var active_tween: Tween = player_score_tweens.get(player_slot) as Tween
	if previous_score == UNSET_SCORE_DISPLAY:
		displayed_player_scores[player_slot] = target_score
		_apply_static_player_score_style(score_label, target_score, score_prefix)
		return
	if previous_score == target_score:
		if is_instance_valid(active_tween) and active_tween.is_running():
			return
		_apply_static_player_score_style(score_label, target_score, score_prefix)
		return

	if is_instance_valid(active_tween):
		active_tween.kill()
	player_score_tweens.erase(player_slot)
	if not animate_change:
		displayed_player_scores[player_slot] = target_score
		_apply_static_player_score_style(score_label, target_score, score_prefix)
		return

	var score_delta := target_score - previous_score
	displayed_player_scores[player_slot] = target_score
	var duration := clampf(0.55 + absf(float(score_delta)) * 0.018, 0.65, 1.35)
	var tween := create_tween()
	player_score_tweens[player_slot] = tween
	tween.tween_method(
		_apply_player_score_tween_value.bind(player_slot, score_delta, score_prefix),
		float(previous_score),
		float(target_score),
		duration
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_callback(_finish_player_score_tween.bind(player_slot, target_score, score_prefix))


func _hold_player_score_until_round_result(player_slot: int, fallback_score: int, score_prefix: String = "") -> void:
	if player_slot < 0 or player_slot >= player_score_labels.size():
		return
	while displayed_player_scores.size() <= player_slot:
		displayed_player_scores.append(UNSET_SCORE_DISPLAY)
	if displayed_player_scores[player_slot] == UNSET_SCORE_DISPLAY:
		# При подключении уже после завершения раздачи старое значение неизвестно:
		# показываем актуальный счёт без искусственного отсчёта от нуля.
		displayed_player_scores[player_slot] = fallback_score
		_apply_static_player_score_style(player_score_labels[player_slot], fallback_score, score_prefix)


func _apply_player_score_tween_value(value: float, player_slot: int, score_delta: int, score_prefix: String = "") -> void:
	if player_slot < 0 or player_slot >= player_score_labels.size():
		return
	var score_label: Label = player_score_labels[player_slot]
	score_label.text = (
		"%s · %d (%s)" % [score_prefix, roundi(value), _format_score(score_delta)]
		if not score_prefix.is_empty()
		else tr("PLAYER_SCORE_CHANGE") % [roundi(value), _format_score(score_delta)]
	)
	score_label.add_theme_font_size_override("font_size", (18 if not score_prefix.is_empty() else 21) if mobile_table_layout else (16 if not score_prefix.is_empty() else 21))
	_fit_mobile_side_team_score(score_label, 20)
	score_label.add_theme_color_override(
		"font_color",
		Color(0.38, 0.94, 0.55, 1.0) if score_delta > 0 else Color(1.0, 0.36, 0.31, 1.0)
	)


func _finish_player_score_tween(player_slot: int, target_score: int, score_prefix: String = "") -> void:
	player_score_tweens.erase(player_slot)
	if player_slot < 0 or player_slot >= player_score_labels.size():
		return
	_apply_static_player_score_style(player_score_labels[player_slot], target_score, score_prefix)


func _apply_static_player_score_style(score_label: Label, score: int, score_prefix: String = "") -> void:
	score_label.text = "%s · %d" % [score_prefix, score] if not score_prefix.is_empty() else tr("PLAYER_SCORE") % score
	score_label.add_theme_font_size_override("font_size", (18 if not score_prefix.is_empty() else 21) if mobile_table_layout else (16 if not score_prefix.is_empty() else 19))
	_fit_mobile_side_team_score(score_label, 20)
	score_label.add_theme_color_override(
		"font_color",
		Color(0.97, 0.84, 0.38, 1.0) if score >= 0 else Color(0.96, 0.42, 0.34, 1.0)
	)


func _get_player_panel_style(player_index: int, is_current: bool) -> StyleBoxFlat:
	if mobile_table_layout:
		return PhoneTable.panel_style(player_index, is_current)
	if player_index == HUMAN_PLAYER_INDEX:
		return active_human_player_panel_style if is_current else human_player_panel_style

	return active_player_panel_style if is_current else player_panel_style


func _get_player_avatar_symbol(player_index: int) -> String:
	if player_index < 0 or player_index >= configured_avatar_indices.size():
		return "•"

	match configured_avatar_indices[player_index]:
		0:
			return "★"
		1:
			return "♣"
		2:
			return "♦"
		3:
			return "?"

	return "•"


func _get_avatar_symbol_for_index(avatar_index: int) -> String:
	match avatar_index:
		0:
			return "★"
		1:
			return "♣"
		2:
			return "♦"
		3:
			return "?"
	return "•"


func _get_network_avatar_profile(player_index: int) -> Dictionary:
	var network_match = _get_active_network_match()
	if network_match == null:
		return {}
	for seat_variant in network_match.lobby_seats:
		if seat_variant is Dictionary and int((seat_variant as Dictionary).get("player_index", -1)) == player_index:
			return (seat_variant as Dictionary).duplicate(true)
	return {}


func _get_network_player_avatar_symbol(player_index: int) -> String:
	var profile := _get_network_avatar_profile(player_index)
	return _get_avatar_symbol_for_index(int(profile.get("avatar_index", 0)))


func _get_network_player_avatar_texture(player_index: int) -> Texture2D:
	var profile := _get_network_avatar_profile(player_index)
	var avatar_index := clampi(int(profile.get("avatar_index", 0)), 0, CUSTOM_AVATAR_INDEX)
	var avatar_data := str(profile.get("avatar_data", ""))
	var signature := "%d:%d" % [avatar_index, avatar_data.hash()]
	var cached: Dictionary = network_avatar_texture_cache.get(player_index, {})
	if str(cached.get("signature", "")) == signature:
		return cached.get("texture", null) as Texture2D

	var texture: Texture2D
	if avatar_index == CUSTOM_AVATAR_INDEX and not avatar_data.is_empty():
		var image := Image.new()
		if image.load_png_from_buffer(Marshalls.base64_to_raw(avatar_data)) == OK:
			texture = ImageTexture.create_from_image(image)
	else:
		texture = _load_avatar_texture_from_path(_get_avatar_texture_path_for_index(avatar_index))
	network_avatar_texture_cache[player_index] = {"signature": signature, "texture": texture}
	return texture


func _get_local_network_avatar_data() -> String:
	if configured_avatar_indices[HUMAN_PLAYER_INDEX] != CUSTOM_AVATAR_INDEX or custom_profile_avatar_path.is_empty():
		return ""
	var image := Image.load_from_file(ProjectSettings.globalize_path(custom_profile_avatar_path))
	if image == null or image.is_empty():
		return ""
	var largest_side := maxi(image.get_width(), image.get_height())
	if largest_side > 128:
		var resize_scale := 128.0 / float(largest_side)
		image.resize(
			maxi(1, roundi(float(image.get_width()) * resize_scale)),
			maxi(1, roundi(float(image.get_height()) * resize_scale)),
			Image.INTERPOLATE_LANCZOS
		)
	return Marshalls.raw_to_base64(image.save_png_to_buffer())


func _get_player_avatar_texture_path(player_index: int) -> String:
	var avatar_index := configured_avatar_indices[player_index] if player_index >= 0 and player_index < configured_avatar_indices.size() else 0
	var custom_avatar_path := custom_profile_avatar_path if player_index == HUMAN_PLAYER_INDEX else ""
	return _get_avatar_texture_path_for_index(avatar_index, custom_avatar_path)


func _get_avatar_texture_path_for_index(avatar_index: int, custom_avatar_path: String = "") -> String:
	if avatar_index == CUSTOM_AVATAR_INDEX:
		return custom_avatar_path

	match avatar_index:
		0:
			return "res://Assets/Avatars/avatar_fox_v2.png"
		1:
			return "res://Assets/Avatars/avatar_clown.png"
		2:
			return "res://Assets/Avatars/avatar_ace.png"
		3:
			return "res://Assets/Avatars/avatar_mystery.png"

	return ""


func _get_player_avatar_texture(player_index: int) -> Texture2D:
	var texture_path := _get_player_avatar_texture_path(player_index)
	return _load_avatar_texture_from_path(texture_path)


func _load_avatar_texture_from_path(texture_path: String) -> Texture2D:
	if texture_path.is_empty():
		return null

	if texture_path.begins_with("user://"):
		var local_texture_path := ProjectSettings.globalize_path(texture_path)
		var image: Image = Image.load_from_file(local_texture_path)
		if image == null or image.is_empty():
			return null
		return ImageTexture.create_from_image(image)

	return ResourceLoader.load(texture_path, "Texture2D") as Texture2D


func _create_player_avatar_badges(total: int = 4) -> void:
	undo_vote_states.resize(PLAYER_NAMES.size())
	undo_vote_states.fill(UndoVoteState.NONE)
	var turn_glow_material := _create_avatar_turn_glow_material()
	for player_index in range(avatar_badges.size(), total):
		var badge := PanelContainer.new()
		badge.tooltip_text = tr("PLAYER_AVATAR_TOOLTIP")
		badge.add_theme_stylebox_override("panel", avatar_badge_style)
		_place_player_avatar_badge(badge, player_index)

		var avatar_content := Control.new()
		avatar_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
		badge.add_child(avatar_content)

		var avatar_image := TextureRect.new()
		avatar_image.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		avatar_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		avatar_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		avatar_image.mouse_filter = Control.MOUSE_FILTER_IGNORE
		avatar_content.add_child(avatar_image)

		var avatar_label := Label.new()
		avatar_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		avatar_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		avatar_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		avatar_label.add_theme_font_size_override("font_size", 36 if mobile_table_layout else 30)
		avatar_label.add_theme_color_override("font_color", Color(0.98, 0.9, 0.6, 1.0))
		avatar_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		avatar_content.add_child(avatar_label)

		var turn_glow := ColorRect.new()
		turn_glow.visible = false
		turn_glow.z_index = 3
		turn_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		turn_glow.set_anchors_preset(Control.PRESET_FULL_RECT)
		turn_glow.offset_left = -10.0
		turn_glow.offset_top = -10.0
		turn_glow.offset_right = 10.0
		turn_glow.offset_bottom = 10.0
		turn_glow.color = Color.WHITE
		turn_glow.material = turn_glow_material
		avatar_content.add_child(turn_glow)

		var turn_label := Label.new()
		turn_label.visible = false
		turn_label.z_index = 4
		turn_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		turn_label.offset_top = -30.0
		turn_label.offset_bottom = -4.0
		turn_label.text = tr("TURN_BADGE")
		turn_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		turn_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		turn_label.add_theme_font_size_override("font_size", 19 if mobile_table_layout else 17)
		turn_label.add_theme_color_override("font_color", Color(1.0, 0.88, 0.34, 1.0))
		turn_label.add_theme_color_override("font_outline_color", Color(0.04, 0.03, 0.01, 1.0))
		turn_label.add_theme_constant_override("outline_size", 6)
		turn_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		avatar_content.add_child(turn_label)

		var soundpad_indicator := TextureRect.new()
		soundpad_indicator.name = "AvatarSoundpadIndicator"
		soundpad_indicator.visible = false
		soundpad_indicator.z_index = 7
		soundpad_indicator.texture = load("res://Assets/UI/soundbar_speaker.svg")
		soundpad_indicator.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		soundpad_indicator.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		soundpad_indicator.tooltip_text = tr("PLAYER_IS_PLAYING_SOUND")
		soundpad_indicator.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_set_control_layout(soundpad_indicator, 0.5, 0.5, 0.5, 0.5, -18.0, -18.0, 18.0, 18.0)
		avatar_content.add_child(soundpad_indicator)

		var undo_vote_badge := PanelContainer.new()
		undo_vote_badge.name = "UndoVoteBadge"
		undo_vote_badge.visible = false
		undo_vote_badge.z_index = 5
		undo_vote_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
		undo_vote_badge.anchor_left = 1.0
		undo_vote_badge.anchor_top = 1.0
		undo_vote_badge.anchor_right = 1.0
		undo_vote_badge.anchor_bottom = 1.0
		undo_vote_badge.offset_left = -30.0
		undo_vote_badge.offset_top = -30.0
		undo_vote_badge.offset_right = -2.0
		undo_vote_badge.offset_bottom = -2.0
		undo_vote_badge.add_theme_stylebox_override("panel", undo_vote_approved_style)
		var undo_vote_label := Label.new()
		undo_vote_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		undo_vote_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		undo_vote_label.add_theme_font_size_override("font_size", 19)
		undo_vote_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		undo_vote_badge.add_child(undo_vote_label)
		avatar_content.add_child(undo_vote_badge)

		var action_tray := HBoxContainer.new()
		action_tray.name = "PlayerActionTray"
		action_tray.visible = false
		action_tray.modulate.a = 0.0
		action_tray.z_index = 8
		action_tray.mouse_filter = Control.MOUSE_FILTER_PASS
		action_tray.add_theme_constant_override("separation", 4)
		_set_control_layout(action_tray, 0.5, 0.0, 0.5, 0.0, -44.0, -8.0, 44.0, 34.0)
		action_tray.mouse_entered.connect(_on_avatar_mute_hover_entered.bind(player_index))
		action_tray.mouse_exited.connect(_on_avatar_mute_hover_exited.bind(player_index))
		avatar_content.add_child(action_tray)

		var gift_button := Button.new()
		gift_button.name = "PlayerGiftButton"
		gift_button.visible = false
		gift_button.text = "🎁"
		gift_button.tooltip_text = tr("PLAYER_SEND_GIFT")
		gift_button.custom_minimum_size = Vector2(40.0, 40.0)
		gift_button.add_theme_font_size_override("font_size", 18)
		_apply_bare_social_icon_button_style(gift_button)
		gift_button.pressed.connect(_on_avatar_gift_button_pressed.bind(player_index))
		gift_button.mouse_entered.connect(_on_avatar_mute_hover_entered.bind(player_index))
		gift_button.mouse_exited.connect(_on_avatar_mute_hover_exited.bind(player_index))
		action_tray.add_child(gift_button)

		var mute_button := Button.new()
		mute_button.name = "PlayerMuteButton"
		mute_button.visible = false
		mute_button.text = "🔊"
		mute_button.custom_minimum_size = Vector2(40.0, 40.0)
		mute_button.add_theme_font_size_override("font_size", 18)
		_apply_bare_social_icon_button_style(mute_button)
		mute_button.pressed.connect(_on_avatar_mute_button_pressed.bind(player_index))
		mute_button.mouse_entered.connect(_on_avatar_mute_hover_entered.bind(player_index))
		mute_button.mouse_exited.connect(_on_avatar_mute_hover_exited.bind(player_index))
		action_tray.add_child(mute_button)
		badge.mouse_entered.connect(_on_avatar_mute_hover_entered.bind(player_index))
		badge.mouse_exited.connect(_on_avatar_mute_hover_exited.bind(player_index))

		var player_turn_timer_indicator := TurnTimerIndicator.new()
		player_turn_timer_indicator.visible = false
		player_turn_timer_indicator.z_index = 2
		avatar_content.add_child(player_turn_timer_indicator)
		avatar_turn_timer_indicators.append(player_turn_timer_indicator)
		if player_index == HUMAN_PLAYER_INDEX:
			turn_timer_indicator = player_turn_timer_indicator
		players_container.add_child(badge)
		avatar_badges.append(badge)
		avatar_images.append(avatar_image)
		avatar_labels.append(avatar_label)
		avatar_turn_labels.append(turn_label)
		avatar_turn_glows.append(turn_glow)
		avatar_action_trays.append(action_tray)
		avatar_mute_buttons.append(mute_button)
		avatar_gift_buttons.append(gift_button)
		avatar_soundpad_indicators.append(soundpad_indicator)
		undo_vote_badges.append(undo_vote_badge)
		undo_vote_labels.append(undo_vote_label)


func _refresh_player_avatar_badges() -> void:
	for player_index in avatar_badges.size():
		if player_index >= game.players.size():
			avatar_badges[player_index].visible = false
			continue
		avatar_badges[player_index].visible = true
		_place_player_avatar_badge(avatar_badges[player_index], player_index)
		var is_current := (
			not is_trick_presentation_active
			and _get_current_player_index() == player_index
			and game.current_round.state != Round.State.FINISHED
		)
		_set_avatar_turn_active(player_index, is_current)
		avatar_badges[player_index].tooltip_text = tr("Аватар: %s") % game.players[player_index].display_name
		var avatar_texture: Texture2D = _get_player_avatar_texture(player_index)
		avatar_images[player_index].texture = avatar_texture
		avatar_labels[player_index].visible = avatar_texture == null
		avatar_labels[player_index].text = _get_player_avatar_symbol(player_index)
		if player_index < avatar_mute_buttons.size():
			var is_muted := muted_network_player_indices.has(player_index)
			avatar_mute_buttons[player_index].set_meta("network_player_index", player_index)
			avatar_mute_buttons[player_index].text = "🔇" if is_muted else "🔊"
			_set_mobile_avatar_mute_icon(avatar_mute_buttons[player_index], is_muted)
			avatar_mute_buttons[player_index].tooltip_text = (
				tr("Включить звуки саундпада этого игрока")
				if is_muted
				else tr("Отключить звуки саундпада этого игрока")
			)
		if player_index < avatar_gift_buttons.size():
			avatar_gift_buttons[player_index].set_meta("network_player_index", player_index)
			_set_avatar_action_tray_visible(
				player_index,
				player_index != HUMAN_PLAYER_INDEX
				and (mobile_avatar_action_slot == player_index if mobile_table_layout else avatar_mute_hovered_slots.has(player_index))
				and _can_show_reaction_controls(),
			)


func _refresh_avatar_mute_buttons(snapshot: Dictionary, viewer_index: int) -> void:
	var players_by_index := _get_network_players_by_index(snapshot)
	for relative_slot in avatar_mute_buttons.size():
		var mute_button: Button = avatar_mute_buttons[relative_slot]
		var player_index := _network_player_for_slot(relative_slot, viewer_index, snapshot)
		if player_index < 0:
			mute_button.visible = false
			continue
		var is_self := player_index == viewer_index
		var is_muted := muted_network_player_indices.has(player_index)
		mute_button.set_meta("network_player_index", player_index)
		mute_button.text = "🔇" if is_muted else "🔊"
		_set_mobile_avatar_mute_icon(mute_button, is_muted)
		mute_button.tooltip_text = (
			tr("Включить саундпад этого игрока только у себя")
			if is_muted
			else tr("Отключить саундпад этого игрока только у себя")
		)
		var should_show_actions := (
			_is_steam_p2p_main_table_active()
			and not is_self
			and (mobile_avatar_action_slot == relative_slot if mobile_table_layout else avatar_mute_hovered_slots.has(relative_slot))
		)
		if relative_slot < avatar_gift_buttons.size():
			var gift_button: Button = avatar_gift_buttons[relative_slot]
			gift_button.set_meta("network_player_index", player_index)
			should_show_actions = should_show_actions and _can_show_reaction_controls()
			_set_avatar_action_tray_visible(relative_slot, should_show_actions)
		if relative_slot < avatar_badges.size():
			var player_data: Dictionary = players_by_index.get(player_index, {})
			var player_name := str(player_data.get("display_name", "Игрок"))
			avatar_badges[relative_slot].tooltip_text = (
				tr("%s · саундпад отключён у тебя")
				if is_muted
				else tr("%s · наведи для управления саундпадом")
			) % player_name


func _on_avatar_mute_hover_entered(relative_slot: int) -> void:
	if mobile_table_layout or relative_slot == HUMAN_PLAYER_INDEX:
		return
	avatar_action_hide_generations[relative_slot] = int(avatar_action_hide_generations.get(relative_slot, 0)) + 1
	avatar_mute_hovered_slots[relative_slot] = true
	var snapshot := _get_network_main_snapshot()
	if _is_steam_p2p_main_table_active() and not snapshot.is_empty():
		_refresh_avatar_mute_buttons(snapshot, int(snapshot.get("recipient_player_index", 0)))
	else:
		_refresh_player_avatar_badges()


func _on_avatar_mute_hover_exited(relative_slot: int) -> void:
	if mobile_table_layout:
		return
	var hide_generation := int(avatar_action_hide_generations.get(relative_slot, 0)) + 1
	avatar_action_hide_generations[relative_slot] = hide_generation
	call_deferred("_finish_avatar_mute_hover_exit", relative_slot, hide_generation)


func _finish_avatar_mute_hover_exit(relative_slot: int, hide_generation: int) -> void:
	if relative_slot < 0 or relative_slot >= avatar_badges.size() or relative_slot >= avatar_mute_buttons.size():
		return
	var pointer_position := get_viewport().get_mouse_position()
	if (
		avatar_badges[relative_slot].get_global_rect().has_point(pointer_position)
		or (
			relative_slot < avatar_action_trays.size()
			and avatar_action_trays[relative_slot].get_global_rect().has_point(pointer_position)
		)
	):
		return
	await get_tree().create_timer(AVATAR_ACTION_HIDE_DELAY_SECONDS).timeout
	if int(avatar_action_hide_generations.get(relative_slot, -1)) != hide_generation:
		return
	pointer_position = get_viewport().get_mouse_position()
	if (
		avatar_badges[relative_slot].get_global_rect().has_point(pointer_position)
		or (
			relative_slot < avatar_action_trays.size()
			and avatar_action_trays[relative_slot].get_global_rect().has_point(pointer_position)
		)
	):
		return
	avatar_mute_hovered_slots.erase(relative_slot)
	var snapshot := _get_network_main_snapshot()
	if _is_steam_p2p_main_table_active() and not snapshot.is_empty():
		_refresh_avatar_mute_buttons(snapshot, int(snapshot.get("recipient_player_index", 0)))
	else:
		_refresh_player_avatar_badges()


func _on_avatar_mute_button_pressed(relative_slot: int) -> void:
	if relative_slot < 0 or relative_slot >= avatar_mute_buttons.size():
		return
	var player_index := int(avatar_mute_buttons[relative_slot].get_meta("network_player_index", -1))
	if player_index < 0:
		return
	if muted_network_player_indices.has(player_index):
		muted_network_player_indices.erase(player_index)
	else:
		muted_network_player_indices[player_index] = true
		_stop_soundpad_for_network_player(player_index)
	var snapshot := _get_network_main_snapshot()
	if _is_steam_p2p_main_table_active() and not snapshot.is_empty():
		_refresh_avatar_mute_buttons(snapshot, int(snapshot.get("recipient_player_index", 0)))
	else:
		_refresh_player_avatar_badges()


func _set_avatar_action_tray_visible(relative_slot: int, should_show: bool, instant := false) -> void:
	if relative_slot < 0 or relative_slot >= avatar_action_trays.size():
		return
	if mobile_table_layout:
		_set_mobile_avatar_tray(relative_slot, should_show)
		return
	var tray: HBoxContainer = avatar_action_trays[relative_slot]
	var was_requested := bool(tray.get_meta("actions_requested_visible", false))
	if was_requested == should_show and tray.visible == should_show:
		return
	tray.set_meta("actions_requested_visible", should_show)
	if avatar_action_tray_tweens.has(relative_slot):
		var previous_tween: Tween = avatar_action_tray_tweens[relative_slot] as Tween
		if previous_tween != null and previous_tween.is_valid():
			previous_tween.kill()
		avatar_action_tray_tweens.erase(relative_slot)

	var shown_y := 150.0 if mobile_table_layout else -50.0
	var hidden_y := 126.0 if mobile_table_layout else -8.0
	if should_show:
		tray.visible = true
		avatar_gift_buttons[relative_slot].visible = true
		avatar_mute_buttons[relative_slot].visible = true
		if instant:
			tray.position.y = shown_y
			tray.modulate.a = 1.0
			return
		if not was_requested:
			tray.position.y = hidden_y
			tray.modulate.a = 0.0
		var show_tween := create_tween().set_parallel(true)
		show_tween.tween_property(tray, "position:y", shown_y, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		show_tween.tween_property(tray, "modulate:a", 1.0, 0.14)
		avatar_action_tray_tweens[relative_slot] = show_tween
		return

	if instant or not tray.visible:
		tray.visible = false
		avatar_gift_buttons[relative_slot].visible = false
		avatar_mute_buttons[relative_slot].visible = false
		tray.position.y = hidden_y
		tray.modulate.a = 0.0
		return
	var hide_tween := create_tween().set_parallel(true)
	hide_tween.tween_property(tray, "position:y", hidden_y, 0.14).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	hide_tween.tween_property(tray, "modulate:a", 0.0, 0.1)
	hide_tween.set_parallel(false)
	hide_tween.tween_callback(_finish_avatar_action_tray_hide.bind(relative_slot))
	avatar_action_tray_tweens[relative_slot] = hide_tween


func _finish_avatar_action_tray_hide(relative_slot: int) -> void:
	avatar_action_tray_tweens.erase(relative_slot)
	if relative_slot < 0 or relative_slot >= avatar_action_trays.size():
		return
	var tray: HBoxContainer = avatar_action_trays[relative_slot]
	if bool(tray.get_meta("actions_requested_visible", false)):
		return
	tray.visible = false
	avatar_gift_buttons[relative_slot].visible = false
	avatar_mute_buttons[relative_slot].visible = false


func _on_avatar_gift_button_pressed(relative_slot: int) -> void:
	if relative_slot < 0 or relative_slot >= avatar_gift_buttons.size() or not _can_show_reaction_controls():
		return
	var target_player_index := int(avatar_gift_buttons[relative_slot].get_meta("network_player_index", relative_slot))
	if sticker_picker.visible and sticker_selected_target_index == target_player_index:
		_close_sticker_picker()
		return
	_on_sticker_target_selected(target_player_index)
	if sticker_selected_target_index != target_player_index:
		return
	reaction_picker.visible = false
	soundpad_picker.visible = false
	sticker_picker.visible = true
	if mobile_table_layout:
		_close_mobile_avatar_actions()
		_position_mobile_gift_picker()
		call_deferred("_position_mobile_gift_picker")
		_fade_in_mobile_popup(sticker_picker)
		_refresh_tutorial_panel()
	_restart_sticker_picker_auto_close()


func _set_avatar_turn_active(player_index: int, is_current: bool) -> void:
	if player_index < 0 or player_index >= avatar_badges.size():
		return
	avatar_badges[player_index].add_theme_stylebox_override(
		"panel",
		PhoneTable.avatar_style(is_current) if mobile_table_layout else (active_avatar_badge_style if is_current else avatar_badge_style)
	)
	if player_index < avatar_turn_labels.size():
		avatar_turn_labels[player_index].visible = is_current
	if player_index < avatar_turn_glows.size():
		avatar_turn_glows[player_index].visible = is_current and not mobile_table_layout


func _create_avatar_turn_glow_material() -> ShaderMaterial:
	var glow_shader := Shader.new()
	glow_shader.code = AVATAR_TURN_GLOW_SHADER_CODE
	var glow_material := ShaderMaterial.new()
	glow_material.shader = glow_shader
	return glow_material


func _place_player_avatar_badge(badge: PanelContainer, player_index: int) -> void:
	if player_index < 0 or player_index > 3:
		return
	if mobile_table_layout:
		PhoneTable.avatar(self, badge, player_index)
		return
	match player_index:
		HUMAN_PLAYER_INDEX:
			_set_control_layout(badge, 0.5, 1.0, 0.5, 1.0, -218.0, -402.0, -114.0, -298.0)
		1:
			_set_control_layout(badge, 0.0, 0.0, 0.0, 0.0, 187.0, 348.0, 291.0, 452.0)
		2:
			_set_control_layout(badge, 0.5, 0.0, 0.5, 0.0, -217.0, 74.0, -113.0, 178.0)
		3:
			_set_control_layout(badge, 1.0, 0.0, 1.0, 0.0, -291.0, 348.0, -187.0, 452.0)


func _create_joker_celebration_effect() -> void:
	joker_celebration = Control.new()
	joker_celebration.name = "JokerCelebration"
	joker_celebration.visible = false
	joker_celebration.mouse_filter = Control.MOUSE_FILTER_IGNORE
	joker_celebration.z_index = 92
	_set_control_layout(joker_celebration, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 260.0, 260.0)
	joker_celebration.pivot_offset = Vector2(130.0, 130.0)

	joker_celebration_glow = ColorRect.new()
	joker_celebration_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var glow_shader := Shader.new()
	glow_shader.code = JOKER_CELEBRATION_GLOW_SHADER_CODE
	var glow_material := ShaderMaterial.new()
	glow_material.shader = glow_shader
	joker_celebration_glow.material = glow_material
	_set_control_layout(joker_celebration_glow, 0.0, 0.0, 1.0, 1.0, -18.0, -18.0, 18.0, 18.0)
	joker_celebration.add_child(joker_celebration_glow)

	joker_celebration_shadow = TextureRect.new()
	joker_celebration_shadow.texture = JOKER_CELEBRATION_TEXTURE
	joker_celebration_shadow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	joker_celebration_shadow.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	joker_celebration_shadow.modulate = Color(0.0, 0.0, 0.0, 0.38)
	joker_celebration_shadow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(joker_celebration_shadow, 0.0, 0.0, 1.0, 1.0, 9.0, 13.0, 9.0, 13.0)
	joker_celebration.add_child(joker_celebration_shadow)

	joker_celebration_image = TextureRect.new()
	joker_celebration_image.texture = JOKER_CELEBRATION_TEXTURE
	joker_celebration_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	joker_celebration_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	joker_celebration_image.material = _create_social_emoji_shine_material()
	joker_celebration_image.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(joker_celebration_image, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
	joker_celebration.add_child(joker_celebration_image)

	joker_celebration_sparkles.clear()
	var sparkle_offsets := [
		Vector2(-104.0, -70.0),
		Vector2(101.0, -82.0),
		Vector2(-118.0, 5.0),
		Vector2(116.0, 14.0),
		Vector2(-84.0, 91.0),
		Vector2(91.0, 96.0),
		Vector2(-27.0, -115.0),
		Vector2(34.0, -108.0)
	]
	for sparkle_index in sparkle_offsets.size():
		var sparkle := Label.new()
		sparkle.text = "✦" if sparkle_index % 2 == 0 else "◆"
		sparkle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sparkle.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		sparkle.add_theme_font_size_override("font_size", 22 if sparkle_index % 2 == 0 else 14)
		sparkle.add_theme_color_override("font_color", Color(1.0, 0.79, 0.24, 1.0))
		sparkle.add_theme_color_override("font_shadow_color", Color(0.18, 0.07, 0.0, 0.8))
		sparkle.add_theme_constant_override("shadow_offset_x", 2)
		sparkle.add_theme_constant_override("shadow_offset_y", 2)
		sparkle.mouse_filter = Control.MOUSE_FILTER_IGNORE
		sparkle.size = Vector2(32.0, 32.0)
		sparkle.pivot_offset = sparkle.size * 0.5
		sparkle.set_meta("target_offset", sparkle_offsets[sparkle_index])
		joker_celebration.add_child(sparkle)
		joker_celebration_sparkles.append(sparkle)

	players_container.add_child(joker_celebration)


func _show_joker_celebration(relative_slot: int) -> void:
	if (
		not is_instance_valid(joker_celebration)
		or relative_slot < 0
		or relative_slot >= avatar_badges.size()
	):
		return
	if is_instance_valid(joker_celebration_tween):
		joker_celebration_tween.kill()

	var target_position := _get_joker_celebration_position(relative_slot)
	joker_celebration.position = target_position + Vector2(0.0, 28.0)
	joker_celebration.scale = Vector2(0.28, 0.28)
	joker_celebration.rotation = deg_to_rad(-11.0)
	joker_celebration.modulate = Color(1.0, 1.0, 1.0, 0.0)
	joker_celebration.visible = true

	var center := joker_celebration.size * 0.5 - Vector2(16.0, 16.0)
	for sparkle in joker_celebration_sparkles:
		sparkle.position = center
		sparkle.scale = Vector2(0.2, 0.2)
		sparkle.modulate = Color(1.0, 1.0, 1.0, 0.0)

	var shine_material := joker_celebration_image.material as ShaderMaterial
	if shine_material != null:
		shine_material.set_shader_parameter("shine_progress", -0.5)

	joker_celebration_tween = create_tween().set_parallel(true)
	joker_celebration_tween.tween_property(joker_celebration, "position", target_position, 0.34).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	joker_celebration_tween.tween_property(joker_celebration, "scale", Vector2(1.08, 1.08), 0.32).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	joker_celebration_tween.tween_property(joker_celebration, "rotation", deg_to_rad(4.0), 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	joker_celebration_tween.tween_property(joker_celebration, "modulate:a", 1.0, 0.16)
	if shine_material != null:
		joker_celebration_tween.tween_property(shine_material, "shader_parameter/shine_progress", 2.25, 0.62)
	for sparkle in joker_celebration_sparkles:
		var target_offset: Vector2 = sparkle.get_meta("target_offset", Vector2.ZERO)
		joker_celebration_tween.tween_property(sparkle, "position", center + target_offset, 0.48).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		joker_celebration_tween.tween_property(sparkle, "scale", Vector2.ONE, 0.34).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		joker_celebration_tween.tween_property(sparkle, "modulate:a", 1.0, 0.18)
	joker_celebration_tween.set_parallel(false)
	joker_celebration_tween.tween_property(joker_celebration, "scale", Vector2.ONE, 0.13)
	joker_celebration_tween.parallel().tween_property(joker_celebration, "rotation", deg_to_rad(-2.0), 0.13)
	joker_celebration_tween.tween_property(joker_celebration, "rotation", deg_to_rad(2.0), 0.12)
	joker_celebration_tween.tween_property(joker_celebration, "rotation", 0.0, 0.12)
	joker_celebration_tween.tween_interval(0.58)
	joker_celebration_tween.tween_property(joker_celebration, "modulate:a", 0.0, 0.28)
	joker_celebration_tween.parallel().tween_property(joker_celebration, "scale", Vector2(0.82, 0.82), 0.28)
	joker_celebration_tween.parallel().tween_property(joker_celebration, "position", target_position + Vector2(0.0, -18.0), 0.28)
	joker_celebration_tween.tween_callback(_finish_joker_celebration)


func _get_joker_celebration_position(relative_slot: int) -> Vector2:
	var badge_center := avatar_badges[relative_slot].get_global_rect().get_center()
	var seat_offset := Vector2(0.0, -178.0)
	if relative_slot == 2:
		seat_offset = Vector2(0.0, 174.0)
	var desired_center := badge_center + seat_offset
	var viewport_size := get_viewport_rect().size
	var half_size := joker_celebration.size * 0.5
	desired_center.x = clampf(desired_center.x, half_size.x + 12.0, viewport_size.x - half_size.x - 12.0)
	desired_center.y = clampf(desired_center.y, half_size.y + 12.0, viewport_size.y - half_size.y - 12.0)
	return desired_center - half_size


func _finish_joker_celebration() -> void:
	joker_celebration_tween = null
	if is_instance_valid(joker_celebration):
		joker_celebration.visible = false


func _reset_joker_celebration() -> void:
	if is_instance_valid(joker_celebration_tween):
		joker_celebration_tween.kill()
	joker_celebration_tween = null
	if is_instance_valid(joker_celebration):
		joker_celebration.visible = false


func _did_local_joker_win_last_trick(winner_player_index: int) -> bool:
	if game.last_completed_trick_joker_mode != Trick.JokerMode.JOKER_WINS:
		return false
	for card_index in game.last_completed_trick_cards.size():
		if (
			game.last_completed_trick_cards[card_index].is_joker
			and card_index < game.last_completed_trick_played_by.size()
		):
			return game.last_completed_trick_played_by[card_index] == winner_player_index
	return false


func _did_network_joker_win_last_trick(snapshot: Dictionary, winner_player_index: int) -> bool:
	var completed_trick: Dictionary = snapshot.get("last_completed_trick", {})
	if int(completed_trick.get("joker_mode", Trick.JokerMode.NONE)) != Trick.JokerMode.JOKER_WINS:
		return false
	var cards: Array = completed_trick.get("cards", [])
	var played_by: Array = completed_trick.get("played_by", [])
	for card_index in cards.size():
		var card_data: Dictionary = cards[card_index] if cards[card_index] is Dictionary else {}
		if bool(card_data.get("is_joker", false)) and card_index < played_by.size():
			return int(played_by[card_index]) == winner_player_index
	return false


func _refresh_table() -> void:
	var table_title := ""

	if game.active_trick == null:
		table_title = tr("TABLE_LAST_TRICK") if show_last_completed_trick else tr("TABLE_NEXT_TRICK")
	else:
		table_title = tr("TABLE_CURRENT_TRICK")
		var declaration_text := _get_active_joker_declaration_text()
		if not declaration_text.is_empty():
			table_title += "\n%s" % declaration_text

	table_label.text = table_title

	var cards_by_player: Array[Card] = []
	cards_by_player.resize(game.players.size())

	var played_cards: Array[Card] = []
	var played_by: Array[int] = []

	if game.active_trick == null and show_last_completed_trick:
		played_cards = game.last_completed_trick_cards
		played_by = game.last_completed_trick_played_by
	elif game.active_trick != null:
		played_cards = game.active_trick.played_cards
		played_by = game.active_trick.played_by

	for card_index in played_cards.size():
		cards_by_player[played_by[card_index]] = played_cards[card_index]

	for player_index in game.players.size():
		var card := cards_by_player[player_index]
		var card_view: CardView = trick_card_views[player_index]
		_place_trick_slot(card_view, player_index)
		card_view.visible = card != null
		if card == null:
			continue

		card_view.set_card(card)
		card_view.set_status(_get_trick_card_status(card, played_cards, played_by, player_index))


func _get_trick_card_status(
	card: Card,
	played_cards: Array[Card],
	played_by: Array[int],
	player_index: int
) -> String:
	if not card.is_joker:
		return ""

	var is_leading_joker := (
		not played_cards.is_empty()
		and played_cards[0].is_joker
		and played_by[0] == player_index
	)
	var joker_mode := _get_displayed_joker_mode()
	if not is_leading_joker:
		return tr("JOKER_STATUS_TAKES") if joker_mode == Trick.JokerMode.JOKER_WINS else tr("JOKER_STATUS_NOT_TAKES")

	var declared_suit := _get_displayed_joker_declared_suit()
	var forced_card_rank := _get_displayed_joker_forced_card_rank()
	var suit_symbol := _get_suit_symbol(declared_suit)

	if forced_card_rank == Trick.ForcedCardRank.HIGHEST:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_HIGH")]
	if forced_card_rank == Trick.ForcedCardRank.LOWEST:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_LOW")]
	if joker_mode == Trick.JokerMode.JOKER_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_TAKES")]
	if joker_mode == Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_HIGH")]
	if joker_mode == Trick.JokerMode.LOWEST_DECLARED_CARD_WINS:
		return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_LOW")]

	return "%s · %s" % [suit_symbol, tr("JOKER_STATUS_NOT_TAKES")]


func _get_displayed_joker_mode() -> Trick.JokerMode:
	if game.active_trick != null:
		return game.active_trick.joker_mode

	return game.last_completed_trick_joker_mode


func _get_displayed_joker_declared_suit() -> int:
	if game.active_trick != null:
		return game.active_trick.declared_suit

	return game.last_completed_trick_declared_suit


func _get_displayed_joker_forced_card_rank() -> Trick.ForcedCardRank:
	if game.active_trick != null:
		return game.active_trick.forced_card_rank

	return game.last_completed_trick_forced_card_rank


func _refresh_score_sheet() -> void:
	score_sheet_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	score_sheet_panel.visible = is_score_sheet_visible
	if mobile_table_layout:
		if is_instance_valid(mobile_bid_menu_button):
			mobile_bid_menu_button.hide()
		if is_score_sheet_visible:
			_close_mobile_bid_fan()
		else:
			call_deferred("_refresh_mobile_action_dock")
	if is_instance_valid(score_sheet_backdrop):
		score_sheet_backdrop.visible = is_score_sheet_visible
	if is_instance_valid(score_sheet_close_button):
		score_sheet_close_button.visible = is_score_sheet_visible
		score_sheet_close_button.disabled = false
	score_sheet_toggle_button.text = _get_score_sheet_button_text()
	score_sheet_toggle_button.disabled = false
	score_sheet_title.text = tr("SCORE_SHEET_TITLE") % [round_history.size(), TOTAL_ROUND_COUNT]
	final_results_label.visible = _is_full_game_complete()

	if final_results_label.visible:
		final_results_label.text = _get_final_results_text()
	else:
		final_results_label.text = ""

	if not is_score_sheet_visible:
		return

	_clear_children(score_sheet_grid)
	score_sheet_grid.columns = 1

	var completed_rounds: Dictionary = {}
	for completed_round in round_history:
		completed_rounds[int(completed_round["round_number"])] = completed_round

	var header_row := _create_score_sheet_row()
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_NUMBER"), true, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_MODE"), true, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_CARDS"), true, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH)
	_add_score_sheet_cell(header_row, tr("SCORE_SHEET_COL_TRUMP"), true, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH)
	for player_index in game.players.size():
		_add_score_sheet_player_header(header_row, player_index)
	score_sheet_grid.add_child(header_row)

	for round_number in range(1, TOTAL_ROUND_COUNT + 1):
		var round_plan: Dictionary = _get_planned_round(round_number)
		var has_completed_round := completed_rounds.has(round_number)
		var is_current_round := round_number == game.current_round.number and not has_completed_round
		var is_future_round := round_number > game.current_round.number
		var trump_name := str(round_plan["trump_name"])

		if has_completed_round:
			var completed_round_record: Dictionary = completed_rounds[round_number]
			trump_name = _localize_score_sheet_trump_name(str(completed_round_record["trump_name"]))
		elif is_current_round:
			trump_name = _get_localized_trump_name(game.current_round.trump)

		var score_sheet_row := _create_score_sheet_row()
		_add_score_sheet_cell(score_sheet_row, str(round_number), false, is_current_round, is_future_round, SCORE_SHEET_NUMBER_COLUMN_WIDTH)
		_add_score_sheet_cell(score_sheet_row, str(round_plan["label"]), false, is_current_round, is_future_round, SCORE_SHEET_MODE_COLUMN_WIDTH)
		_add_score_sheet_cell(score_sheet_row, str(int(round_plan["cards_per_player"])), false, is_current_round, is_future_round, SCORE_SHEET_CARDS_COLUMN_WIDTH)
		_add_score_sheet_cell(score_sheet_row, trump_name, false, is_current_round, is_future_round, SCORE_SHEET_TRUMP_COLUMN_WIDTH)

		for player_index in game.players.size():
			var result_cells := PackedStringArray(["—", "—", "—"])
			if has_completed_round:
				var result_round_record: Dictionary = completed_rounds[round_number]
				var player_results: Array = result_round_record["players"]
				var player_result: Dictionary = player_results[player_index]
				var bid_text := str(player_result["bid"]) if bool(result_round_record["uses_bids"]) else "—"
				result_cells = PackedStringArray([
					bid_text,
					str(player_result["tricks_taken"]),
					_format_score(int(player_result["round_score"]))
				])
			elif is_current_round:
				var player := game.players[player_index]
				var current_bid_text := str(player.bid) if bool(round_plan["uses_bids"]) and player.bid >= 0 else "—"
				result_cells = PackedStringArray([current_bid_text, str(player.tricks_taken), "…"])

			_add_score_sheet_player_group(score_sheet_row, player_index, result_cells, is_current_round, is_future_round)

		score_sheet_grid.add_child(score_sheet_row)

	var total_row := _create_score_sheet_row()
	_add_score_sheet_cell(total_row, tr("SCORE_SHEET_TOTAL"), false, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH, true)
	_add_score_sheet_cell(total_row, "", false, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH, true)
	for player_index in game.players.size():
		_add_score_sheet_player_group(
			total_row,
			player_index,
			PackedStringArray(["", "", tr("SCORE_SHEET_SCORE_TOTAL") % game.players[player_index].total_score]),
			false,
			false,
			true
		)
	score_sheet_grid.add_child(total_row)

	if _is_local_team_match():
		var team_row := _create_score_sheet_row()
		_add_score_sheet_cell(team_row, tr("TEAM_SCORE_SHEET_ROW"), false, false, false, SCORE_SHEET_NUMBER_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_MODE_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_CARDS_COLUMN_WIDTH, true)
		_add_score_sheet_cell(team_row, "", false, false, false, SCORE_SHEET_TRUMP_COLUMN_WIDTH, true)
		for player_index in game.players.size():
			var team_id := _get_local_player_team_id(player_index)
			_add_score_sheet_player_group(
				team_row,
				player_index,
				PackedStringArray([_get_local_team_name(team_id), "", tr("SCORE_SHEET_SCORE_TOTAL") % _get_local_team_score(team_id)]),
				false,
				false,
				true
			)
		score_sheet_grid.add_child(team_row)


func _get_planned_round(round_number: int, match_mode: String = FourPlayerSchedule.CLASSIC) -> Dictionary:
	var plan := WideSchedule.round_plan(match_mode, round_number) if WideSchedule.accepts(match_mode) else _get_small_scheduled_plan(match_mode, round_number)
	if plan.is_empty():
		return plan
	return _decorate_scheduled_plan(plan)


func _get_small_scheduled_plan(match_mode: String, round_number: int) -> Dictionary:
	return DuelSchedule.round_plan(match_mode, round_number) if DuelSchedule.is_duel(match_mode) else (TrioSchedule.round_plan(match_mode, round_number) if TrioSchedule.is_trio(match_mode) else FourPlayerSchedule.round_plan(match_mode, round_number))


func _decorate_scheduled_plan(plan: Dictionary) -> Dictionary:
	var round_type := int(plan["round_type"])
	var labels := ["ROUND_NORMAL", "ROUND_DARK", "ROUND_NO_TRUMP", "ROUND_GOLDEN", "ROUND_MISERE"]
	var stage := FourPlayerSchedule.STAGES.find(round_type)
	var label := tr("SCORE_SHEET_ROUND_PROGRESS") % [tr(labels[stage]), plan["stage_number"], plan["stage_count"]]
	if round_type == Round.RoundType.DARK:
		label += tr("SCORE_SHEET_BLIND_SUFFIX")
	elif not bool(plan["uses_bids"]):
		label += tr("SCORE_SHEET_NO_BIDS_SUFFIX")
	var trump := int(plan["trump"])
	plan["label"] = label
	plan["trump_name"] = tr("SCORE_SHEET_RANDOM_TRUMP") if trump == Round.TrumpSuit.RANDOM else _get_localized_trump_name(trump)
	return plan


func _get_trump_name_from_suit(trump: Round.TrumpSuit) -> String:
	match trump:
		Round.TrumpSuit.CLUBS:
			return "♣"
		Round.TrumpSuit.SPADES:
			return "♠"
		Round.TrumpSuit.HEARTS:
			return "♥"
		Round.TrumpSuit.DIAMONDS:
			return "♦"
		Round.TrumpSuit.NONE:
			return "без козыря"

	return "случайный козырь"


func _localize_score_sheet_trump_name(trump_name: String) -> String:
	match trump_name:
		"без козыря":
			return tr("TRUMP_NONE_NAME")
		"не определён":
			return tr("TRUMP_UNDEFINED_NAME")
		"случайный козырь":
			return tr("SCORE_SHEET_RANDOM_TRUMP")
	return trump_name


func _create_score_sheet_row() -> HBoxContainer:
	var row := HBoxContainer.new()
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 4)
	return row


func _add_score_sheet_player_header(row: HBoxContainer, player_index: int, display_name: String = "") -> void:
	var group := PanelContainer.new()
	group.custom_minimum_size = Vector2(SCORE_SHEET_PLAYER_GROUP_WIDTH, 128.0 if mobile_table_layout else 70.0)
	group.mouse_filter = Control.MOUSE_FILTER_IGNORE
	group.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	group.add_theme_stylebox_override("panel", _create_score_sheet_player_group_style(player_index, true))

	var group_content := VBoxContainer.new()
	group_content.add_theme_constant_override("separation", 2)
	group.add_child(group_content)

	var name_label := Label.new()
	name_label.text = display_name if not display_name.is_empty() else game.players[player_index].display_name
	name_label.custom_minimum_size = Vector2(SCORE_SHEET_PLAYER_GROUP_WIDTH, 24.0)
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	name_label.add_theme_font_size_override("font_size", 30 if mobile_table_layout else 16)
	name_label.add_theme_color_override("font_color", Color(0.98, 0.88, 0.58, 1.0))
	group_content.add_child(name_label)

	var columns_row := HBoxContainer.new()
	columns_row.add_theme_constant_override("separation", 4)
	group_content.add_child(columns_row)
	_add_score_sheet_cell(columns_row, tr("SCORE_SHEET_COL_BID"), true, false, false, SCORE_SHEET_BID_COLUMN_WIDTH)
	_add_score_sheet_cell(columns_row, tr("SCORE_SHEET_COL_TAKEN"), true, false, false, SCORE_SHEET_TRICKS_COLUMN_WIDTH)
	_add_score_sheet_cell(columns_row, tr("SCORE_SHEET_COL_SCORE_CHANGE"), true, false, false, SCORE_SHEET_SCORE_COLUMN_WIDTH)
	row.add_child(group)


func _add_score_sheet_player_group(
	row: HBoxContainer,
	player_index: int,
	cell_texts: PackedStringArray,
	is_current_round: bool,
	is_future_round: bool,
	is_total_row := false
) -> void:
	var group := PanelContainer.new()
	group.custom_minimum_size = Vector2(SCORE_SHEET_PLAYER_GROUP_WIDTH, (92.0 if is_total_row else 82.0) if mobile_table_layout else (48.0 if is_total_row else 42.0))
	group.mouse_filter = Control.MOUSE_FILTER_IGNORE
	group.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	group.add_theme_stylebox_override("panel", _create_score_sheet_player_group_style(player_index, false, is_total_row))

	var group_content := HBoxContainer.new()
	group_content.add_theme_constant_override("separation", 4)
	group.add_child(group_content)
	_add_score_sheet_cell(group_content, cell_texts[0], false, is_current_round, is_future_round, SCORE_SHEET_BID_COLUMN_WIDTH, is_total_row)
	_add_score_sheet_cell(group_content, cell_texts[1], false, is_current_round, is_future_round, SCORE_SHEET_TRICKS_COLUMN_WIDTH, is_total_row)
	_add_score_sheet_cell(group_content, cell_texts[2], false, is_current_round, is_future_round, SCORE_SHEET_SCORE_COLUMN_WIDTH, is_total_row)
	row.add_child(group)


func _create_score_sheet_player_group_style(player_index: int, is_header: bool, is_total_row := false) -> StyleBoxFlat:
	var backgrounds: Array[Color] = [
		Color(0.024, 0.105, 0.066, 0.78),
		Color(0.03, 0.072, 0.11, 0.78),
		Color(0.09, 0.055, 0.095, 0.78),
		Color(0.09, 0.072, 0.032, 0.78)
	]
	var background_color: Color = backgrounds[player_index % backgrounds.size()]
	if is_header:
		background_color = background_color.lightened(0.16)
	elif is_total_row:
		background_color = background_color.lightened(0.08)

	var border_color := Color(0.78, 0.62, 0.24, 0.88 if is_header or is_total_row else 0.42)
	var style := _create_flat_style(background_color, border_color, 1, 4, 0)
	style.content_margin_left = 3.0
	style.content_margin_top = 2.0
	style.content_margin_right = 3.0
	style.content_margin_bottom = 2.0
	return style


func _add_score_sheet_cell(
	parent: Container,
	text: String,
	is_header := false,
	is_current_round := false,
	is_future_round := false,
	minimum_width := 82.0,
	is_total_row := false
) -> void:
	var suit_icon_path := _get_suit_icon_path(text)
	if not suit_icon_path.is_empty():
		var icon_cell := CenterContainer.new()
		icon_cell.custom_minimum_size = Vector2(minimum_width, 82.0 if mobile_table_layout else 42.0)
		icon_cell.mouse_filter = Control.MOUSE_FILTER_IGNORE
		icon_cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		icon_cell.size_flags_stretch_ratio = 0.25 if mobile_table_layout else 1.0
		icon_cell.modulate.a = 0.58 if is_future_round else 1.0
		var suit_icon := TextureRect.new()
		suit_icon.custom_minimum_size = Vector2(48.0, 48.0) if mobile_table_layout else Vector2(24.0, 24.0)
		suit_icon.texture = load(suit_icon_path)
		suit_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		suit_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		suit_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		icon_cell.add_child(suit_icon)
		parent.add_child(icon_cell)
		return

	var cell := Label.new()
	cell.custom_minimum_size = Vector2(minimum_width, (92.0 if is_header or is_total_row else 82.0) if mobile_table_layout else (48.0 if is_header or is_total_row else 42.0))
	cell.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cell.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cell.size_flags_stretch_ratio = 0.25 if mobile_table_layout else 1.0
	cell.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cell.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	cell.autowrap_mode = 2
	cell.text = text
	cell.add_theme_font_size_override("font_size", ((18 if minimum_width <= 40.0 else 20) if is_header else 26) if mobile_table_layout else (14 if is_header else 13))
	if is_header:
		cell.add_theme_color_override("font_color", Color(0.97, 0.86, 0.55))
	elif is_total_row:
		var is_compact_team_name := minimum_width <= SCORE_SHEET_BID_COLUMN_WIDTH and not text.is_empty()
		cell.add_theme_font_size_override("font_size", (22 if is_compact_team_name and text.length() > 10 else 24 if is_compact_team_name else 30) if mobile_table_layout else (11 if is_compact_team_name and text.length() > 10 else 12 if is_compact_team_name else 15))
		if is_compact_team_name:
			cell.autowrap_mode = TextServer.AUTOWRAP_OFF
			cell.clip_text = true
			cell.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			cell.tooltip_text = text
		cell.add_theme_color_override("font_color", Color(0.96, 0.42, 0.34) if text.contains("-") else Color(0.97, 0.84, 0.38))
	elif is_current_round:
		cell.add_theme_color_override("font_color", Color(1.0, 0.83, 0.34))
	elif is_future_round:
		cell.add_theme_color_override("font_color", Color(0.48, 0.64, 0.54))
	else:
		cell.add_theme_color_override("font_color", Color(0.86, 0.94, 0.87))

	parent.add_child(cell)


func _record_completed_round(round_scores: Array[int]) -> void:
	var player_results: Array[Dictionary] = []

	for player_index in game.players.size():
		var player := game.players[player_index]
		player_results.append({
			"bid": player.bid,
			"tricks_taken": player.tricks_taken,
			"round_score": round_scores[player_index],
			"jokers_dealt": int(game.jokers_dealt_this_round[player_index])
		})

	round_history.append({
		"round_number": game.current_round.number,
		"round_label": _get_current_round_label(),
		"trump_name": game.current_round.get_trump_name(),
		"uses_bids": _round_uses_bids(),
		"players": player_results
	})


func _get_current_round_label() -> String:
	if _is_misere_round():
		return "Мизерная %d/%d" % [misere_round_index + 1, MISERE_ROUND_COUNT]

	if _is_golden_round():
		return "Золотая %d/%d" % [golden_round_index + 1, GOLDEN_ROUND_COUNT]

	if _is_no_trump_round():
		return "Бескозырка %d/%d" % [no_trump_round_index + 1, NO_TRUMP_ROUND_COUNT]

	if _is_dark_round():
		return "Тёмная %d/%d" % [dark_round_index + 1, DARK_ROUND_COUNT]

	return "Обычная %d/%d" % [normal_round_index + 1, NORMAL_ROUND_COUNT]


func _get_final_results_text() -> String:
	var standings := _get_final_standings()
	var result_lines := PackedStringArray()
	result_lines.append("Итоги партии")

	for standing_index in standings.size():
		var standing: Dictionary = standings[standing_index]
		var place: int = int(standing["place"])
		var shares_place: bool = bool(standing["shares_place"])
		var place_prefix := "🏆" if place == 1 and not shares_place else "🤝" if shares_place else "•"
		var place_text := _get_place_text(place, shares_place)

		result_lines.append("%s %s: %s — %d очк. · %d вз. · точных заказов: %d · %s: %s" % [
			place_prefix,
			place_text,
			standing["name"],
			standing["score"],
			standing["tricks_taken"],
			standing["exact_orders"],
			tr("RESULT_JOKERS_DEALT"),
			_format_standing_joker_statistics(standing)
		])

	return "\n".join(result_lines)


func _get_final_standings() -> Array[Dictionary]:
	var standings: Array[Dictionary] = []

	for player in game.players:
		var player_jokers := _get_total_jokers_for_player(player.player_id)
		standings.append({
			"player_id": player.player_id,
			"name": player.display_name,
			"score": player.total_score,
			"tricks_taken": _get_total_tricks_for_player(player.player_id),
			"exact_orders": player.exact_orders_completed,
			"jokers_dealt": player_jokers,
			"joker_breakdown": [{
				"player_id": player.player_id,
				"name": player.display_name,
				"jokers_dealt": player_jokers,
			}],
			"place": 0,
			"shares_place": false
		})

	if _is_local_team_match():
		var team_standings: Array[Dictionary] = []
		for team_id in 2:
			var team_standing := {
				"player_id": team_id,
				"name": _get_local_team_name(team_id),
				"score": 0,
				"tricks_taken": 0,
				"exact_orders": 0,
				"jokers_dealt": 0,
				"joker_breakdown": [],
				"place": 0,
				"shares_place": false,
			}
			for player_standing in standings:
				var player_id := int(player_standing.get("player_id", -1))
				if _get_local_player_team_id(player_id) != team_id:
					continue
				team_standing["score"] += int(player_standing.get("score", 0))
				team_standing["tricks_taken"] += int(player_standing.get("tricks_taken", 0))
				team_standing["exact_orders"] += int(player_standing.get("exact_orders", 0))
				team_standing["jokers_dealt"] += int(player_standing.get("jokers_dealt", 0))
				var team_joker_breakdown: Array = team_standing["joker_breakdown"]
				team_joker_breakdown.append({
					"player_id": player_id,
					"name": str(player_standing.get("name", "Игрок")),
					"jokers_dealt": int(player_standing.get("jokers_dealt", 0)),
				})
			team_standings.append(team_standing)
		standings = team_standings

	standings.sort_custom(func(left: Dictionary, right: Dictionary) -> bool:
		if left["score"] != right["score"]:
			return left["score"] > right["score"]

		return left["exact_orders"] > right["exact_orders"]
	)

	var place := 1
	for standing_index in standings.size():
		var standing: Dictionary = standings[standing_index]
		if standing_index > 0:
			var previous_standing: Dictionary = standings[standing_index - 1]
			if not _are_standings_equal(standing, previous_standing):
				place = standing_index + 1

		var shares_place := (
			(standing_index > 0 and _are_standings_equal(standing, standings[standing_index - 1]))
			or (standing_index < standings.size() - 1 and _are_standings_equal(standing, standings[standing_index + 1]))
		)
		standing["place"] = place
		standing["shares_place"] = shares_place

	return standings


func _get_human_final_standing() -> Dictionary:
	for standing in _get_final_standings():
		var expected_id := _get_local_player_team_id(HUMAN_PLAYER_INDEX) if _is_local_team_match() else HUMAN_PLAYER_INDEX
		if int(standing["player_id"]) == expected_id:
			return standing

	return {}


func _get_human_final_summary_text() -> String:
	var standing := _get_human_final_standing()
	if standing.is_empty():
		return "Твой итог: результат пока недоступен."

	return "Твой результат: %s · счёт %d · точных заказов: %d" % [
		_get_place_text(int(standing["place"]), bool(standing["shares_place"])),
		int(standing["score"]),
		int(standing["exact_orders"])
	]


func _record_completed_game_statistics() -> void:
	if game_statistics_recorded_for_current_session:
		return

	var standing := _get_human_final_standing()
	if standing.is_empty():
		return

	game_statistics_recorded_for_current_session = true
	var place: int = clampi(int(standing["place"]), 1, PLAYER_NAMES.size())
	var score: int = int(standing["score"])
	local_statistics["completed_games"] = int(local_statistics["completed_games"]) + 1
	_ensure_current_season_statistics()
	local_statistics["season_games"] = int(local_statistics["season_games"]) + 1
	local_statistics["season_total_games"] = int(local_statistics["season_total_games"]) + 1
	if place == 1:
		local_statistics["season_wins"] = int(local_statistics["season_wins"]) + 1
		local_statistics["season_points"] = float(local_statistics["season_points"]) + 3.0
	else:
		local_statistics["season_losses"] = int(local_statistics["season_losses"]) + 1
		local_statistics["season_points"] = float(local_statistics["season_points"]) + 1.0

	var expected_player_id := _get_local_player_team_id(HUMAN_PLAYER_INDEX) if _is_local_team_match() else HUMAN_PLAYER_INDEX
	if _get_unique_game_mvp_player_id() == expected_player_id:
		local_statistics["season_mvp"] = int(local_statistics["season_mvp"]) + 1
		local_statistics["season_points"] = float(local_statistics["season_points"]) + 0.5

	match place:
		1:
			local_statistics["wins"] = int(local_statistics["wins"]) + 1
		2:
			local_statistics["second_places"] = int(local_statistics["second_places"]) + 1
		3:
			local_statistics["third_places"] = int(local_statistics["third_places"]) + 1
		_:
			local_statistics["fourth_places"] = int(local_statistics["fourth_places"]) + 1

	if not bool(local_statistics["has_best_score"]) or score > int(local_statistics["best_score"]):
		local_statistics["best_score"] = score
		local_statistics["has_best_score"] = true

	local_statistics["last_place"] = place
	local_statistics["last_score"] = score
	local_statistics["last_exact_orders"] = int(standing["exact_orders"])
	local_statistics["last_shared_place"] = bool(standing["shares_place"])
	_save_persistent_settings()


func _get_unique_game_mvp_player_id() -> int:
	var standings := _get_final_standings()
	var best_exact_orders := -1
	var best_player_id := -1
	var has_tie := false
	for current_standing in standings:
		var exact_orders := int(current_standing.get("exact_orders", 0))
		if exact_orders > best_exact_orders:
			best_exact_orders = exact_orders
			best_player_id = int(current_standing.get("player_id", -1))
			has_tie = false
		elif exact_orders == best_exact_orders:
			has_tie = true
	return -1 if has_tie else best_player_id


func _get_place_text(place: int, shares_place := false) -> String:
	if place <= 0:
		return tr("RESULT_PLACE_UNDEFINED")

	var place_text := tr("RESULT_PLACE") % place
	if shares_place:
		place_text = tr("RESULT_PLACE_SHARED") % place_text
	return place_text


func _are_standings_equal(left: Dictionary, right: Dictionary) -> bool:
	return left["score"] == right["score"] and left["exact_orders"] == right["exact_orders"]


func _get_total_tricks_for_player(player_index: int) -> int:
	var total_tricks := 0

	for round_record in round_history:
		var player_results: Array = round_record["players"]
		var player_result: Dictionary = player_results[player_index]
		total_tricks += int(player_result["tricks_taken"])

	return total_tricks


func _get_total_jokers_for_player(player_index: int) -> int:
	var total_jokers := 0
	for round_record in round_history:
		var player_results: Array = round_record.get("players", [])
		if player_index >= 0 and player_index < player_results.size():
			total_jokers += int((player_results[player_index] as Dictionary).get("jokers_dealt", 0))
	return total_jokers


func _format_score(score: int) -> String:
	return "+%d" % score if score > 0 else str(score)


func _refresh_history() -> void:
	# Offline games always retain the full log; network snapshots apply room policy.
	match_history_mode = NetworkHost.HistoryMode.FULL
	if recent_actions.is_empty():
		history_label.text = tr("HISTORY_EMPTY")
		return

	history_label.text = _format_suit_symbols_for_light_ui(
		"%s\n%s" % [tr("HISTORY_TITLE"), "\n".join(_get_localized_history_lines(recent_actions))]
	)
	call_deferred("_scroll_round_history_to_bottom")


func _get_restricted_local_history_lines() -> PackedStringArray:
	var lines := PackedStringArray([tr("HISTORY_LAST_BUTTON")])
	if game.last_completed_trick_cards.is_empty():
		lines.append(tr("HISTORY_NO_COMPLETED"))
	else:
		if game.last_trick_winner_index >= 0 and game.last_trick_winner_index < game.players.size():
			lines.append(tr("HISTORY_TAKEN_BY") % game.players[game.last_trick_winner_index].display_name)
		for card_index in mini(game.last_completed_trick_cards.size(), game.last_completed_trick_played_by.size()):
			var player_index: int = game.last_completed_trick_played_by[card_index]
			if player_index >= 0 and player_index < game.players.size():
				lines.append("%s — %s" % [
					game.players[player_index].display_name,
					_get_localized_card_name(game.last_completed_trick_cards[card_index])
				])

	lines.append("")
	lines.append(tr("TABLE_CURRENT_TRICK"))
	if game.active_trick == null or game.active_trick.played_cards.is_empty():
		lines.append(tr("HISTORY_NO_CARDS"))
	else:
		for card_index in mini(game.active_trick.played_cards.size(), game.active_trick.played_by.size()):
			var player_index: int = game.active_trick.played_by[card_index]
			if player_index >= 0 and player_index < game.players.size():
				lines.append("%s — %s" % [
					game.players[player_index].display_name,
					_get_localized_card_name(game.active_trick.played_cards[card_index])
				])
	return lines


func _refresh_round_history_panel() -> void:
	round_history_panel.visible = is_round_history_visible
	round_history_toggle_button.text = tr("HISTORY_LAST_BUTTON") if match_history_mode == NetworkHost.HistoryMode.LAST_TRICK_ONLY else tr("HISTORY_BUTTON")
	round_history_toggle_button.tooltip_text = (
		tr("HISTORY_HIDE_LAST") if is_round_history_visible else tr("HISTORY_SHOW_LAST")
	) if match_history_mode == NetworkHost.HistoryMode.LAST_TRICK_ONLY else (
		tr("HISTORY_HIDE") if is_round_history_visible else tr("HISTORY_SHOW")
	)
	round_history_toggle_button.disabled = false


func _refresh_round_results() -> void:
	var round_is_finished := game.current_round.state == Round.State.FINISHED
	round_results_panel.visible = round_is_finished

	if not round_is_finished:
		_reset_network_round_countdown()
		round_results_title.text = tr("RESULTS_ROUND")
		round_results_label.text = ""
		return

	var full_game_complete := _is_full_game_complete()
	round_results_title.text = tr("RESULTS_GAME") if full_game_complete else tr("RESULTS_ROUND")
	round_results_label.text = (
		_format_final_standings_bbcode(_get_final_standings())
		if full_game_complete
		else _get_local_round_result_bbcode()
	)
	var plain_text := (
		_get_final_results_text().trim_prefix("Итоги партии\n")
		if full_game_complete
		else round_results_label.get_parsed_text()
	)
	_fit_round_results_panel(plain_text)
	if full_game_complete:
		_reset_network_round_countdown()
	else:
		_sync_local_round_countdown()


func _sync_local_round_countdown() -> void:
	var result_key := "local:%d:%d" % [game.current_round.number, round_history.size()]
	if network_round_countdown_active and network_round_countdown_result_key == result_key:
		return
	network_round_countdown_result_key = result_key
	network_round_countdown_remaining_seconds = NETWORK_NEXT_ROUND_AUTO_START_SECONDS
	network_round_countdown_active = true
	round_results_countdown_border.visible = true
	round_results_countdown_border.set_time_remaining(
		network_round_countdown_remaining_seconds,
		NETWORK_NEXT_ROUND_AUTO_START_SECONDS,
		tr("NEXT_ROUND_AUTO_START_TOOLTIP")
	)


func _fit_round_results_panel(plain_text: String) -> void:
	var result_lines := plain_text.split("\n", false)
	if mobile_table_layout:
		round_results_label.fit_content = false
		round_results_label.scroll_active = false
		round_results_label.get_v_scroll_bar().value = 0.0
		round_results_label.custom_minimum_size.y = 0.0
		var parent := round_results_panel.get_parent_control()
		var font := round_results_label.get_theme_font("bold_font")
		var font_size := round_results_label.get_theme_font_size("bold_font_size")
		var widest := 0.0
		for line in result_lines:
			widest = maxf(widest, font.get_string_size(str(line), HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x)
		var maximum_width := minf(1320.0, parent.size.x - 64.0)
		var panel_width := clampf(ceilf(widest + 64.0), minf(1000.0, maximum_width), maximum_width)
		# Finished-round summaries are an overlay: side panels can remain behind it.
		round_results_panel.z_index = 92
		_set_control_layout(round_results_panel, 0.5, 0.0, 0.5, 0.0, -panel_width * 0.5, 270.0, panel_width * 0.5, 580.0)
		_queue_round_results_action_layout()
		return
	var content_font: Font = round_results_label.get_theme_font("normal_font")
	var widest_line := 0.0
	for result_line in result_lines:
		widest_line = maxf(
			widest_line,
			content_font.get_string_size(
				str(result_line),
				HORIZONTAL_ALIGNMENT_LEFT,
				-1.0,
				20
			).x
		)

	var parent_width := ROUND_RESULTS_PANEL_MAX_WIDTH + 80.0
	var parent_control := round_results_panel.get_parent_control()
	if is_instance_valid(parent_control) and parent_control.size.x > 0.0:
		parent_width = parent_control.size.x
	var maximum_width := minf(
		ROUND_RESULTS_PANEL_MAX_WIDTH,
		maxf(ROUND_RESULTS_PANEL_MIN_WIDTH, parent_width - 80.0)
	)
	var panel_width := clampf(
		ceilf(widest_line + ROUND_RESULTS_PANEL_HORIZONTAL_PADDING),
		ROUND_RESULTS_PANEL_MIN_WIDTH,
		maximum_width
	)
	var row_count := maxi(1, result_lines.size())
	var panel_height := ROUND_RESULTS_PANEL_FIXED_HEIGHT + row_count * ROUND_RESULTS_PANEL_ROW_HEIGHT
	_set_control_layout(
		round_results_panel,
		0.5,
		0.0,
		0.5,
		0.0,
		-panel_width * 0.5,
		ROUND_RESULTS_PANEL_TOP,
		panel_width * 0.5,
		ROUND_RESULTS_PANEL_TOP + panel_height
	)
	_queue_round_results_action_layout()


func _queue_round_results_action_layout() -> void:
	# Rich text containers finish wrapping after the current layout pass.
	_position_round_results_actions.call_deferred()


func _position_round_results_actions() -> void:
	if not is_instance_valid(round_results_panel) or not is_instance_valid(next_round_button):
		return
	var gap := 10.0 if mobile_table_layout else 14.0
	var button_height := maxf(48.0, next_round_button.get_combined_minimum_size().y)
	var panel_height := round_results_panel.get_combined_minimum_size().y
	var button_top_limit := 650.0 if mobile_table_layout else 522.0
	if not player_panels.is_empty():
		var player_top := player_panels[0].global_position.y - round_results_panel.get_parent_control().global_position.y
		if player_top > 0.0:
			button_top_limit = minf(button_top_limit, player_top - gap - button_height)
	var results_top_limit := 72.0
	if mobile_table_layout and player_panels.size() > 2:
		results_top_limit = player_panels[2].get_global_rect().end.y - round_results_panel.get_parent_control().global_position.y + gap
		var available_height := maxf(160.0, button_top_limit - gap - results_top_limit)
		var content := round_results_label.get_parent() as VBoxContainer
		var chrome_height := round_results_panel.get_theme_stylebox("panel").get_minimum_size().y
		var visible_children := 0
		for child in content.get_children():
			if child is Control and child.visible:
				visible_children += 1
				if child != round_results_label:
					chrome_height += child.get_combined_minimum_size().y
		chrome_height += maxi(0, visible_children - 1) * content.get_theme_constant("separation")
		var content_height := maxf(48.0, round_results_label.get_content_height() + 6.0)
		var label_height := minf(content_height, maxf(48.0, available_height - chrome_height))
		round_results_label.scroll_active = content_height > label_height
		round_results_label.custom_minimum_size.y = label_height
		panel_height = chrome_height + label_height
	round_results_panel.size.y = panel_height
	var results_top := maxf(results_top_limit, minf(ROUND_RESULTS_PANEL_TOP, button_top_limit - gap - panel_height))
	round_results_panel.position.y = results_top
	var button_top := results_top + round_results_panel.size.y + gap
	var button_half_width := 230.0 if mobile_table_layout else 150.0
	_set_control_layout(next_round_button, 0.5, 0.0, 0.5, 0.0, -button_half_width, button_top, button_half_width, button_top + button_height)


func _get_local_round_result_bbcode() -> String:
	if round_history.is_empty():
		return action_text.trim_prefix("%s\n" % tr("RESULT_ROUND_COMPLETE"))
	var completed_round: Dictionary = round_history.back()
	var uses_bids := bool(completed_round.get("uses_bids", true))
	var player_results: Array = completed_round.get("players", [])
	var result_lines: PackedStringArray = []
	for player_index in game.players.size():
		var player := game.players[player_index]
		var player_result: Dictionary = player_results[player_index] if player_index < player_results.size() and player_results[player_index] is Dictionary else {}
		var round_score := int(player_result.get("round_score", 0))
		result_lines.append(_format_round_result_bbcode(
			player.display_name,
			int(player_result.get("bid", player.bid)),
			int(player_result.get("tricks_taken", player.tricks_taken)),
			round_score,
			player.total_score,
			uses_bids
		))
	if _is_local_team_match():
		result_lines.append("")
		for team_id in 2:
			result_lines.append("[center][color=#e8c15b][b]%s[/b][/color] · %s: [b]%d[/b][/center]" % [
				_get_local_team_name(team_id),
				tr("TEAM_TOTAL_SCORE"),
				_get_local_team_score(team_id),
			])
	return "\n".join(result_lines)


func _scroll_round_history_to_bottom() -> void:
	if is_instance_valid(history_touch_scroll) and (history_touch_scroll.active_pointer >= 0 or not history_touch_scroll.follow_tail):
		return
	var scroll_bar: VScrollBar = round_history_scroll.get_v_scroll_bar()
	round_history_scroll.scroll_vertical = int(scroll_bar.max_value)


func _configure_bid_controls_layout(option_count: int) -> void:
	if mobile_table_layout:
		bid_controls.columns = maxi(1, option_count if option_count <= 7 else ceili(option_count / 2.0))
		bid_controls.add_theme_constant_override("h_separation", 10)
		bid_controls.add_theme_constant_override("v_separation", 10)
		return
	# Desktop uses the same direct number tiles, in one row up to seven choices.
	bid_controls.columns = maxi(1, option_count if option_count <= 7 else ceili(option_count / 2.0))
	var width := bid_controls.columns * 92.0 + maxi(0, bid_controls.columns - 1) * 8.0
	bid_controls.anchor_left = 0.5
	bid_controls.anchor_right = 0.5
	bid_controls.offset_left = -width / 2.0
	bid_controls.offset_right = width / 2.0
	var rows := maxi(1, ceili(float(option_count) / bid_controls.columns))
	var height := rows * 46.0 + (rows - 1) * 8.0
	bid_controls.offset_top = -194.0 - height
	bid_controls.offset_bottom = -194.0


func _refresh_bid_controls() -> void:
	_clear_children(bid_controls)

	if is_bug_report_review_mode:
		_add_bug_report_timeline_controls()
		return

	if (
		is_processing_automatic_actions
		or game.current_round.state != Round.State.BIDDING
		or game.current_round.current_player_index != HUMAN_PLAYER_INDEX
	):
		return

	_configure_bid_controls_layout(game.current_round.cards_per_player + 1)
	for bid in game.current_round.cards_per_player + 1:
		var bid_button := Button.new()
		bid_button.text = str(bid)
		var bid_button_size := Vector2(120.0, 72.0) if mobile_table_layout else Vector2(92.0, 46.0)
		bid_button.custom_minimum_size = bid_button_size
		_apply_compact_table_action_button_style(bid_button, bid_button_size.y)
		bid_button.add_theme_font_size_override("font_size", 30 if mobile_table_layout else 18)
		bid_button.disabled = not game.current_round.can_place_bid(HUMAN_PLAYER_INDEX, bid)
		bid_button.pressed.connect(_on_bid_pressed.bind(bid))
		bid_controls.add_child(bid_button)


func _add_bug_report_timeline_controls() -> void:
	if bug_report_review_timeline.is_empty():
		return

	var previous_button := Button.new()
	previous_button.text = "← Предыдущее"
	previous_button.custom_minimum_size = Vector2(150.0, 40.0)
	_apply_table_action_button_style(previous_button)
	previous_button.disabled = bug_report_review_index <= 0
	previous_button.pressed.connect(_on_bug_report_timeline_previous_pressed)
	bid_controls.add_child(previous_button)

	var state_label := Label.new()
	var timeline_item: Dictionary = bug_report_review_timeline[bug_report_review_index]
	state_label.text = "%d/%d · %s" % [
		bug_report_review_index + 1,
		bug_report_review_timeline.size(),
		str(timeline_item.get("label", "Состояние"))
	]
	state_label.custom_minimum_size = Vector2(250.0, 40.0)
	state_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	state_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	state_label.clip_text = true
	state_label.tooltip_text = state_label.text
	state_label.add_theme_font_size_override("font_size", 15)
	state_label.add_theme_color_override("font_color", Color(0.92, 0.87, 0.66, 1.0))
	bid_controls.add_child(state_label)

	var next_button := Button.new()
	next_button.text = "Следующее →"
	next_button.custom_minimum_size = Vector2(150.0, 40.0)
	_apply_table_action_button_style(next_button)
	next_button.disabled = bug_report_review_index >= bug_report_review_timeline.size() - 1
	next_button.pressed.connect(_on_bug_report_timeline_next_pressed)
	bid_controls.add_child(next_button)


func _refresh_joker_controls() -> void:
	_clear_children(joker_controls)

	if pending_joker_card == null:
		# Верхний слой выбора Джокера не должен перекрывать обычные кнопки,
		# когда игрок ещё не выбирает его условие.
		joker_controls.visible = false
		joker_controls.mouse_filter = Control.MOUSE_FILTER_IGNORE
		return

	joker_controls.visible = true
	joker_controls.mouse_filter = Control.MOUSE_FILTER_IGNORE if is_bug_report_review_mode else Control.MOUSE_FILTER_STOP
	_place_joker_controls()

	if game.active_trick == null:
		if pending_joker_suit < 0:
			for suit in Card.Suit.values():
				var suit_label := _get_localized_suit_name(suit) if mobile_table_layout else _get_suit_symbol(suit)
				_add_joker_suit_button(tr("JOKER_DECLARE_SUIT") % suit_label, suit)
			_add_joker_cancel_button()
			return

		var suit_symbol := _get_localized_suit_name(pending_joker_suit) if mobile_table_layout else _get_suit_symbol(pending_joker_suit)
		_add_joker_choice_button("%s: %s" % [suit_symbol, tr("JOKER_TAKES")], Trick.JokerMode.JOKER_WINS, pending_joker_suit)
		_add_joker_choice_button(tr("JOKER_HIGH_TAKES") % suit_symbol, Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS, pending_joker_suit)
		_add_joker_choice_button(tr("JOKER_LOW_TAKES") % suit_symbol, Trick.JokerMode.LOWEST_DECLARED_CARD_WINS, pending_joker_suit)
		_add_joker_choice_button(tr("JOKER_PLAY_HIGH_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, pending_joker_suit, Trick.ForcedCardRank.HIGHEST)
		_add_joker_choice_button(tr("JOKER_PLAY_LOW_TAKES") % suit_symbol, Trick.JokerMode.JOKER_WINS, pending_joker_suit, Trick.ForcedCardRank.LOWEST)
		_add_joker_choice_button(tr("JOKER_PLAY_HIGH_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, pending_joker_suit, Trick.ForcedCardRank.HIGHEST)
		_add_joker_choice_button(tr("JOKER_PLAY_LOW_NOT_TAKES") % suit_symbol, Trick.JokerMode.NORMAL_CARD_WINS, pending_joker_suit, Trick.ForcedCardRank.LOWEST)
		_add_joker_suit_button(tr("JOKER_CHOOSE_OTHER_SUIT"), -1)
		_add_joker_cancel_button()
	else:
		_add_joker_choice_button(tr("JOKER_TAKES"), Trick.JokerMode.JOKER_WINS)
		_add_joker_choice_button(tr("JOKER_DISCARD"), Trick.JokerMode.NORMAL_CARD_WINS)
		_add_joker_cancel_button()


func _place_joker_controls() -> void:
	var is_leading_joker_choice := pending_joker_card != null and game.active_trick == null

	if mobile_table_layout:
		# Выбор Джокера показываем в свободной центральной зоне стола.
		# Так он не пересекает ни верхнего/левого игрока, ни локальную панель.
		if is_leading_joker_choice and pending_joker_suit < 0:
			joker_controls.columns = 3
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -440.0, 270.0, 440.0, 430.0)
		elif is_leading_joker_choice:
			joker_controls.columns = 2
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -440.0, 230.0, 440.0, 630.0)
		else:
			joker_controls.columns = 3
			_set_control_layout(joker_controls, 0.5, 0.0, 0.5, 0.0, -570.0, 540.0, 570.0, 632.0)
		return
	if is_leading_joker_choice:
		joker_controls.columns = 1
		_set_control_layout(joker_controls, 0.0, 1.0, 0.0, 1.0, 64.0, -510.0, 444.0, -128.0)
		return

	joker_controls.columns = 3
	_set_control_layout(joker_controls, 0.5, 1.0, 0.5, 1.0, -390.0, -270.0, 390.0, -218.0)


func _refresh_hand() -> void:
	_clear_children(hand_container)
	_sync_local_premove_scope()

	if _is_dark_round() and not game.cards_are_dealt:
		var hidden_cards_label := Label.new()
		hidden_cards_label.text = tr("HAND_HIDDEN_DARK")
		hidden_cards_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hidden_cards_label.add_theme_font_size_override("font_size", 16)
		hand_container.add_child(hidden_cards_label)
		return

	var human_player := game.players[HUMAN_PLAYER_INDEX]
	var displayed_cards := _sort_cards_for_display(human_player.hand, game.current_round.trump, hand_sort_mode)
	var is_human_turn := _is_human_turn()
	var can_prepare_premove := _can_prepare_local_premove()

	for display_index in displayed_cards.size():
		var card: Card = displayed_cards[display_index]
		var card_view := CardView.new()
		card_view.set_card(card)
		if mobile_table_layout:
			card_view.set_card_size(PhoneTable.HAND_CARD)
		card_view.set_hand_presentation(display_index, displayed_cards.size())
		var card_is_available := _is_card_available_to_human(card)
		var card_is_interactive := (
			not is_bug_report_review_mode
			and pending_joker_card == null
			and card_is_available
			and (is_human_turn or can_prepare_premove)
		)
		card_view.set_interactive(
			card_is_interactive,
			not card_is_interactive
		)
		var show_availability_hint := (is_human_turn or can_prepare_premove) and pending_joker_card == null
		card_view.set_availability_hint(
			show_availability_hint and card_is_available,
			show_availability_hint and not card_is_available
		)
		if card == local_premove_card:
			card_view.set_status(tr("HAND_PREMOVE_SELECTED"))
		elif card == local_premove_candidate:
			card_view.set_status(tr("HAND_PREMOVE_CONFIRM"))
		card_view.card_pressed.connect(_on_card_pressed)
		hand_container.add_child(card_view)
		_configure_mobile_hand_card(card_view)
	PhoneTable.hand(self)


func _refresh_hand_sort_controls() -> void:
	hand_sort_by_suit_button.disabled = is_bug_report_review_mode or is_processing_automatic_actions or hand_sort_mode == HandSortMode.BY_SUIT
	hand_sort_trumps_left_button.disabled = is_bug_report_review_mode or is_processing_automatic_actions or hand_sort_mode == HandSortMode.TRUMPS_LEFT
	if is_instance_valid(mobile_sort_button):
		mobile_sort_button.disabled = is_bug_report_review_mode or is_processing_automatic_actions


func _sort_cards_for_display(
	cards: Array[Card],
	trump: Round.TrumpSuit,
	sort_mode: HandSortMode
) -> Array[Card]:
	var displayed_cards: Array[Card] = cards.duplicate()
	displayed_cards.sort_custom(func(left: Card, right: Card) -> bool:
		return _is_display_card_before(left, right, trump, sort_mode)
	)
	return displayed_cards


func _is_display_card_before(
	left: Card,
	right: Card,
	trump: Round.TrumpSuit,
	sort_mode: HandSortMode
) -> bool:
	if sort_mode == HandSortMode.TRUMPS_LEFT:
		var left_group: int = _get_display_card_group(left, trump)
		var right_group: int = _get_display_card_group(right, trump)
		if left_group != right_group:
			return left_group < right_group

	if left.suit != right.suit:
		return left.suit < right.suit

	if left.rank != right.rank:
		return left.rank < right.rank

	return left.is_joker and not right.is_joker


func _get_display_card_group(card: Card, trump: Round.TrumpSuit) -> int:
	if card.is_joker:
		return 0

	if trump != Round.TrumpSuit.NONE and card.suit == trump:
		return 1

	return 2


func _refresh_undo_button() -> void:
	undo_button.disabled = not _can_request_undo()
	undo_button.tooltip_text = (
		"За это решение можно запросить ещё %d возврат(а)." % (UNDO_REQUESTS_PER_DECISION_LIMIT - undo_requests_for_current_decision)
		if not undo_button.disabled
		else "Возврат сейчас недоступен. На одно твоё решение даётся не больше двух запросов."
	)


func _can_request_undo() -> bool:
	return (
		not is_bug_report_review_mode
		and not is_processing_automatic_actions
		and not is_undo_vote_in_progress
		and not test_checkpoints.is_empty()
		and undo_requests_for_current_decision < UNDO_REQUESTS_PER_DECISION_LIMIT
		and game.current_round.state != Round.State.FINISHED
	)


func _reset_undo_vote_states() -> void:
	undo_vote_states.resize(PLAYER_NAMES.size())
	undo_vote_states.fill(UndoVoteState.NONE)
	_refresh_undo_vote_badges()


func _refresh_undo_vote_badges() -> void:
	for player_index in undo_vote_badges.size():
		var vote_state: int = undo_vote_states[player_index] if player_index < undo_vote_states.size() else UndoVoteState.NONE
		var vote_badge := undo_vote_badges[player_index]
		vote_badge.visible = player_index != HUMAN_PLAYER_INDEX and vote_state != UndoVoteState.NONE
		if not vote_badge.visible:
			continue

		var is_approved := vote_state == UndoVoteState.APPROVED
		vote_badge.add_theme_stylebox_override("panel", undo_vote_approved_style if is_approved else undo_vote_rejected_style)
		undo_vote_labels[player_index].text = "✓" if is_approved else "✕"
		undo_vote_labels[player_index].add_theme_color_override(
			"font_color",
			Color(0.9, 1.0, 0.86, 1.0) if is_approved else Color(1.0, 0.9, 0.86, 1.0)
		)
		vote_badge.tooltip_text = "Согласен вернуть ход" if is_approved else "Не согласен вернуть ход"


func _create_player_panels(total: int = 4) -> void:
	for player_index in range(player_panels.size(), total):
		var panel := PanelContainer.new()
		_place_player_panel(panel, player_index)

		var content := VBoxContainer.new()
		content.add_theme_constant_override("separation", 2)
		panel.add_child(content)

		var name_label := Label.new()
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 19)
		name_label.add_theme_color_override("font_color", Color(0.95, 0.97, 0.93, 1.0))
		content.add_child(name_label)

		var stats_label := RichTextLabel.new()
		stats_label.bbcode_enabled = true
		stats_label.fit_content = true
		stats_label.scroll_active = false
		stats_label.autowrap_mode = TextServer.AUTOWRAP_OFF
		stats_label.custom_minimum_size = Vector2(0.0, 38.0 if mobile_table_layout else 32.0)
		stats_label.add_theme_font_size_override("normal_font_size", 19 if mobile_table_layout else 17)
		stats_label.add_theme_color_override("font_color", Color(0.82, 0.88, 0.82, 1.0))
		content.add_child(stats_label)

		var score_label := Label.new()
		score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		score_label.add_theme_font_size_override("font_size", 21 if mobile_table_layout else 19)
		score_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		score_label.add_theme_color_override("font_color", Color(0.97, 0.84, 0.38, 1.0))
		content.add_child(score_label)
		players_container.add_child(panel)
		player_labels.append(name_label)
		player_stats_labels.append(stats_label)
		player_score_labels.append(score_label)
		player_panels.append(panel)


func _create_trick_slots(total: int = 4) -> void:
	for player_index in range(trick_card_views.size(), total):
		var card_view := CardView.new()
		card_view.set_card_size(PhoneTable.TABLE_CARD if mobile_table_layout else Vector2(108.0, 132.0))
		card_view.set_interactive(false, false)
		card_view.set_table_presentation(player_index)
		_place_trick_slot(card_view, player_index)
		card_view.visible = false
		trick_slots.add_child(card_view)
		trick_card_views.append(card_view)


func _create_bot_card_backs(total: int = 4) -> void:
	for player_index in range(bot_card_back_holders.size() + 1, total):
		var holder := Control.new()
		holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_place_bot_card_back_holder(holder, player_index)

		for card_index in 3:
			var card_back := PanelContainer.new()
			card_back.position = Vector2(float(card_index * (18 if mobile_table_layout else 14)), 0.0)
			card_back.size = Vector2(48.0, 68.0) if mobile_table_layout else Vector2(38.0, 54.0)
			card_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
			card_back.add_theme_stylebox_override("panel", card_back_style)

			if not _add_card_back_artwork(card_back):
				var ornament := Label.new()
				ornament.text = "✦"
				ornament.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				ornament.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
				ornament.add_theme_color_override("font_color", Color(0.9, 0.73, 0.31, 1.0))
				ornament.add_theme_font_size_override("font_size", 22)
				card_back.add_child(ornament)
			holder.add_child(card_back)

		players_container.add_child(holder)
		bot_card_back_holders.append(holder)


func _place_bot_card_back_holder(holder: Control, player_index: int) -> void:
	if player_index < 0 or player_index > 3:
		return
	if mobile_table_layout:
		PhoneTable.backs(self, holder, player_index)
		return
	match player_index:
		1:
			_set_control_layout(holder, 0.0, 0.0, 0.0, 0.0, 440.0, 462.0, 532.0, 518.0)
		2:
			_set_control_layout(holder, 0.5, 0.0, 0.5, 0.0, 130.0, 112.0, 222.0, 168.0)
		3:
			_set_control_layout(holder, 1.0, 0.0, 1.0, 0.0, -392.0, 462.0, -300.0, 518.0)


func _refresh_bot_card_backs() -> void:
	for holder_index in bot_card_back_holders.size():
		var holder := bot_card_back_holders[holder_index]
		var player_index: int = holder_index + 1
		if player_index >= game.players.size():
			holder.visible = false
			continue
		var visible_card_count: int = mini(3, game.players[player_index].hand.size())
		holder.visible = visible_card_count > 0

		for card_index in holder.get_child_count():
			var card_back: Control = holder.get_child(card_index) as Control
			if card_back != null:
				card_back.visible = card_index < visible_card_count


func _create_deck_visual() -> void:
	for card_index in 3:
		var card_back := PanelContainer.new()
		card_back.position = Vector2(float(card_index * (10 if mobile_table_layout else 8)), 8.0)
		card_back.size = Vector2(72.0, 100.0) if mobile_table_layout else Vector2(58.0, 78.0)
		card_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
		card_back.add_theme_stylebox_override("panel", card_back_style)

		if not _add_card_back_artwork(card_back):
			var ornament := Label.new()
			ornament.text = "✦"
			ornament.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			ornament.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			ornament.add_theme_color_override("font_color", Color(0.9, 0.73, 0.31, 1.0))
			ornament.add_theme_font_size_override("font_size", 24)
			card_back.add_child(ornament)
		deck_visual.add_child(card_back)
		deck_back_panels.append(card_back)

	deck_trump_panel = PanelContainer.new()
	deck_trump_panel.position = Vector2(70.0, 20.0) if mobile_table_layout else Vector2(54.0, 20.0)
	deck_trump_panel.size = Vector2(82.0, 118.0) if mobile_table_layout else Vector2(64.0, 96.0)
	deck_trump_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	deck_trump_panel.add_theme_stylebox_override("panel", deck_trump_card_style)

	deck_trump_artwork = TextureRect.new()
	deck_trump_artwork.set_anchors_preset(Control.PRESET_FULL_RECT)
	deck_trump_artwork.offset_left = 4.0
	deck_trump_artwork.offset_top = 4.0
	deck_trump_artwork.offset_right = -4.0
	deck_trump_artwork.offset_bottom = -4.0
	deck_trump_artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	deck_trump_artwork.stretch_mode = TextureRect.STRETCH_SCALE
	deck_trump_artwork.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	deck_trump_artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	deck_trump_artwork.visible = false
	deck_trump_panel.add_child(deck_trump_artwork)

	deck_trump_label = Label.new()
	deck_trump_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	deck_trump_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	deck_trump_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	deck_trump_panel.add_child(deck_trump_label)
	deck_visual.add_child(deck_trump_panel)

	deck_caption_label = Label.new()
	deck_caption_label.position = Vector2(-66.0, 146.0) if mobile_table_layout else Vector2(-48.0, 120.0)
	deck_caption_label.size = Vector2(286.0, 30.0) if mobile_table_layout else Vector2(220.0, 24.0)
	deck_caption_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	deck_caption_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	deck_caption_label.add_theme_color_override("font_color", Color(0.85, 0.95, 0.88, 1.0))
	deck_caption_label.add_theme_font_size_override("font_size", 16 if mobile_table_layout else 13)
	deck_visual.add_child(deck_caption_label)


func _refresh_deck_visual() -> void:
	deck_visual.visible = game.current_round.state != Round.State.SETUP
	if not deck_visual.visible:
		return

	var has_open_trump := game.trump_card != null
	var visible_deck_cards := mini(3, game.deck.cards_left()) if has_open_trump else 0

	for card_index in deck_back_panels.size():
		deck_back_panels[card_index].visible = card_index < visible_deck_cards

	if has_open_trump:
		_show_open_trump_card_frame()
		var trump_card := game.trump_card
		var trump_texture: Texture2D = CardArtworkResource.get_face_texture(trump_card)
		deck_trump_artwork.texture = trump_texture
		deck_trump_artwork.visible = trump_texture != null
		deck_trump_label.visible = trump_texture == null
		deck_trump_label.text = _get_localized_card_name(trump_card)
		deck_trump_label.add_theme_font_size_override("font_size", 17)
		deck_trump_label.add_theme_color_override(
			"font_color",
			Color(0.74, 0.08, 0.06, 1.0) if trump_card.suit == Card.Suit.HEARTS or trump_card.suit == Card.Suit.DIAMONDS else Color(0.08, 0.08, 0.07, 1.0)
		)
		deck_trump_panel.tooltip_text = tr("TRUMP_CARD_TOOLTIP")
		deck_caption_label.text = (
			tr("DECK_OPEN_JOKER")
			if trump_card.is_joker
			else tr("DECK_OPEN_TRUMP") % game.deck.cards_left()
		)
		return

	var trump_name := _get_localized_trump_name(game.current_round.trump)
	_show_scheduled_trump_suit_marker(game.current_round.trump)
	deck_trump_panel.tooltip_text = (
		tr("TRUMP_NONE_TOOLTIP")
		if game.current_round.trump == Round.TrumpSuit.NONE
		else tr("TRUMP_MARKER_TOOLTIP")
	)
	deck_caption_label.text = tr("TRUMP_NO_SUIT") if game.current_round.trump == Round.TrumpSuit.NONE else tr("TRUMP_MARKER") % trump_name


func _show_open_trump_card_frame() -> void:
	deck_trump_panel.position = Vector2(70.0, 20.0) if mobile_table_layout else Vector2(54.0, 20.0)
	deck_trump_panel.size = Vector2(82.0, 118.0) if mobile_table_layout else Vector2(64.0, 96.0)
	deck_trump_panel.add_theme_stylebox_override("panel", deck_trump_card_style)
	deck_trump_label.remove_theme_constant_override("outline_size")
	deck_trump_label.remove_theme_color_override("font_outline_color")


func _show_scheduled_trump_suit_marker(trump: int) -> void:
	deck_trump_panel.position = Vector2(74.0, 38.0) if mobile_table_layout else Vector2(54.0, 34.0)
	deck_trump_panel.size = Vector2(78.0, 78.0) if mobile_table_layout else Vector2(64.0, 64.0)
	deck_trump_panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	var suit_icon_path := _get_suit_icon_path(_get_trump_name_from_suit(trump))
	deck_trump_artwork.texture = load(suit_icon_path) if not suit_icon_path.is_empty() else null
	deck_trump_artwork.visible = not suit_icon_path.is_empty()
	deck_trump_label.visible = suit_icon_path.is_empty()
	deck_trump_label.add_theme_font_override("font", ThemeDB.fallback_font)
	deck_trump_label.text = "—"
	deck_trump_label.add_theme_font_size_override("font_size", 56 if mobile_table_layout else 48)
	deck_trump_label.add_theme_color_override(
		"font_color",
		Color(0.92, 0.1, 0.08, 1.0)
		if trump == Round.TrumpSuit.HEARTS or trump == Round.TrumpSuit.DIAMONDS
		else Color(0.035, 0.045, 0.04, 1.0)
	)
	deck_trump_label.add_theme_color_override("font_outline_color", Color(0.96, 0.91, 0.72, 0.96))
	deck_trump_label.add_theme_constant_override("outline_size", 6)


func _add_card_back_artwork(card_back: Control) -> bool:
	var back_texture: Texture2D = CardArtworkResource.get_back_texture()
	if back_texture == null:
		return false

	var texture_rect := TextureRect.new()
	texture_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	texture_rect.offset_left = 2.0
	texture_rect.offset_top = 2.0
	texture_rect.offset_right = -2.0
	texture_rect.offset_bottom = -2.0
	texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_rect.stretch_mode = TextureRect.STRETCH_SCALE
	texture_rect.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	texture_rect.texture = back_texture
	texture_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card_back.add_child(texture_rect)
	return true


func _create_table_markers() -> void:
	dealer_marker = _create_table_marker("D", tr("DEALER_TOOLTIP"), dealer_marker_style, 18)
	lead_marker = _create_table_marker(tr("LEAD_MARKER"), tr("LEAD_TOOLTIP"), lead_marker_style, 14)
	players_container.add_child(dealer_marker)
	players_container.add_child(lead_marker)


func _create_social_controls_container() -> void:
	social_controls_container = VBoxContainer.new()
	social_controls_container.name = "SocialControls"
	social_controls_container.alignment = BoxContainer.ALIGNMENT_CENTER
	social_controls_container.add_theme_constant_override("separation", 2)
	social_controls_container.mouse_filter = Control.MOUSE_FILTER_IGNORE
	social_controls_container.z_as_relative = false
	social_controls_container.z_index = 91
	_set_control_layout(
		social_controls_container,
		0.5,
		1.0,
		0.5,
		1.0,
		238.0 if mobile_table_layout else 112.0,
		-462.0 if mobile_table_layout else -405.0,
		350.0 if mobile_table_layout else 148.0,
		-334.0 if mobile_table_layout else -299.0
	)
	players_container.add_child(social_controls_container)


func _create_chat_controls() -> void:
	chat_toggle_button = Button.new()
	chat_toggle_button.name = "ChatToggleButton"
	chat_toggle_button.text = "Чат" if mobile_table_layout else "💬"
	chat_toggle_button.tooltip_text = tr("CHAT_OPEN")
	chat_toggle_button.visible = false
	chat_toggle_button.z_index = 30
	chat_toggle_button.mouse_filter = Control.MOUSE_FILTER_STOP
	chat_toggle_button.custom_minimum_size = Vector2(112.0, 42.0) if mobile_table_layout else Vector2(36.0, 34.0)
	chat_toggle_button.add_theme_font_size_override("font_size", 15 if mobile_table_layout else 19)
	_apply_bare_social_icon_button_style(chat_toggle_button)
	chat_toggle_button.pressed.connect(_on_chat_toggle_pressed)
	social_controls_container.add_child(chat_toggle_button)

	chat_notification_badge = PanelContainer.new()
	chat_notification_badge.name = "ChatNotificationBadge"
	chat_notification_badge.visible = false
	chat_notification_badge.z_index = 42
	chat_notification_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	chat_notification_badge.pivot_offset = Vector2(30.0, 30.0)
	chat_notification_badge.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.04, 0.1, 0.07, 0.96), Color(0.97, 0.76, 0.28, 1.0), 2, 12, 5)
	)
	# When the chat is closed, keep the short notification in its usual
	# lower-right lane instead of pulling the player's attention to the header.
	_set_control_layout(chat_notification_badge, 1.0, 1.0, 1.0, 1.0, -82.0, -82.0, -22.0, -22.0)
	var notification_icon := Label.new()
	notification_icon.text = "✉"
	notification_icon.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	notification_icon.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	notification_icon.add_theme_font_size_override("font_size", 29)
	notification_icon.add_theme_color_override("font_color", Color(1.0, 0.9, 0.52, 1.0))
	chat_notification_badge.add_child(notification_icon)
	players_container.add_child(chat_notification_badge)

	chat_panel = PanelContainer.new()
	chat_panel.name = "NetworkChatPanel"
	chat_panel.visible = false
	chat_panel.z_as_relative = false
	chat_panel.z_index = 93
	chat_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var chat_style := _create_flat_style(Color(0.965, 0.95, 0.89, 0.985), Color(0.45, 0.31, 0.12, 0.92), 2, 10, 4)
	chat_style.content_margin_left = 12.0
	chat_style.content_margin_top = 10.0
	chat_style.content_margin_right = 12.0
	chat_style.content_margin_bottom = 10.0
	chat_panel.add_theme_stylebox_override("panel", chat_style)
	# Keep the room chat in the free lower-right lane. Even a nine-card hand
	# remains centred to the left of this panel at the 1920×1080 design size.
	_set_control_layout(chat_panel, 1.0, 1.0, 1.0, 1.0, -410.0, -348.0, -20.0, -20.0)
	players_container.add_child(chat_panel)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 7)
	chat_panel.add_child(content)

	var header := HBoxContainer.new()
	content.add_child(header)
	var title := Label.new()
	title.name = "ChatTitle"
	title.text = tr("CHAT_TITLE")
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_font_size_override("font_size", 17)
	title.add_theme_color_override("font_color", Color(0.24, 0.16, 0.055, 1.0))
	header.add_child(title)
	var close_button := Button.new()
	close_button.text = "×"
	close_button.tooltip_text = "Закрыть чат"
	close_button.custom_minimum_size = Vector2(32.0, 28.0)
	close_button.add_theme_font_size_override("font_size", 22)
	_apply_bare_social_icon_button_style(close_button)
	close_button.add_theme_color_override("font_color", Color(0.17, 0.19, 0.16, 1.0))
	close_button.add_theme_color_override("font_hover_color", Color(0.66, 0.16, 0.12, 1.0))
	close_button.add_theme_color_override("font_pressed_color", Color(0.46, 0.1, 0.08, 1.0))
	close_button.pressed.connect(_close_chat_panel)
	header.add_child(close_button)

	chat_messages_scroll = ScrollContainer.new()
	chat_messages_scroll.name = "ChatMessagesScroll"
	chat_messages_scroll.custom_minimum_size = Vector2(0.0, 166.0)
	chat_messages_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	chat_messages_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	content.add_child(chat_messages_scroll)
	_apply_minimal_scrollbar_style(chat_messages_scroll)
	chat_messages_container = VBoxContainer.new()
	chat_messages_container.name = "ChatMessages"
	chat_messages_container.custom_minimum_size = Vector2(340.0, 0.0)
	chat_messages_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chat_messages_container.add_theme_constant_override("separation", 5)
	chat_messages_scroll.add_child(chat_messages_container)

	var input_row := HBoxContainer.new()
	input_row.add_theme_constant_override("separation", 7)
	content.add_child(input_row)
	chat_input = LineEdit.new()
	chat_input.name = "ChatInput"
	chat_input.placeholder_text = tr("CHAT_PLACEHOLDER")
	chat_input.max_length = NetworkHost.CHAT_MESSAGE_MAX_LENGTH
	chat_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chat_input.custom_minimum_size = Vector2(0.0, 38.0)
	chat_input.add_theme_font_size_override("font_size", 15)
	chat_input.add_theme_color_override("font_color", Color(0.08, 0.09, 0.075, 1.0))
	chat_input.add_theme_color_override("font_placeholder_color", Color(0.38, 0.4, 0.36, 0.9))
	chat_input.add_theme_color_override("caret_color", Color(0.22, 0.16, 0.07, 1.0))
	var chat_input_style := _create_flat_style(Color(1.0, 0.992, 0.96, 1.0), Color(0.38, 0.3, 0.17, 0.9), 1, 6, 1)
	chat_input_style.content_margin_left = 8.0
	chat_input_style.content_margin_right = 8.0
	chat_input.add_theme_stylebox_override("normal", chat_input_style)
	var chat_input_focus_style := chat_input_style.duplicate() as StyleBoxFlat
	chat_input_focus_style.border_color = Color(0.72, 0.49, 0.12, 1.0)
	chat_input_focus_style.set_border_width_all(2)
	chat_input.add_theme_stylebox_override("focus", chat_input_focus_style)
	chat_input.text_submitted.connect(_on_chat_text_submitted)
	input_row.add_child(chat_input)
	chat_send_button = Button.new()
	chat_send_button.name = "ChatSendButton"
	chat_send_button.text = tr("CHAT_SEND")
	chat_send_button.custom_minimum_size = Vector2(94.0, 38.0)
	chat_send_button.add_theme_font_size_override("font_size", 14)
	_apply_table_action_button_style(chat_send_button)
	chat_send_button.pressed.connect(_on_chat_send_pressed)
	input_row.add_child(chat_send_button)

	chat_status_label = Label.new()
	chat_status_label.text = tr("CHAT_LIMIT")
	chat_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	chat_status_label.add_theme_font_size_override("font_size", 12)
	chat_status_label.add_theme_color_override("font_color", Color(0.25, 0.34, 0.26, 1.0))
	content.add_child(chat_status_label)
	_refresh_network_chat_log()


func _can_show_network_chat() -> bool:
	return _is_steam_p2p_main_table_active() and not _get_network_main_snapshot().is_empty()


func _on_chat_toggle_pressed() -> void:
	if not _can_show_network_chat():
		return
	if chat_panel.visible:
		_close_chat_panel()
		return
	reaction_picker.visible = false
	_close_sticker_picker()
	soundpad_picker.visible = false
	chat_panel.visible = true
	chat_unread_count = 0
	_hide_chat_notification()
	_refresh_chat_controls()
	chat_input.grab_focus()
	call_deferred("_scroll_network_chat_to_bottom")


func _close_chat_panel() -> void:
	if is_instance_valid(chat_panel):
		chat_panel.visible = false
	_refresh_chat_controls()


func _on_chat_text_submitted(_submitted_text: String) -> void:
	_on_chat_send_pressed()


func _on_chat_send_pressed() -> void:
	if not _can_show_network_chat() or not is_instance_valid(chat_input):
		return
	var message := chat_input.text.replace("\r", " ").replace("\n", " ").replace("\t", " ").strip_edges()
	if message.is_empty():
		chat_status_label.text = tr("CHAT_ENTER_MESSAGE")
		return
	var now := Time.get_ticks_msec()
	if now < chat_next_send_milliseconds:
		chat_status_label.text = tr("CHAT_TOO_FAST")
		return
	if _submit_network_social_action({"kind": "chat", "message": message}):
		chat_input.clear()
		chat_next_send_milliseconds = now + CHAT_LOCAL_SEND_COOLDOWN_MILLISECONDS
		chat_status_label.text = tr("CHAT_SENT")
	else:
		chat_status_label.text = tr("CHAT_SEND_FAILED")


func _rebuild_network_chat_messages(events: Array, snapshot: Dictionary) -> void:
	network_chat_messages.clear()
	var players_by_index := _get_network_players_by_index(snapshot)
	for event_variant in events:
		if not (event_variant is Dictionary):
			continue
		var event: Dictionary = event_variant
		if str(event.get("kind", "")) != "chat":
			continue
		var actor_player_index := int(event.get("actor_player_index", -1))
		var player_name := "Игрок %d" % (actor_player_index + 1)
		if players_by_index.has(actor_player_index):
			player_name = str((players_by_index[actor_player_index] as Dictionary).get("display_name", player_name))
		_append_network_chat_message(event, player_name, false)
	chat_unread_count = 0
	_refresh_network_chat_log()


func _append_network_chat_message(event: Dictionary, player_name: String, refresh_log := true) -> void:
	var event_id := int(event.get("event_id", -1))
	for message_data in network_chat_messages:
		if int(message_data.get("event_id", -2)) == event_id:
			return
	network_chat_messages.append({
		"event_id": event_id,
		"actor_player_index": int(event.get("actor_player_index", -1)),
		"player_name": player_name,
		"message": str(event.get("message", ""))
	})
	while network_chat_messages.size() > CHAT_VISIBLE_MESSAGE_LIMIT:
		network_chat_messages.pop_front()
	if refresh_log:
		_refresh_network_chat_log()


func _refresh_network_chat_log() -> void:
	if not is_instance_valid(chat_messages_container):
		return
	_clear_children(chat_messages_container)
	if network_chat_messages.is_empty():
		var empty_label := Label.new()
		empty_label.text = tr("CHAT_EMPTY")
		empty_label.add_theme_font_size_override("font_size", 14)
		empty_label.add_theme_color_override("font_color", Color(0.3, 0.34, 0.29, 1.0))
		chat_messages_container.add_child(empty_label)
		return
	for message_data in network_chat_messages:
		var message_label := Label.new()
		message_label.text = "%s: %s" % [
			str(message_data.get("player_name", "Игрок")),
			str(message_data.get("message", ""))
		]
		message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		message_label.add_theme_font_size_override("font_size", 14)
		message_label.add_theme_color_override("font_color", Color(0.08, 0.09, 0.075, 1.0))
		chat_messages_container.add_child(message_label)
	call_deferred("_scroll_network_chat_to_bottom")


func _scroll_network_chat_to_bottom() -> void:
	if not is_instance_valid(chat_messages_scroll):
		return
	await get_tree().process_frame
	if is_instance_valid(chat_messages_scroll):
		chat_messages_scroll.scroll_vertical = roundi(chat_messages_scroll.get_v_scroll_bar().max_value)


func _show_chat_notification() -> void:
	if not is_instance_valid(chat_notification_badge):
		return
	if is_instance_valid(chat_notification_tween):
		chat_notification_tween.kill()
	chat_notification_badge.visible = true
	chat_notification_badge.modulate = Color.WHITE
	chat_notification_badge.scale = Vector2(0.72, 0.72)
	chat_notification_tween = create_tween()
	chat_notification_tween.tween_property(chat_notification_badge, "scale", Vector2(1.08, 1.08), 0.16).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	chat_notification_tween.tween_property(chat_notification_badge, "scale", Vector2.ONE, 0.12).set_trans(Tween.TRANS_SINE)
	chat_notification_tween.tween_interval(maxf(0.0, CHAT_NOTIFICATION_DISPLAY_DURATION - 0.46))
	chat_notification_tween.tween_property(chat_notification_badge, "modulate:a", 0.0, 0.18)
	chat_notification_tween.tween_callback(_hide_chat_notification)


func _hide_chat_notification() -> void:
	if is_instance_valid(chat_notification_badge):
		chat_notification_badge.visible = false


func _refresh_chat_controls() -> void:
	if not is_instance_valid(chat_toggle_button) or not is_instance_valid(chat_panel):
		return
	var can_show := _can_show_network_chat()
	chat_toggle_button.visible = can_show
	if can_show and not network_chat_was_available:
		chat_panel.visible = true
		chat_unread_count = 0
	elif not can_show:
		chat_panel.visible = false
		_hide_chat_notification()
	network_chat_was_available = can_show
	chat_toggle_button.text = "Чат" if mobile_table_layout else "💬" if chat_unread_count <= 0 else "💬 %d" % chat_unread_count
	chat_toggle_button.tooltip_text = (
		"Чат стола · новых сообщений: %d" % chat_unread_count
		if chat_unread_count > 0
		else "Открыть чат стола"
	)
	if is_instance_valid(chat_input):
		chat_input.editable = can_show
	if is_instance_valid(chat_send_button):
		chat_send_button.disabled = not can_show


func _get_social_emoji_texture(symbol: String) -> Texture2D:
	if social_emoji_texture_cache.has(symbol):
		return social_emoji_texture_cache[symbol] as Texture2D
	var texture_path := str(FLUENT_EMOJI_TEXTURE_PATHS.get(symbol, ""))
	if texture_path.is_empty():
		return null
	var texture := ResourceLoader.load(texture_path, "Texture2D") as Texture2D
	if texture != null:
		social_emoji_texture_cache[symbol] = texture
	return texture


func _create_social_emoji_shine_material() -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = SOCIAL_EMOJI_SHINE_SHADER_CODE
	var material := ShaderMaterial.new()
	material.shader = shader
	material.set_shader_parameter("shine_progress", -0.5)
	return material


func _apply_bare_social_icon_button_style(button: Button) -> void:
	# Text and texture icons must share the same centre in the social stack.
	button.alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if mobile_table_layout:
		button.flat = false
		button.add_theme_stylebox_override("normal", _create_flat_style(Color(0.025, 0.11, 0.075, 0.98), Color(0.72, 0.5, 0.16, 0.95), 2, 8, 2))
		button.add_theme_stylebox_override("hover", _create_flat_style(Color(0.055, 0.2, 0.14, 1.0), Color(0.95, 0.72, 0.26, 1.0), 2, 8, 4))
		button.add_theme_stylebox_override("pressed", _create_flat_style(Color(0.02, 0.075, 0.05, 1.0), Color(0.95, 0.72, 0.26, 1.0), 2, 8, 1))
		button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
		button.add_theme_stylebox_override("disabled", _create_flat_style(Color(0.02, 0.06, 0.045, 0.8), Color(0.35, 0.3, 0.2, 0.7), 1, 8, 0))
	else:
		button.flat = true
		for state_name in [&"normal", &"hover", &"pressed", &"focus", &"disabled"]:
			button.add_theme_stylebox_override(state_name, StyleBoxEmpty.new())
	button.add_theme_color_override("icon_normal_color", Color.WHITE)
	button.add_theme_color_override("icon_hover_color", Color(1.15, 1.15, 1.08))
	button.add_theme_color_override("icon_pressed_color", Color(0.9, 0.82, 0.68))
	button.add_theme_color_override("font_hover_color", Color(1.0, 0.88, 0.48))
	button.add_theme_color_override("font_pressed_color", Color(0.92, 0.79, 0.4))
	button.mouse_entered.connect(_on_bare_social_icon_hover.bind(button, true))
	button.mouse_exited.connect(_on_bare_social_icon_hover.bind(button, false))


func _on_bare_social_icon_hover(button: Button, hovered: bool) -> void:
	if not is_instance_valid(button):
		return
	if mobile_table_layout:
		button.scale = Vector2.ONE
		return
	button.pivot_offset = button.size * 0.5
	button.scale = Vector2(1.1, 1.1) if hovered and not button.disabled else Vector2.ONE


func _create_reaction_controls() -> void:
	reaction_toggle_button = Button.new()
	reaction_toggle_button.text = tr("Смайлы") if mobile_table_layout else "☺"
	reaction_toggle_button.tooltip_text = tr("Реакции за столом")
	reaction_toggle_button.visible = false
	reaction_toggle_button.z_index = 30
	reaction_toggle_button.mouse_filter = Control.MOUSE_FILTER_STOP
	reaction_toggle_button.custom_minimum_size = Vector2(112.0, 42.0) if mobile_table_layout else Vector2(36.0, 34.0)
	reaction_toggle_button.add_theme_font_size_override("font_size", 15 if mobile_table_layout else 21)
	_apply_bare_social_icon_button_style(reaction_toggle_button)
	reaction_toggle_button.pressed.connect(_on_reaction_toggle_pressed)
	social_controls_container.add_child(reaction_toggle_button)

	reaction_picker = PanelContainer.new()
	reaction_picker.visible = false
	reaction_picker.z_as_relative = false
	reaction_picker.z_index = 93
	reaction_picker.mouse_filter = Control.MOUSE_FILTER_STOP
	reaction_picker.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.965, 0.95, 0.89, 0.99) if mobile_table_layout else Color(0.012, 0.075, 0.045, 0.96), Color(0.64, 0.47, 0.14, 0.96), 2, 10, 5)
	)
	_set_control_layout(reaction_picker, 0.5, 1.0, 0.5, 1.0, 360.0 if mobile_table_layout else 168.0, -454.0, 760.0 if mobile_table_layout else 492.0, -240.0 if mobile_table_layout else -256.0)

	var reaction_grid := GridContainer.new()
	reaction_grid.columns = 5
	reaction_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	reaction_grid.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	reaction_grid.add_theme_constant_override("h_separation", 4)
	reaction_grid.add_theme_constant_override("v_separation", 4)
	reaction_picker.add_child(reaction_grid)
	var reaction_tooltips := {
		"😄": "Смех",
		"😂": "До слёз",
		"🤣": "Катаюсь от смеха",
		"😍": "В восторге",
		"😘": "Воздушный поцелуй",
		"😎": "Круто",
		"🤔": "Задумался",
		"👏": "Аплодисменты",
		"😮": "Удивление",
		"😢": "Грусть",
		"😡": "Злюсь",
		"🤬": "Очень злюсь",
		"😈": "Коварный план",
		"🤡": "Ну ты клоун",
		"🤦": "Рукалицо",
		"🤷": "Не знаю",
		"👍": "Одобряю",
		"👎": "Не одобряю",
		"🔥": "Огонь",
		"🖕": "Средний палец"
	}
	for reaction in NetworkHost.NETWORK_REACTIONS:
		var reaction_button := Button.new()
		var reaction_texture := _get_social_emoji_texture(reaction)
		reaction_button.text = reaction if reaction_texture == null else ""
		reaction_button.icon = reaction_texture
		reaction_button.expand_icon = reaction_texture != null
		reaction_button.set_meta("social_tooltip_key", str(reaction_tooltips.get(reaction, "Отправить реакцию")))
		reaction_button.tooltip_text = tr(str(reaction_button.get_meta("social_tooltip_key")))
		reaction_button.custom_minimum_size = Vector2(56.0, 42.0)
		reaction_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		reaction_button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		reaction_button.add_theme_font_size_override("font_size", 24)
		reaction_button.add_theme_constant_override("icon_max_width", 34)
		_apply_bare_social_icon_button_style(reaction_button)
		reaction_button.pressed.connect(_on_reaction_selected.bind(reaction))
		reaction_grid.add_child(reaction_button)
	players_container.add_child(reaction_picker)

	reaction_bubble = PanelContainer.new()
	reaction_bubble.visible = false
	reaction_bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reaction_bubble.z_index = 31
	reaction_bubble.add_theme_stylebox_override(
		"panel",
		StyleBoxEmpty.new()
	)
	_set_control_layout(reaction_bubble, 0.5, 1.0, 0.5, 1.0, -48.0, -514.0, 48.0, -418.0)
	reaction_bubble.pivot_offset = Vector2(48.0, 48.0)

	var reaction_visual_root := Control.new()
	reaction_visual_root.custom_minimum_size = Vector2(82.0, 82.0)
	reaction_visual_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reaction_bubble.add_child(reaction_visual_root)

	reaction_bubble_shadow = TextureRect.new()
	reaction_bubble_shadow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	reaction_bubble_shadow.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	reaction_bubble_shadow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reaction_bubble_shadow.modulate = Color(0.0, 0.0, 0.0, 0.34)
	_set_control_layout(reaction_bubble_shadow, 0.0, 0.0, 1.0, 1.0, 5.0, 7.0, 5.0, 7.0)
	reaction_visual_root.add_child(reaction_bubble_shadow)

	reaction_bubble_image = TextureRect.new()
	reaction_bubble_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	reaction_bubble_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	reaction_bubble_image.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reaction_bubble_image.material = _create_social_emoji_shine_material()
	_set_control_layout(reaction_bubble_image, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
	reaction_visual_root.add_child(reaction_bubble_image)

	reaction_bubble_label = Label.new()
	reaction_bubble_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	reaction_bubble_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	reaction_bubble_label.add_theme_font_size_override("font_size", 42)
	reaction_bubble_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_set_control_layout(reaction_bubble_label, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
	reaction_visual_root.add_child(reaction_bubble_label)
	players_container.add_child(reaction_bubble)


func _on_reaction_toggle_pressed() -> void:
	if not _can_show_reaction_controls() or (not _is_steam_p2p_main_table_active() and not _is_social_action_ready(SocialAction.REACTION)):
		return

	_close_sticker_picker()
	soundpad_picker.visible = false
	reaction_picker.visible = not reaction_picker.visible
	if reaction_picker.visible:
		_fade_in_mobile_popup(reaction_picker)


func _on_reaction_selected(reaction: String) -> void:
	if not _can_show_reaction_controls():
		return
	if _is_steam_p2p_main_table_active():
		if not _try_consume_social_action(SocialAction.REACTION):
			return
		reaction_picker.visible = false
		_submit_network_social_action({"kind": "reaction", "reaction": reaction})
		return
	if not _try_consume_social_action(SocialAction.REACTION):
		return

	reaction_picker.visible = false
	_show_reaction_bubble(reaction, HUMAN_PLAYER_INDEX)


func _show_reaction_bubble(reaction: String, relative_slot: int) -> void:
	if (
		not is_instance_valid(reaction_bubble)
		or relative_slot < 0
		or relative_slot >= avatar_badges.size()
	):
		return
	var reaction_texture := _get_social_emoji_texture(reaction)
	reaction_bubble_image.texture = reaction_texture
	reaction_bubble_image.visible = reaction_texture != null
	reaction_bubble_shadow.texture = reaction_texture
	reaction_bubble_shadow.visible = reaction_texture != null
	reaction_bubble_label.text = reaction
	reaction_bubble_label.visible = reaction_texture == null
	reaction_bubble.visible = true
	reaction_bubble.modulate = Color.WHITE
	reaction_bubble.scale = Vector2(0.58, 0.58)
	reaction_bubble.rotation = deg_to_rad(-9.0)
	var badge_rect := avatar_badges[relative_slot].get_global_rect()
	reaction_bubble.global_position = badge_rect.get_center() - reaction_bubble.size * 0.5 + Vector2(0.0, -64.0)

	if is_instance_valid(reaction_bubble_tween):
		reaction_bubble_tween.kill()

	var start_position: Vector2 = reaction_bubble.position
	var shine_material := reaction_bubble_image.material as ShaderMaterial
	if shine_material != null:
		shine_material.set_shader_parameter("shine_progress", -0.5)
	reaction_bubble_tween = create_tween().set_parallel(true)
	reaction_bubble_tween.tween_property(reaction_bubble, "position", start_position + Vector2(0.0, -18.0), 0.3).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	reaction_bubble_tween.tween_property(reaction_bubble, "scale", Vector2(1.12, 1.12), 0.26).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	reaction_bubble_tween.tween_property(reaction_bubble, "rotation", deg_to_rad(4.0), 0.26).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	if shine_material != null:
		reaction_bubble_tween.tween_property(shine_material, "shader_parameter/shine_progress", 2.25, 0.5)
	reaction_bubble_tween.set_parallel(false)
	reaction_bubble_tween.tween_property(reaction_bubble, "scale", Vector2.ONE, 0.12)
	reaction_bubble_tween.parallel().tween_property(reaction_bubble, "rotation", 0.0, 0.12)
	reaction_bubble_tween.tween_interval(0.45)
	reaction_bubble_tween.tween_property(reaction_bubble, "modulate:a", 0.0, 0.22)
	reaction_bubble_tween.parallel().tween_property(reaction_bubble, "position", start_position + Vector2(0.0, -30.0), 0.22)
	reaction_bubble_tween.tween_callback(_hide_reaction_bubble)


func _hide_reaction_bubble() -> void:
	if is_instance_valid(reaction_bubble):
		reaction_bubble.visible = false


func _can_show_reaction_controls() -> bool:
	if is_instance_valid(first_turn_roll_panel) and first_turn_roll_panel.visible:
		return false
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		var round_data: Dictionary = snapshot.get("round", {})
		return (
			not snapshot.is_empty()
			and (mobile_table_layout or int(round_data.get("state", Round.State.SETUP)) != Round.State.SETUP)
			and not is_score_sheet_visible
			and (menu_overlay == null or not menu_overlay.visible)
		)
	return (
		not is_bug_report_review_mode
		and (mobile_table_layout or game.current_round.state != Round.State.SETUP)
		and not is_score_sheet_visible
		and (menu_overlay == null or not menu_overlay.visible)
	)


func _refresh_social_overlay_visibility() -> void:
	if not is_instance_valid(social_controls_container):
		return
	var overlay_blocks_social := (
		is_score_sheet_visible
			or (is_instance_valid(first_turn_roll_panel) and first_turn_roll_panel.visible)
		or (is_instance_valid(menu_overlay) and menu_overlay.visible)
	)
	if overlay_blocks_social:
		social_controls_container.visible = false
		if is_instance_valid(reaction_picker):
			reaction_picker.visible = false
		if is_instance_valid(sticker_picker):
			_close_sticker_picker()
		if is_instance_valid(soundpad_picker):
			soundpad_picker.visible = false
		if is_instance_valid(chat_panel):
			chat_panel.visible = false
		return
	call_deferred("_refresh_reaction_controls")
	call_deferred("_refresh_sticker_controls")
	call_deferred("_refresh_soundpad_controls")
	call_deferred("_refresh_chat_controls")


func _refresh_reaction_controls() -> void:
	if not is_instance_valid(reaction_toggle_button) or not is_instance_valid(reaction_picker):
		return

	var can_show_controls := _can_show_reaction_controls()
	if mobile_table_layout:
		PhoneTable.social(self)
	if is_instance_valid(social_controls_container):
		social_controls_container.visible = can_show_controls
	reaction_toggle_button.visible = can_show_controls
	if not can_show_controls:
		reaction_picker.visible = false
		_hide_reaction_bubble()


func _create_sticker_controls() -> void:
	sticker_toggle_button = Button.new()
	sticker_toggle_button.text = tr("Подарок") if mobile_table_layout else "🎁"
	sticker_toggle_button.tooltip_text = tr("Стикеры игрокам")
	sticker_toggle_button.visible = false
	sticker_toggle_button.z_index = 30
	sticker_toggle_button.mouse_filter = Control.MOUSE_FILTER_STOP
	sticker_toggle_button.custom_minimum_size = Vector2(112.0, 42.0) if mobile_table_layout else Vector2(36.0, 34.0)
	sticker_toggle_button.add_theme_font_size_override("font_size", 15 if mobile_table_layout else 16)
	sticker_toggle_button.add_theme_stylebox_override(
		"normal",
		_create_flat_style(Color(0.08, 0.085, 0.15, 0.98), Color(0.65, 0.54, 0.92, 1.0), 2, 8, 3)
	)
	sticker_toggle_button.pressed.connect(_on_sticker_toggle_pressed)
	social_controls_container.add_child(sticker_toggle_button)

	sticker_picker = PanelContainer.new()
	sticker_picker.visible = false
	sticker_picker.z_as_relative = false
	sticker_picker.z_index = 93
	sticker_picker.mouse_filter = Control.MOUSE_FILTER_STOP
	sticker_picker.clip_contents = mobile_table_layout
	sticker_picker.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.965, 0.95, 0.89, 0.99) if mobile_table_layout else Color(0.03, 0.045, 0.1, 0.97), Color(0.65, 0.54, 0.92, 0.96), 2, 10, 5)
	)
	sticker_picker.gui_input.connect(_on_sticker_picker_gui_input)
	sticker_picker.mouse_entered.connect(_restart_sticker_picker_auto_close)
	_set_control_layout(sticker_picker, 0.5, 1.0, 0.5, 1.0, 400.0 if mobile_table_layout else 168.0, -412.0 if mobile_table_layout else -401.0, 760.0 if mobile_table_layout else 510.0, -300.0 if mobile_table_layout else -309.0)

	sticker_picker_auto_close_timer = Timer.new()
	sticker_picker_auto_close_timer.one_shot = true
	sticker_picker_auto_close_timer.wait_time = STICKER_PICKER_IDLE_CLOSE_SECONDS
	sticker_picker_auto_close_timer.timeout.connect(_close_sticker_picker)
	sticker_picker.add_child(sticker_picker_auto_close_timer)

	var sticker_layout := VBoxContainer.new()
	sticker_layout.add_theme_constant_override("separation", 6)
	sticker_picker.add_child(sticker_layout)

	var sticker_header := HBoxContainer.new()
	sticker_header.add_theme_constant_override("separation", 4)
	sticker_layout.add_child(sticker_header)

	var sticker_header_spacer := Control.new()
	sticker_header_spacer.custom_minimum_size = Vector2(36.0, 32.0) if mobile_table_layout else Vector2(32.0, 26.0)
	sticker_header.add_child(sticker_header_spacer)

	sticker_picker_title = Label.new()
	sticker_picker_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sticker_picker_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sticker_picker_title.autowrap_mode = TextServer.AUTOWRAP_OFF if mobile_table_layout else TextServer.AUTOWRAP_WORD_SMART
	sticker_picker_title.clip_text = mobile_table_layout
	sticker_picker_title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	sticker_picker_title.add_theme_font_size_override("font_size", 19 if mobile_table_layout else 15)
	sticker_picker_title.add_theme_color_override("font_color", Color(0.13, 0.12, 0.08, 1.0) if mobile_table_layout else Color(0.94, 0.91, 1.0, 1.0))
	sticker_header.add_child(sticker_picker_title)

	sticker_picker_close_button = Button.new()
	sticker_picker_close_button.text = "×"
	sticker_picker_close_button.tooltip_text = tr("Закрыть")
	sticker_picker_close_button.custom_minimum_size = Vector2(36.0, 32.0) if mobile_table_layout else Vector2(32.0, 26.0)
	sticker_picker_close_button.add_theme_font_size_override("font_size", 21 if mobile_table_layout else 18)
	sticker_picker_close_button.pressed.connect(_close_sticker_picker)
	sticker_header.add_child(sticker_picker_close_button)

	sticker_picker_content = VBoxContainer.new()
	sticker_picker_content.add_theme_constant_override("separation", 6)
	sticker_layout.add_child(sticker_picker_content)
	players_container.add_child(sticker_picker)

	sticker_flyers.clear()
	sticker_flyer_labels.clear()
	sticker_flyer_images.clear()
	sticker_flyer_shadows.clear()
	sticker_flyer_tweens.clear()
	for _player_index in PLAYER_NAMES.size():
		var flyer := PanelContainer.new()
		flyer.visible = false
		flyer.size = Vector2(72.0, 72.0)
		flyer.pivot_offset = flyer.size * 0.5
		flyer.mouse_filter = Control.MOUSE_FILTER_IGNORE
		flyer.z_index = 32
		flyer.add_theme_stylebox_override(
			"panel",
			StyleBoxEmpty.new()
		)

		var flyer_visual_root := Control.new()
		flyer_visual_root.custom_minimum_size = Vector2(62.0, 62.0)
		flyer_visual_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
		flyer.add_child(flyer_visual_root)

		var flyer_shadow := TextureRect.new()
		flyer_shadow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		flyer_shadow.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		flyer_shadow.mouse_filter = Control.MOUSE_FILTER_IGNORE
		flyer_shadow.modulate = Color(0.0, 0.0, 0.0, 0.34)
		_set_control_layout(flyer_shadow, 0.0, 0.0, 1.0, 1.0, 5.0, 7.0, 5.0, 7.0)
		flyer_visual_root.add_child(flyer_shadow)

		var flyer_image := TextureRect.new()
		flyer_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		flyer_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		flyer_image.mouse_filter = Control.MOUSE_FILTER_IGNORE
		flyer_image.visible = false
		flyer_image.material = _create_social_emoji_shine_material()
		_set_control_layout(flyer_image, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
		flyer_visual_root.add_child(flyer_image)

		var flyer_label := Label.new()
		flyer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		flyer_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		flyer_label.add_theme_font_size_override("font_size", 31)
		flyer_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_set_control_layout(flyer_label, 0.0, 0.0, 1.0, 1.0, 0.0, 0.0, 0.0, 0.0)
		flyer_visual_root.add_child(flyer_label)
		players_container.add_child(flyer)
		sticker_flyers.append(flyer)
		sticker_flyer_images.append(flyer_image)
		sticker_flyer_shadows.append(flyer_shadow)
		sticker_flyer_labels.append(flyer_label)


func _queue_phone_gift_fit() -> void:
	call_deferred("_fit_phone_gift_picker")


func _fit_phone_gift_picker() -> void:
	if not mobile_table_layout or not is_instance_valid(sticker_picker):
		return
	_position_mobile_gift_picker()


func _on_sticker_toggle_pressed() -> void:
	if not _can_show_reaction_controls() or (not _is_steam_p2p_main_table_active() and not _is_social_action_ready(SocialAction.STICKER)):
		return

	reaction_picker.visible = false
	soundpad_picker.visible = false
	sticker_selected_target_index = -1
	_build_sticker_target_picker()
	sticker_picker.visible = not sticker_picker.visible
	if sticker_picker.visible:
		if mobile_table_layout:
			var viewport_size := get_viewport_rect().size
			PhoneTable.rect(sticker_picker, Rect2(viewport_size.x - 624, viewport_size.y - 506, 484, 136))
			_queue_phone_gift_fit()
			call_deferred("_refresh_tutorial_panel")
		_restart_sticker_picker_auto_close()
	else:
		sticker_picker_auto_close_timer.stop()


func _on_sticker_picker_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion or event is InputEventMouseButton:
		_restart_sticker_picker_auto_close()


func _restart_sticker_picker_auto_close() -> void:
	if (
		is_instance_valid(sticker_picker)
		and sticker_picker.visible
		and is_instance_valid(sticker_picker_auto_close_timer)
	):
		sticker_picker_auto_close_timer.start(STICKER_PICKER_IDLE_CLOSE_SECONDS)


func _close_sticker_picker() -> void:
	if is_instance_valid(sticker_picker_auto_close_timer):
		sticker_picker_auto_close_timer.stop()
	if is_instance_valid(sticker_picker):
		sticker_picker.visible = false
	sticker_selected_target_index = -1
	if mobile_table_layout:
		call_deferred("_refresh_tutorial_panel")


func _build_sticker_target_picker() -> void:
	_clear_children(sticker_picker_content)
	sticker_picker_title.text = tr("Кому отправить подарок?")
	_set_control_layout(sticker_picker, 0.5, 1.0, 0.5, 1.0, 400.0 if mobile_table_layout else 168.0, -412.0 if mobile_table_layout else -401.0, 760.0 if mobile_table_layout else 510.0, -300.0 if mobile_table_layout else -309.0)

	var target_row := HBoxContainer.new()
	target_row.alignment = BoxContainer.ALIGNMENT_CENTER
	target_row.add_theme_constant_override("separation", 4)
	sticker_picker_content.add_child(target_row)
	var player_names_by_index: Dictionary = {}
	var viewer_index := HUMAN_PLAYER_INDEX
	var seat_count := game.players.size()
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		viewer_index = int(snapshot.get("recipient_player_index", -1))
		seat_count = _network_seat_count(snapshot)
		player_names_by_index = _get_network_players_by_index(snapshot)
	for player_index in range(seat_count):
		if player_index == viewer_index:
			continue
		var target_name := game.players[player_index].display_name if player_index < game.players.size() else tr("Игрок %d") % (player_index + 1)
		if player_names_by_index.has(player_index):
			target_name = str((player_names_by_index[player_index] as Dictionary).get("display_name", target_name))
		var target_button := Button.new()
		target_button.text = target_name.left(10)
		target_button.custom_minimum_size = Vector2(172.0, 88.0) if mobile_table_layout else Vector2(80.0, 38.0)
		target_button.add_theme_font_size_override("font_size", 28 if mobile_table_layout else 14)
		if mobile_table_layout:
			PhoneTable.action_style(target_button)
		target_button.pressed.connect(_on_sticker_target_selected.bind(player_index))
		target_row.add_child(target_button)


func _on_sticker_target_selected(player_index: int) -> void:
	if _is_steam_p2p_main_table_active():
		var snapshot := _get_network_main_snapshot()
		if player_index < 0 or player_index >= _network_seat_count(snapshot) or player_index == int(snapshot.get("recipient_player_index", -1)):
			return
	elif player_index <= HUMAN_PLAYER_INDEX or player_index >= game.players.size():
		return

	sticker_selected_target_index = player_index
	_build_sticker_choice_picker()


func _build_sticker_choice_picker() -> void:
	_clear_children(sticker_picker_content)
	var target_name := game.players[sticker_selected_target_index].display_name
	if _is_steam_p2p_main_table_active():
		var players_by_index := _get_network_players_by_index(_get_network_main_snapshot())
		if players_by_index.has(sticker_selected_target_index):
			target_name = str((players_by_index[sticker_selected_target_index] as Dictionary).get("display_name", target_name))
	sticker_picker_title.text = tr("Что подарить %s?") % target_name.left(12)
	_set_control_layout(sticker_picker, 0.5, 1.0, 0.5, 1.0, 360.0 if mobile_table_layout else 168.0, -438.0 if mobile_table_layout else -430.0, 760.0 if mobile_table_layout else 494.0, -286.0 if mobile_table_layout else -280.0)

	var sticker_scroll := ScrollContainer.new()
	sticker_scroll.custom_minimum_size = Vector2(0.0, 212.0 if mobile_table_layout else 88.0)
	sticker_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sticker_picker_content.add_child(sticker_scroll)
	_apply_minimal_scrollbar_style(sticker_scroll)

	var sticker_grid_center := CenterContainer.new()
	sticker_grid_center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sticker_grid_center.custom_minimum_size = Vector2(0.0, 208.0 if mobile_table_layout else 84.0)
	sticker_scroll.add_child(sticker_grid_center)

	var sticker_grid := GridContainer.new()
	sticker_grid.columns = 5
	sticker_grid.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	sticker_grid.add_theme_constant_override("h_separation", 4)
	sticker_grid.add_theme_constant_override("v_separation", 4)
	sticker_grid_center.add_child(sticker_grid)
	var stickers := _get_network_available_stickers() if _is_steam_p2p_main_table_active() else _get_available_stickers()
	for sticker in stickers:
		var sticker_button := Button.new()
		var sticker_texture: Texture2D = sticker.get("texture", null) as Texture2D
		sticker_button.text = str(sticker.get("symbol", "")) if sticker_texture == null else ""
		sticker_button.icon = sticker_texture
		sticker_button.expand_icon = sticker_texture != null
		sticker_button.tooltip_text = str(sticker.get("tooltip", tr("Отправить стикер")))
		sticker_button.custom_minimum_size = Vector2(112.0, 102.0) if mobile_table_layout else Vector2(58.0, 42.0)
		sticker_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sticker_button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		sticker_button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		sticker_button.add_theme_font_size_override("font_size", 48 if mobile_table_layout else 23)
		sticker_button.add_theme_constant_override("icon_max_width", 76 if mobile_table_layout else 40)
		_apply_bare_social_icon_button_style(sticker_button)
		sticker_button.pressed.connect(_on_sticker_selected.bind(sticker))
		sticker_grid.add_child(sticker_button)
	if mobile_table_layout:
		sticker_picker_title.add_theme_font_size_override("font_size", 26)
		_position_mobile_gift_picker()
		call_deferred("_position_mobile_gift_picker")


func _get_builtin_stickers() -> Array[Dictionary]:
	var stickers: Array[Dictionary] = [
		{"symbol": "🍫", "tooltip": "Шоколад"},
		{"symbol": "☕", "tooltip": "Кофе"},
		{"symbol": "🍺", "tooltip": "Пиво"},
		{"symbol": "💋", "tooltip": "Поцелуй"},
		{"symbol": "♥", "tooltip": "Сердечко"},
		{"symbol": "🌹", "tooltip": "Роза"},
		{"symbol": "🍰", "tooltip": "Тортик"},
		{"symbol": "🧸", "tooltip": "Мишка"},
		{"symbol": "🏆", "tooltip": "Кубок"},
		{"symbol": "💩", "tooltip": "Сюрприз"}
	]
	for sticker in stickers:
		sticker["tooltip"] = tr(str(sticker.get("tooltip", "Отправить стикер")))
		sticker["texture"] = _get_social_emoji_texture(str(sticker.get("symbol", "")))
	return stickers


func _get_available_stickers() -> Array[Dictionary]:
	var stickers := _get_builtin_stickers()
	var sticker_directory: DirAccess = DirAccess.open("res://Assets/Stickers")
	if sticker_directory == null:
		return stickers

	for file_name in sticker_directory.get_files():
		var file_extension := file_name.get_extension().to_lower()
		if file_extension not in PackedStringArray(["png", "webp", "jpg", "jpeg"]):
			continue

		var sticker_path := "res://Assets/Stickers/%s" % file_name
		var sticker_texture: Texture2D = ResourceLoader.load(sticker_path, "Texture2D") as Texture2D
		if sticker_texture == null:
			continue

		stickers.append({
			"symbol": "",
			"tooltip": file_name.get_basename(),
			"texture": sticker_texture
		})

	return stickers


func _get_network_available_stickers() -> Array[Dictionary]:
	return _get_builtin_stickers()


func _get_builtin_sticker_by_symbol(symbol: String) -> Dictionary:
	for sticker in _get_builtin_stickers():
		if str(sticker.get("symbol", "")) == symbol:
			return sticker
	return {"symbol": symbol, "tooltip": tr("Подарок")}


func _on_sticker_selected(sticker: Dictionary) -> void:
	if sticker_selected_target_index < 0 or sticker_selected_target_index >= PLAYER_NAMES.size():
		return
	var target_player_index := sticker_selected_target_index
	if _is_steam_p2p_main_table_active():
		if not _try_consume_social_action(SocialAction.STICKER):
			return
		_close_sticker_picker()
		_submit_network_social_action({
			"kind": "sticker",
			"target_player_index": target_player_index,
			"sticker": str(sticker.get("symbol", ""))
		})
		return
	if not _try_consume_social_action(SocialAction.STICKER):
		return

	_close_sticker_picker()
	_show_sticker_flyer(sticker, HUMAN_PLAYER_INDEX, target_player_index)


func _show_sticker_flyer(sticker: Dictionary, source_player_index: int, target_player_index: int) -> void:
	if (
		source_player_index < 0
		or source_player_index >= avatar_badges.size()
		or target_player_index < 0
		or target_player_index >= avatar_badges.size()
		or target_player_index >= sticker_flyers.size()
	):
		return

	var flyer := sticker_flyers[target_player_index]
	var flyer_image := sticker_flyer_images[target_player_index]
	var flyer_shadow := sticker_flyer_shadows[target_player_index]
	var flyer_label := sticker_flyer_labels[target_player_index]
	var sticker_texture: Texture2D = sticker.get("texture", null) as Texture2D
	if sticker_texture == null:
		sticker_texture = _get_social_emoji_texture(str(sticker.get("symbol", "")))
	flyer_image.texture = sticker_texture
	flyer_image.visible = sticker_texture != null
	flyer_shadow.texture = sticker_texture
	flyer_shadow.visible = sticker_texture != null
	flyer_label.visible = sticker_texture == null
	flyer_label.text = str(sticker.get("symbol", ""))
	flyer.visible = true
	flyer.modulate = Color.WHITE
	flyer.scale = Vector2(0.54, 0.54)
	flyer.rotation = deg_to_rad(-10.0)

	var existing_tween: Tween = sticker_flyer_tweens.get(target_player_index) as Tween
	if is_instance_valid(existing_tween):
		existing_tween.kill()

	var flyer_size := flyer.size
	var source_center := avatar_badges[source_player_index].get_global_rect().get_center()
	var target_center := avatar_badges[target_player_index].get_global_rect().get_center()
	flyer.global_position = source_center - flyer_size * 0.5

	var shine_material := flyer_image.material as ShaderMaterial
	if shine_material != null:
		shine_material.set_shader_parameter("shine_progress", -0.5)
	var flyer_tween := create_tween().set_parallel(true)
	sticker_flyer_tweens[target_player_index] = flyer_tween
	flyer_tween.tween_property(flyer, "global_position", target_center - flyer_size * 0.5, STICKER_FLY_DURATION).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	flyer_tween.tween_property(flyer, "scale", Vector2(1.14, 1.14), 0.42).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	flyer_tween.tween_property(flyer, "rotation", deg_to_rad(4.0), 0.42).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	if shine_material != null:
		flyer_tween.tween_property(shine_material, "shader_parameter/shine_progress", 2.25, 0.55)
	flyer_tween.set_parallel(false)
	flyer_tween.tween_property(flyer, "scale", Vector2.ONE, 0.16)
	flyer_tween.parallel().tween_property(flyer, "rotation", 0.0, 0.16)
	flyer_tween.tween_interval(STICKER_HOLD_DURATION)
	flyer_tween.tween_property(flyer, "modulate:a", 0.0, 0.22)
	flyer_tween.parallel().tween_property(flyer, "scale", Vector2(0.82, 0.82), 0.22)
	flyer_tween.tween_callback(_hide_sticker_flyer.bind(target_player_index))


func _hide_sticker_flyer(target_player_index: int) -> void:
	if target_player_index >= 0 and target_player_index < sticker_flyers.size():
		sticker_flyers[target_player_index].visible = false
	sticker_flyer_tweens.erase(target_player_index)


func _hide_all_sticker_flyers() -> void:
	for tween_variant in sticker_flyer_tweens.values():
		var flyer_tween := tween_variant as Tween
		if is_instance_valid(flyer_tween):
			flyer_tween.kill()
	sticker_flyer_tweens.clear()
	for flyer in sticker_flyers:
		flyer.visible = false


func _refresh_sticker_controls() -> void:
	if not is_instance_valid(sticker_toggle_button) or not is_instance_valid(sticker_picker):
		return

	var can_show_controls := _can_show_reaction_controls()
	# The phone rail also offers recipient selection; avatar gifts remain available.
	sticker_toggle_button.visible = mobile_table_layout and can_show_controls
	if not can_show_controls:
		_close_sticker_picker()
		_hide_all_sticker_flyers()


func _create_soundpad_controls() -> void:
	soundpad_sounds = _load_soundpad_sounds()

	soundpad_toggle_button = Button.new()
	soundpad_toggle_button.text = tr("Саундбар") if mobile_table_layout else ""
	soundpad_toggle_button.icon = null if mobile_table_layout else load("res://Assets/UI/soundbar_speaker.svg")
	soundpad_toggle_button.expand_icon = false
	soundpad_toggle_button.tooltip_text = tr("Саундбар")
	soundpad_toggle_button.visible = false
	soundpad_toggle_button.z_index = 30
	soundpad_toggle_button.mouse_filter = Control.MOUSE_FILTER_STOP
	soundpad_toggle_button.custom_minimum_size = Vector2(112.0, 42.0) if mobile_table_layout else Vector2(36.0, 34.0)
	soundpad_toggle_button.add_theme_font_size_override("font_size", 15 if mobile_table_layout else 19)
	_apply_bare_social_icon_button_style(soundpad_toggle_button)
	soundpad_toggle_button.pressed.connect(_on_soundpad_toggle_pressed)
	social_controls_container.add_child(soundpad_toggle_button)

	soundpad_picker = PanelContainer.new()
	soundpad_picker.visible = false
	soundpad_picker.z_as_relative = false
	soundpad_picker.z_index = 93
	soundpad_picker.mouse_filter = Control.MOUSE_FILTER_STOP
	soundpad_picker.clip_contents = mobile_table_layout
	soundpad_picker.add_theme_stylebox_override(
		"panel",
		_create_flat_style(Color(0.965, 0.95, 0.89, 0.99) if mobile_table_layout else Color(0.09, 0.035, 0.09, 0.97), Color(0.89, 0.51, 0.82, 0.96), 2, 10, 5)
	)
	_set_control_layout(soundpad_picker, 0.5, 1.0, 0.5, 1.0, 360.0 if mobile_table_layout else 168.0, -451.0, 760.0 if mobile_table_layout else 486.0, -240.0 if mobile_table_layout else -259.0)

	var soundpad_layout := VBoxContainer.new()
	soundpad_layout.add_theme_constant_override("separation", 6)
	soundpad_picker.add_child(soundpad_layout)

	var soundpad_header := HBoxContainer.new()
	soundpad_header.add_theme_constant_override("separation", 4)
	soundpad_layout.add_child(soundpad_header)

	soundpad_picker_back_button = Button.new()
	soundpad_picker_back_button.text = "←"
	soundpad_picker_back_button.tooltip_text = tr("Выбрать другую категорию")
	soundpad_picker_back_button.custom_minimum_size = Vector2(32.0, 26.0)
	soundpad_picker_back_button.add_theme_font_size_override("font_size", 18)
	soundpad_picker_back_button.visible = false
	soundpad_picker_back_button.pressed.connect(_build_soundpad_category_picker)
	soundpad_header.add_child(soundpad_picker_back_button)

	soundpad_picker_title = Label.new()
	soundpad_picker_title.text = tr("Саундбар")
	soundpad_picker_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	soundpad_picker_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	soundpad_picker_title.autowrap_mode = TextServer.AUTOWRAP_OFF if mobile_table_layout else TextServer.AUTOWRAP_WORD_SMART
	soundpad_picker_title.clip_text = mobile_table_layout
	soundpad_picker_title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	soundpad_picker_title.add_theme_font_size_override("font_size", 16)
	soundpad_picker_title.add_theme_color_override("font_color", Color(0.13, 0.12, 0.08, 1.0) if mobile_table_layout else Color(1.0, 0.89, 0.97, 1.0))
	soundpad_header.add_child(soundpad_picker_title)

	soundpad_picker_content = VBoxContainer.new()
	soundpad_picker_content.add_theme_constant_override("separation", 6)
	soundpad_layout.add_child(soundpad_picker_content)
	players_container.add_child(soundpad_picker)

	soundpad_bubble = PanelContainer.new()
	soundpad_bubble.visible = false
	soundpad_bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
	soundpad_bubble.z_index = 32
	soundpad_bubble.pivot_offset = Vector2(27.0, 27.0)
	soundpad_bubble.add_theme_stylebox_override(
		"panel",
		StyleBoxEmpty.new()
	)
	_set_control_layout(soundpad_bubble, 0.5, 1.0, 0.5, 1.0, -190.0, -430.0, -136.0, -376.0)

	soundpad_bubble_icon = TextureRect.new()
	soundpad_bubble_icon.texture = load("res://Assets/UI/soundbar_speaker.svg")
	soundpad_bubble_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	soundpad_bubble_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	soundpad_bubble_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	soundpad_bubble_icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	soundpad_bubble.add_child(soundpad_bubble_icon)
	players_container.add_child(soundpad_bubble)


func _on_soundpad_toggle_pressed() -> void:
	if not _can_show_reaction_controls() or not _is_social_action_ready(SocialAction.SOUNDPAD):
		return

	reaction_picker.visible = false
	_close_sticker_picker()
	soundpad_selected_category_id = ""
	_build_soundpad_category_picker()
	soundpad_picker.visible = not soundpad_picker.visible


func _build_soundpad_category_picker() -> void:
	soundpad_selected_category_id = ""
	_clear_children(soundpad_picker_content)
	soundpad_picker_back_button.visible = false

	if soundpad_sounds.is_empty():
		soundpad_picker_title.text = tr("Саундбар пока пуст")
		var empty_label := Label.new()
		empty_label.text = tr("Нет доступных звуков.")
		empty_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty_label.add_theme_font_size_override("font_size", 14)
		soundpad_picker_content.add_child(empty_label)
		_resize_soundpad_picker(76.0)
		return

	soundpad_picker_title.text = tr("Саундбар · выбери категорию")
	var soundpad_grid := GridContainer.new()
	soundpad_grid.columns = 2
	soundpad_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	soundpad_grid.add_theme_constant_override("h_separation", 5)
	soundpad_grid.add_theme_constant_override("v_separation", 5)
	if mobile_table_layout:
		var category_viewport := Control.new()
		category_viewport.name = "MobileSoundpadCategoryViewport"
		category_viewport.custom_minimum_size = Vector2(0.0, 190.0)
		category_viewport.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		category_viewport.clip_contents = true
		soundpad_picker_content.add_child(category_viewport)
		var category_scroll := ScrollContainer.new()
		category_scroll.name = "MobileSoundpadCategoryScroll"
		category_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		category_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
		category_scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		category_viewport.add_child(category_scroll)
		category_scroll.add_child(soundpad_grid)
		var category_touch := preload("res://Scripts/ui/TouchChoiceScroll.gd").new()
		category_touch.name = "SoundpadCategoryTouchScroll"
		category_scroll.add_child(category_touch)
		category_touch.configure(category_scroll, func(): return soundpad_picker.visible and not menu_overlay.visible and not is_score_sheet_visible)
		_apply_minimal_scrollbar_style(category_scroll)
	else:
		soundpad_picker_content.add_child(soundpad_grid)
	var categories := _get_soundpad_categories()
	for category in categories:
		var category_id := str(category.get("id", "root"))
		var category_button := Button.new()
		category_button.text = str(category.get("label", tr("Общее")))
		category_button.tooltip_text = tr("%d звуков") % int(category.get("count", 0))
		category_button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		category_button.custom_minimum_size = Vector2(276.0, 84.0) if mobile_table_layout else Vector2(148.0, 40.0)
		category_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		category_button.add_theme_font_size_override("font_size", 26 if mobile_table_layout else 14)
		if mobile_table_layout:
			PhoneTable.action_style(category_button)
		category_button.pressed.connect(_on_soundpad_category_selected.bind(category_id))
		soundpad_grid.add_child(category_button)

	var category_rows: int = ceili(float(categories.size()) / 2.0)
	var content_height: float = 190.0 if mobile_table_layout else float(category_rows * 40 + maxi(0, category_rows - 1) * 8)
	_resize_soundpad_picker(content_height)


func _on_soundpad_category_selected(category_id: String) -> void:
	soundpad_selected_category_id = category_id
	_build_soundpad_sound_picker()


func _build_soundpad_sound_picker() -> void:
	_clear_children(soundpad_picker_content)
	soundpad_picker_back_button.visible = true
	soundpad_picker_title.text = tr("Саундбар · %s") % _get_soundpad_category_label(soundpad_selected_category_id)

	var soundpad_viewport := Control.new()
	soundpad_viewport.name = "MobileSoundpadChoiceViewport" if mobile_table_layout else "SoundpadChoiceViewport"
	soundpad_viewport.custom_minimum_size = Vector2(0.0, 194.0 if mobile_table_layout else 134.0)
	soundpad_viewport.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	soundpad_viewport.clip_contents = true
	soundpad_picker_content.add_child(soundpad_viewport)

	var soundpad_scroll := ScrollContainer.new()
	soundpad_scroll.name = "MobileSoundpadChoiceScroll" if mobile_table_layout else "SoundpadChoiceScroll"
	soundpad_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	soundpad_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	soundpad_scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	soundpad_viewport.add_child(soundpad_scroll)
	var choice_touch := preload("res://Scripts/ui/TouchChoiceScroll.gd").new()
	choice_touch.name = "SoundpadChoiceTouchScroll"
	soundpad_scroll.add_child(choice_touch)
	choice_touch.configure(soundpad_scroll, func(): return soundpad_picker.visible and not menu_overlay.visible and not is_score_sheet_visible)
	_apply_minimal_scrollbar_style(soundpad_scroll)

	var soundpad_grid := GridContainer.new()
	soundpad_grid.name = "SoundpadChoiceGrid"
	soundpad_grid.columns = 2
	soundpad_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	soundpad_grid.add_theme_constant_override("h_separation", 5)
	soundpad_grid.add_theme_constant_override("v_separation", 5)
	soundpad_scroll.add_child(soundpad_grid)
	var matching_sound_count := 0
	for sound_data in soundpad_sounds:
		if str(sound_data.get("category", "root")) != soundpad_selected_category_id:
			continue
		matching_sound_count += 1

		var sound_button := Button.new()
		var sound_title := _get_soundpad_display_title(sound_data)
		sound_button.text = _shorten_soundpad_title(sound_title)
		sound_button.icon = load("res://Assets/UI/soundbar_speaker.svg")
		sound_button.expand_icon = mobile_table_layout
		sound_button.icon_alignment = HORIZONTAL_ALIGNMENT_LEFT
		sound_button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		sound_button.tooltip_text = sound_title
		sound_button.autowrap_mode = TextServer.AUTOWRAP_OFF
		sound_button.clip_text = mobile_table_layout
		sound_button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		sound_button.custom_minimum_size = Vector2(268.0, 76.0) if mobile_table_layout else Vector2(148.0, 40.0)
		sound_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sound_button.add_theme_font_size_override("font_size", 20 if mobile_table_layout else 14)
		sound_button.add_theme_constant_override("icon_max_width", 32 if mobile_table_layout else 24)
		if mobile_table_layout:
			PhoneTable.action_style(sound_button)
		sound_button.pressed.connect(_on_soundpad_selected.bind(sound_data))
		soundpad_grid.add_child(sound_button)

	if matching_sound_count == 0:
		soundpad_grid.columns = 1
		var empty_label := Label.new()
		empty_label.text = tr("Нет доступных звуков.")
		empty_label.custom_minimum_size = Vector2(540.0 if mobile_table_layout else 290.0, 100.0)
		empty_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		empty_label.add_theme_color_override("font_color", Color(0.13, 0.12, 0.08, 1.0) if mobile_table_layout else Color.WHITE)
		empty_label.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 14)
		soundpad_grid.add_child(empty_label)

	_resize_soundpad_picker(194.0 if mobile_table_layout else 134.0)


func _resize_soundpad_picker(content_height: float) -> void:
	if mobile_table_layout:
		var popup_size := Vector2(580.0, clampf(60.0 + content_height, 136.0, 254.0))
		var rail_rect := soundpad_toggle_button.get_global_rect()
		var point := Vector2(rail_rect.position.x - popup_size.x - 12.0, rail_rect.get_center().y - popup_size.y * 0.5)
		var viewport_size := get_viewport_rect().size
		point.x = clampf(point.x, PhoneTable.SAFE_LEFT + 12.0, rail_rect.position.x - popup_size.x - 12.0)
		point.y = clampf(point.y, 108.0, viewport_size.y - popup_size.y - 24.0)
		PhoneTable.rect(soundpad_picker, Rect2(point, popup_size))
		return
	var picker_width := 318.0
	var picker_height := 32.0 + content_height
	var picker_center_y := -355.0
	var picker_left := 168.0
	_set_control_layout(
		soundpad_picker,
		0.5,
		1.0,
		0.5,
		1.0,
		picker_left,
		picker_center_y - picker_height * 0.5,
		picker_left + picker_width,
		picker_center_y + picker_height * 0.5
	)


func _load_soundpad_sounds() -> Array[Dictionary]:
	if OS.has_feature("public_release"):
		return _load_soundpad_sounds_from_paths(PublicSoundpadManifest.PATHS)

	var sounds: Array[Dictionary] = []
	var soundpad_directory: DirAccess = DirAccess.open("res://Assets/Soundboard")
	if soundpad_directory == null:
		return sounds

	_append_soundpad_sounds_from_directory(sounds, "root", "res://Assets/Soundboard")
	for directory_name in soundpad_directory.get_directories():
		_append_soundpad_sounds_from_directory(
			sounds,
			directory_name.to_lower(),
			"res://Assets/Soundboard/%s" % directory_name
		)

	sounds.sort_custom(func(left: Dictionary, right: Dictionary) -> bool:
		var left_category := str(left.get("category", "root"))
		var right_category := str(right.get("category", "root"))
		var left_category_order := _get_soundpad_category_order(left_category)
		var right_category_order := _get_soundpad_category_order(right_category)
		if left_category_order != right_category_order:
			return left_category_order < right_category_order
		if left_category != right_category:
			return left_category.naturalnocasecmp_to(right_category) < 0
		return str(left.get("title", "")).naturalnocasecmp_to(str(right.get("title", ""))) < 0
	)
	if sounds.is_empty():
		return _load_soundpad_sounds_from_manifest()
	_save_soundpad_manifest(sounds)
	return sounds


func _append_soundpad_sounds_from_directory(
	sounds: Array[Dictionary],
	category_id: String,
	directory_path: String
) -> void:
	var soundpad_directory: DirAccess = DirAccess.open(directory_path)
	if soundpad_directory == null:
		return

	for file_name in soundpad_directory.get_files():
		var file_extension := file_name.get_extension().to_lower()
		if file_extension not in PackedStringArray(["ogg", "wav", "mp3"]):
			continue

		var sound_path := "%s/%s" % [directory_path, file_name]
		# В экспортированной PCK рядом с исходным файлом может не быть
		# служебного .import-файла. Ресурс при этом уже упакован Godot,
		# поэтому проверяем именно возможность загрузить AudioStream.
		var sound_stream: AudioStream = ResourceLoader.load(sound_path, "AudioStream") as AudioStream
		if sound_stream == null or sound_stream.get_length() > MAX_SOUNDPAD_CLIP_DURATION_SECONDS:
			continue

		# В редакторе и локальной версии дополнительно не даём случайно
		# добавить слишком тяжёлый исходный файл. В PCK эта проверка
		# необязательна: достаточно успешно загруженного ресурса выше.
		var sound_file: FileAccess = FileAccess.open(sound_path, FileAccess.READ)
		if sound_file != null:
			var file_size: int = sound_file.get_length()
			sound_file.close()
			if file_size > MAX_SOUNDPAD_FILE_SIZE_BYTES:
				continue

		sounds.append({
			"title": file_name.get_basename(),
			"category": category_id,
			"path": sound_path,
			"stream": sound_stream
		})


func _load_soundpad_sounds_from_manifest() -> Array[Dictionary]:
	return _load_soundpad_sounds_from_paths(SoundpadManifest.PATHS)


func _load_soundpad_sounds_from_paths(sound_paths: PackedStringArray) -> Array[Dictionary]:
	var sounds: Array[Dictionary] = []
	for sound_path in sound_paths:
		if sound_path.is_empty():
			continue

		var sound_stream: AudioStream = ResourceLoader.load(sound_path, "AudioStream") as AudioStream
		if sound_stream == null or sound_stream.get_length() > MAX_SOUNDPAD_CLIP_DURATION_SECONDS:
			continue

		var sound_file: FileAccess = FileAccess.open(sound_path, FileAccess.READ)
		if sound_file != null:
			var file_size: int = sound_file.get_length()
			sound_file.close()
			if file_size > MAX_SOUNDPAD_FILE_SIZE_BYTES:
				continue

		var category_id := "root"
		if sound_path.get_base_dir() not in [
			"res://Assets/Soundboard",
			"res://Assets/PublicSoundboard",
		]:
			category_id = sound_path.get_base_dir().get_file().to_lower()
		sounds.append({
			"title": sound_path.get_file().get_basename(),
			"category": category_id,
			"path": sound_path,
			"stream": sound_stream
		})

	sounds.sort_custom(func(left: Dictionary, right: Dictionary) -> bool:
		var left_category := str(left.get("category", "root"))
		var right_category := str(right.get("category", "root"))
		var left_category_order := _get_soundpad_category_order(left_category)
		var right_category_order := _get_soundpad_category_order(right_category)
		if left_category_order != right_category_order:
			return left_category_order < right_category_order
		if left_category != right_category:
			return left_category.naturalnocasecmp_to(right_category) < 0
		return str(left.get("title", "")).naturalnocasecmp_to(str(right.get("title", ""))) < 0
	)
	return sounds


func _get_allowed_soundpad_paths() -> PackedStringArray:
	return PublicSoundpadManifest.PATHS if OS.has_feature("public_release") else SoundpadManifest.PATHS


func _save_soundpad_manifest(sounds: Array[Dictionary]) -> void:
	var paths: PackedStringArray = []
	for sound_data in sounds:
		var sound_path := str(sound_data.get("path", ""))
		if not sound_path.is_empty():
			paths.append(sound_path)

	if paths.is_empty():
		return

	var manifest_source := "extends RefCounted\n\nconst PATHS: PackedStringArray = [\n"
	for sound_path in paths:
		var escaped_sound_path := sound_path.replace("\\", "\\\\").replace("\"", "\\\"")
		manifest_source += "\t\"%s\",\n" % escaped_sound_path
	manifest_source += "]\n"

	var existing_manifest_source := ""
	if FileAccess.file_exists(SOUNDPAD_MANIFEST_SCRIPT_PATH):
		existing_manifest_source = FileAccess.get_file_as_string(SOUNDPAD_MANIFEST_SCRIPT_PATH)
	if existing_manifest_source == manifest_source:
		return

	var manifest_file := FileAccess.open(SOUNDPAD_MANIFEST_SCRIPT_PATH, FileAccess.WRITE)
	if manifest_file != null:
		manifest_file.store_string(manifest_source)
		manifest_file.close()


func _get_soundpad_categories() -> Array[Dictionary]:
	var categories: Array[Dictionary] = []
	var category_counts: Dictionary = {}
	for sound_data in soundpad_sounds:
		var category_id := str(sound_data.get("category", "root"))
		category_counts[category_id] = int(category_counts.get(category_id, 0)) + 1

	for category_id_variant in category_counts:
		var category_id := str(category_id_variant)
		categories.append({
			"id": category_id,
			"label": _get_soundpad_category_label(category_id),
			"count": int(category_counts[category_id])
		})

	categories.sort_custom(func(left: Dictionary, right: Dictionary) -> bool:
		var left_id := str(left.get("id", "root"))
		var right_id := str(right.get("id", "root"))
		var left_order := _get_soundpad_category_order(left_id)
		var right_order := _get_soundpad_category_order(right_id)
		if left_order != right_order:
			return left_order < right_order
		return str(left.get("label", "")).naturalnocasecmp_to(str(right.get("label", ""))) < 0
	)
	return categories


func _get_soundpad_category_label(category_id: String) -> String:
	match category_id:
		"bright female":
			return tr("Bright Female")
		"mature female":
			return tr("Mature Female")
		"custom":
			return tr("Custom")
		"root":
			return tr("Общее")
		"ua":
			return "Українська"
		"pl":
			return "Polski"
		"ru":
			return "Русский"
		"en":
			return "English"
		"kz":
			return "Қазақша"
		"by":
			return "Беларуская"
		"other":
			return tr("Другие")

	return category_id.replace("_", " ").capitalize()


func _get_soundpad_category_order(category_id: String) -> int:
	match category_id:
		"root":
			return 0
		"ua":
			return 1
		"pl":
			return 2
		"ru":
			return 3
		"en":
			return 4
		"kz":
			return 5
		"by":
			return 6
		"other":
			return 7

	return 8


func _get_soundpad_display_title(sound_data: Dictionary) -> String:
	# Localize known bundled effects only; paths and custom recording titles
	# remain unchanged because the network uses the original path as the ID.
	match str(sound_data.get("path", "")):
		"res://Assets/PublicSoundboard/solo-clap.wav":
			return tr("SOUND_CLAP")
		"res://Assets/PublicSoundboard/wolf-whistle.wav":
			return tr("SOUND_WHISTLE")
	return str(sound_data.get("title", tr("Звук")))


func _relocalize_social_controls() -> void:
	if is_instance_valid(reaction_picker):
		for button in reaction_picker.get_child(0).get_children():
			if button is Button and button.has_meta("social_tooltip_key"):
				button.tooltip_text = tr(str(button.get_meta("social_tooltip_key")))
	for button in avatar_gift_buttons:
		button.tooltip_text = tr("PLAYER_SEND_GIFT")
	if is_instance_valid(sticker_picker_close_button):
		sticker_picker_close_button.tooltip_text = tr("Закрыть")
	if is_instance_valid(sticker_picker) and sticker_picker.visible:
		if sticker_selected_target_index >= 0:
			_build_sticker_choice_picker()
		else:
			_build_sticker_target_picker()
	if is_instance_valid(soundpad_picker_back_button):
		soundpad_picker_back_button.tooltip_text = tr("Выбрать другую категорию")
	if is_instance_valid(soundpad_picker) and soundpad_picker.visible:
		if soundpad_selected_category_id.is_empty():
			_build_soundpad_category_picker()
		else:
			_build_soundpad_sound_picker()
	_refresh_social_action_buttons()


func _shorten_soundpad_title(title: String) -> String:
	if title.length() <= MAX_SOUNDPAD_TITLE_LENGTH:
		return title

	return "%s…" % title.left(MAX_SOUNDPAD_TITLE_LENGTH - 1)


func _on_soundpad_selected(sound_data: Dictionary) -> void:
	if not _can_show_reaction_controls():
		return

	var sound_stream: AudioStream = sound_data.get("stream", null) as AudioStream
	if sound_stream == null:
		return
	if _is_steam_p2p_main_table_active():
		var sound_id := str(sound_data.get("path", ""))
		if sound_id.is_empty() or sound_id not in _get_allowed_soundpad_paths() or not _try_consume_social_action(SocialAction.SOUNDPAD):
			return
		soundpad_picker.visible = false
		_submit_network_social_action({"kind": "soundpad", "sound_id": sound_id})
		return
	if not _try_consume_social_action(SocialAction.SOUNDPAD):
		return

	soundpad_picker.visible = false
	_play_soundpad_stream(sound_stream, HUMAN_PLAYER_INDEX, HUMAN_PLAYER_INDEX)
	_add_history_event("HISTORY_SOUND_PLAYED", [str(sound_data.get("title", tr("Саундбар")))])
	_refresh_history()


func _show_soundpad_bubble() -> void:
	if not is_instance_valid(soundpad_bubble):
		return

	if is_instance_valid(soundpad_bubble_tween):
		soundpad_bubble_tween.kill()

	soundpad_bubble.visible = true
	soundpad_bubble.modulate = Color.WHITE
	soundpad_bubble.scale = Vector2(0.82, 0.82)
	soundpad_bubble_tween = create_tween()
	soundpad_bubble_tween.tween_property(soundpad_bubble, "scale", Vector2(1.12, 1.12), 0.18).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	soundpad_bubble_tween.tween_property(soundpad_bubble, "scale", Vector2.ONE, 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	soundpad_bubble_tween.tween_interval(SOUNDPAD_BUBBLE_DISPLAY_DURATION)
	soundpad_bubble_tween.tween_property(soundpad_bubble, "modulate:a", 0.0, 0.22)
	soundpad_bubble_tween.tween_callback(_hide_soundpad_bubble)


func _hide_soundpad_bubble() -> void:
	if is_instance_valid(soundpad_bubble):
		soundpad_bubble.visible = false


func _refresh_soundpad_controls() -> void:
	if not is_instance_valid(soundpad_toggle_button) or not is_instance_valid(soundpad_picker):
		return

	var can_show_controls := _can_show_reaction_controls()
	soundpad_toggle_button.visible = can_show_controls
	if not can_show_controls:
		soundpad_picker.visible = false
		_hide_soundpad_bubble()


func _try_consume_social_action(action: SocialAction) -> bool:
	if not _is_social_action_ready(action):
		_refresh_social_action_buttons()
		return false

	var uses: int = int(social_action_uses.get(action, 0)) + 1
	if uses >= SOCIAL_ACTION_USE_LIMIT:
		social_action_uses[action] = 0
		social_action_cooldown_until[action] = Time.get_ticks_msec() + roundi(SOCIAL_ACTION_COOLDOWN_SECONDS * 1000.0)
	else:
		social_action_uses[action] = uses

	_refresh_social_action_buttons()
	return true


func _is_social_action_ready(action: SocialAction) -> bool:
	return _get_social_action_cooldown_remaining(action) <= 0.0


func _get_social_action_cooldown_remaining(action: SocialAction) -> float:
	var cooldown_until: int = int(social_action_cooldown_until.get(action, 0))
	var remaining_milliseconds: int = maxi(0, cooldown_until - Time.get_ticks_msec())
	return float(remaining_milliseconds) / 1000.0


func _get_social_action_uses_remaining(action: SocialAction) -> int:
	if not _is_social_action_ready(action):
		return 0

	return maxi(0, SOCIAL_ACTION_USE_LIMIT - int(social_action_uses.get(action, 0)))


func _get_social_action_status_text(action_name: String, action: SocialAction) -> String:
	var cooldown_remaining := _get_social_action_cooldown_remaining(action)
	if cooldown_remaining > 0.0:
		var total_seconds := ceili(cooldown_remaining)
		return tr("%s: перезарядка %d:%02d") % [tr(action_name), total_seconds / 60, total_seconds % 60]

	return tr("%s: осталось %d из %d") % [
		tr(action_name),
		_get_social_action_uses_remaining(action),
		SOCIAL_ACTION_USE_LIMIT
	]


func _refresh_social_action_buttons() -> void:
	if mobile_table_layout:
		call_deferred("_align_social_controls_to_local_player_panel")
	if is_instance_valid(reaction_toggle_button):
		var reaction_ready := _is_social_action_ready(SocialAction.REACTION)
		reaction_toggle_button.disabled = not reaction_ready
		reaction_toggle_button.text = tr("Смайлы") if mobile_table_layout else "☺"
		reaction_toggle_button.modulate = Color.WHITE if reaction_ready else Color(1.0, 1.0, 1.0, 0.34)
		reaction_toggle_button.tooltip_text = _get_social_action_status_text("Эмоции", SocialAction.REACTION)
		if not reaction_ready and is_instance_valid(reaction_picker):
			reaction_picker.visible = false

	if is_instance_valid(sticker_toggle_button):
		var sticker_ready := _is_social_action_ready(SocialAction.STICKER)
		sticker_toggle_button.disabled = not sticker_ready
		sticker_toggle_button.text = tr("Подарок") if mobile_table_layout else "🎁"
		sticker_toggle_button.modulate = Color.WHITE if sticker_ready else Color(1.0, 1.0, 1.0, 0.34)
		sticker_toggle_button.tooltip_text = _get_social_action_status_text("Стикеры", SocialAction.STICKER)
		if not sticker_ready and is_instance_valid(sticker_picker):
			_close_sticker_picker()

	if is_instance_valid(soundpad_toggle_button):
		var soundpad_ready := _is_social_action_ready(SocialAction.SOUNDPAD)
		soundpad_toggle_button.disabled = not soundpad_ready
		soundpad_toggle_button.text = tr("Саундбар") if mobile_table_layout else ""
		soundpad_toggle_button.icon = null if mobile_table_layout else load("res://Assets/UI/soundbar_speaker.svg")
		soundpad_toggle_button.modulate = Color.WHITE if soundpad_ready else Color(1.0, 1.0, 1.0, 0.34)
		soundpad_toggle_button.tooltip_text = (
			tr("Саундбар пока пуст")
			if soundpad_sounds.is_empty()
			else _get_social_action_status_text(tr("Саундбар"), SocialAction.SOUNDPAD)
		)
		if not soundpad_ready and is_instance_valid(soundpad_picker):
			soundpad_picker.visible = false


func _create_table_marker(label_text: String, tooltip: String, style: StyleBoxFlat, font_size: int) -> PanelContainer:
	var marker := PanelContainer.new()
	marker.tooltip_text = tooltip
	marker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	marker.add_theme_stylebox_override("panel", style)

	var label := Label.new()
	label.text = label_text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color(0.98, 0.92, 0.74, 1.0))
	marker.add_child(label)
	return marker


func _refresh_table_markers() -> void:
	var show_markers := game.dealer_index >= 0 and game.current_round.state != Round.State.SETUP
	dealer_marker.visible = show_markers
	lead_marker.visible = show_markers and game.current_round.lead_player_index >= 0

	if not show_markers:
		return

	_place_table_marker(dealer_marker, game.dealer_index, true)
	if lead_marker.visible:
		_place_table_marker(lead_marker, game.current_round.lead_player_index, false)


func _place_table_marker(marker: PanelContainer, player_index: int, is_dealer: bool) -> void:
	if player_index < 0 or player_index > 3:
		return
	if mobile_table_layout:
		var viewport_size := get_viewport_rect().size
		var middle := viewport_size.x * 0.5
		if is_dealer:
			var dealer_boxes := [
				Rect2(middle - 288, viewport_size.y - 478, 64, 64),
				Rect2(PhoneTable.SAFE_LEFT + 330, 544, 64, 64),
				Rect2(middle - 464, 112, 64, 64),
				Rect2(viewport_size.x - 404, 544, 64, 64)
			]
			PhoneTable.rect(marker, dealer_boxes[player_index])
			var dealer_label := marker.get_child(0) as Label
			dealer_label.add_theme_font_size_override("font_size", 28)
		else:
			var lead_boxes := [
				Rect2(middle - 388, viewport_size.y - 376, 164, 64),
				Rect2(PhoneTable.SAFE_LEFT + 154, 544, 164, 64),
				Rect2(middle - 388, 112, 164, 64),
				Rect2(viewport_size.x - 328, 544, 164, 64)
			]
			PhoneTable.rect(marker, lead_boxes[player_index])
			var lead_label_node := marker.get_child(0) as Label
			lead_label_node.add_theme_font_size_override("font_size", 26)
		return
	if is_dealer:
		match player_index:
			HUMAN_PLAYER_INDEX:
				_set_control_layout(marker, 0.5, 1.0, 0.5, 1.0, -258.0, -408.0, -222.0, -372.0)
			1:
				_set_control_layout(marker, 0.0, 0.0, 0.0, 0.0, 514.0, 360.0, 550.0, 396.0)
			2:
				_set_control_layout(marker, 0.5, 0.0, 0.5, 0.0, -218.0, 196.0, -182.0, 232.0)
			3:
				_set_control_layout(marker, 1.0, 0.0, 1.0, 0.0, -542.0, 360.0, -506.0, 396.0)
		return

	match player_index:
		HUMAN_PLAYER_INDEX:
			_set_control_layout(marker, 0.5, 1.0, 0.5, 1.0, -248.0, -444.0, -170.0, -416.0)
		1:
			_set_control_layout(marker, 0.0, 0.0, 0.0, 0.0, 350.0, 324.0, 428.0, 352.0)
		2:
			_set_control_layout(marker, 0.5, 0.0, 0.5, 0.0, -258.0, 160.0, -180.0, 188.0)
		3:
			_set_control_layout(marker, 1.0, 0.0, 1.0, 0.0, -428.0, 324.0, -350.0, 352.0)


func _place_player_panel(panel: PanelContainer, player_index: int) -> void:
	if player_index < 0 or player_index > 3:
		return
	if mobile_table_layout:
		PhoneTable.player(self, panel, player_index)
		return
	match player_index:
		HUMAN_PLAYER_INDEX:
			_set_control_layout(panel, 0.5, 1.0, 0.5, 1.0, -107.0, -397.0, 105.0, -307.0)
		1:
			_set_control_layout(panel, 0.0, 0.0, 0.0, 0.0, 298.0, 355.0, 500.0, 445.0)
		2:
			_set_control_layout(panel, 0.5, 0.0, 0.5, 0.0, -106.0, 80.0, 106.0, 170.0)
		3:
			_set_control_layout(panel, 1.0, 0.0, 1.0, 0.0, -500.0, 355.0, -298.0, 445.0)


func _place_trick_slot(panel: Control, player_index: int) -> void:
	if player_index < 0 or player_index > 3:
		return
	if not mobile_table_layout and panel.has_method("set_card_size"):
		panel.set_card_size(Vector2(108.0, 132.0))
	if mobile_table_layout:
		PhoneTable.trick(self, panel, player_index)
		return
	match player_index:
		HUMAN_PLAYER_INDEX:
			_set_control_layout(panel, 0.5, 0.0, 0.5, 0.0, -54.0, 430.0, 54.0, 562.0)
		1:
			_set_control_layout(panel, 0.5, 0.0, 0.5, 0.0, -265.0, 365.0, -157.0, 497.0)
		2:
			_set_control_layout(panel, 0.5, 0.0, 0.5, 0.0, -54.0, 255.0, 54.0, 387.0)
		3:
			_set_control_layout(panel, 0.5, 0.0, 0.5, 0.0, 157.0, 365.0, 265.0, 497.0)


func _set_control_layout(
	control: Control,
	left_anchor: float,
	top_anchor: float,
	right_anchor: float,
	bottom_anchor: float,
	left_offset: float,
	top_offset: float,
	right_offset: float,
	bottom_offset: float
) -> void:
	control.anchor_left = left_anchor
	control.anchor_top = top_anchor
	control.anchor_right = right_anchor
	control.anchor_bottom = bottom_anchor
	control.offset_left = left_offset
	control.offset_top = top_offset
	control.offset_right = right_offset
	control.offset_bottom = bottom_offset


func _add_joker_suit_button(label: String, suit: int) -> void:
	var suit_button := Button.new()
	suit_button.text = label
	suit_button.custom_minimum_size = Vector2(0.0, 72.0 if mobile_table_layout else 44.0)
	suit_button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	suit_button.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 14)
	suit_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if mobile_table_layout and suit >= 0:
		var suit_icon_path := _get_suit_icon_path(_get_suit_symbol(suit))
		if not suit_icon_path.is_empty():
			suit_button.icon = load(suit_icon_path)
			suit_button.expand_icon = true
			suit_button.add_theme_constant_override("icon_max_width", 28)
	_apply_table_action_button_style(suit_button)
	if mobile_table_layout:
		PhoneTable.action_style(suit_button)
		suit_button.add_theme_font_size_override("font_size", 22)
	suit_button.disabled = is_bug_report_review_mode
	suit_button.mouse_filter = Control.MOUSE_FILTER_IGNORE if is_bug_report_review_mode else Control.MOUSE_FILTER_STOP
	suit_button.z_index = 1

	if suit < 0:
		suit_button.pressed.connect(_on_joker_suit_reset)
	else:
		suit_button.pressed.connect(_on_joker_suit_pressed.bind(suit))

	joker_controls.add_child(suit_button)


func _on_joker_suit_reset() -> void:
	if is_bug_report_review_mode:
		return

	pending_joker_suit = -1
	action_text = "Выбери объявляемую масть для Джокера."
	_refresh_ui()


func _add_joker_cancel_button() -> void:
	var cancel_button := Button.new()
	cancel_button.text = "← %s" % tr("JOKER_CANCEL")
	cancel_button.custom_minimum_size = Vector2(0.0, 72.0 if mobile_table_layout else 44.0)
	cancel_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_apply_table_action_button_style(cancel_button)
	if mobile_table_layout:
		PhoneTable.action_style(cancel_button)
		cancel_button.add_theme_font_size_override("font_size", 22)
	cancel_button.disabled = is_bug_report_review_mode
	cancel_button.mouse_filter = Control.MOUSE_FILTER_IGNORE if is_bug_report_review_mode else Control.MOUSE_FILTER_STOP
	cancel_button.z_index = 1
	cancel_button.pressed.connect(_on_cancel_pending_joker_selection_pressed)
	joker_controls.add_child(cancel_button)


func _on_cancel_pending_joker_selection_pressed() -> void:
	if is_bug_report_review_mode or pending_joker_card == null:
		return
	pending_joker_card = null
	pending_joker_suit = -1
	action_text = tr("ACTION_YOUR_TURN")
	_refresh_ui()


func _add_joker_choice_button(
	label: String,
	mode: Trick.JokerMode,
	declared_suit: int = -1,
	forced_card_rank: Trick.ForcedCardRank = Trick.ForcedCardRank.NONE
) -> void:
	var choice_button := Button.new()
	choice_button.text = label
	choice_button.custom_minimum_size = Vector2(0.0, 72.0 if mobile_table_layout else 44.0)
	choice_button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	choice_button.add_theme_font_size_override("font_size", 22 if mobile_table_layout else 14)
	choice_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_apply_table_action_button_style(choice_button)
	if mobile_table_layout:
		PhoneTable.action_style(choice_button)
		choice_button.add_theme_font_size_override("font_size", 22)
	choice_button.disabled = is_bug_report_review_mode
	choice_button.mouse_filter = Control.MOUSE_FILTER_IGNORE if is_bug_report_review_mode else Control.MOUSE_FILTER_STOP
	choice_button.z_index = 1
	choice_button.pressed.connect(_on_joker_choice.bind(mode, declared_suit, forced_card_rank))
	joker_controls.add_child(choice_button)


func _get_current_player_index() -> int:
	if game.current_round.state == Round.State.BIDDING:
		return game.current_round.current_player_index

	if game.current_round.state == Round.State.PLAYING:
		if game.active_trick == null:
			return game.current_round.lead_player_index
		return game.active_trick.current_player_index

	return -1


func _is_human_turn() -> bool:
	return (
		not is_bug_report_review_mode
		and not is_processing_automatic_actions
		and game.current_round.state == Round.State.PLAYING
		and _get_current_player_index() == HUMAN_PLAYER_INDEX
	)


func _process(delta: float) -> void:
	steam_bridge.process_callbacks()
	_update_menu_panel_fit_if_needed()
	_refresh_mobile_premove_hint()
	_refresh_social_action_buttons()
	if _is_local_menu_blocking_play():
		return
	_process_turn_reminder(delta)
	_process_network_round_countdown(delta)

	if not turn_timer_active or not auto_turn_enabled:
		return

	if not _is_human_decision_pending():
		_stop_human_turn_timer()
		return

	turn_timer_remaining = maxf(0.0, turn_timer_remaining - delta)
	_refresh_turn_timer_indicator()

	if is_zero_approx(turn_timer_remaining):
		_resolve_human_turn_timeout()


func _process_turn_reminder(delta: float) -> void:
	var decision_key := _get_local_turn_reminder_decision_key()
	if decision_key.is_empty():
		_reset_turn_reminder()
		return
	if decision_key != turn_reminder_decision_key:
		turn_reminder_decision_key = decision_key
		turn_reminder_elapsed_seconds = 0.0
		turn_reminder_was_played = false
		turn_reminder_play_count = 0
		turn_reminder_next_sound_seconds = TURN_REMINDER_DELAY_SECONDS
		_play_sound(SoundEffect.TURN_START)
	turn_reminder_elapsed_seconds += delta
	_refresh_turn_timer_indicator()
	if not _is_steam_p2p_main_table_active() and _try_auto_play_last_human_card():
		return
	if (
		not _is_steam_p2p_main_table_active()
		and turn_reminder_elapsed_seconds >= INACTIVITY_AUTO_TURN_DELAY_SECONDS
		and not turn_timer_active
	):
		auto_turn_enabled = true
		_save_persistent_settings()
		_start_human_turn_timer()
	if turn_reminder_elapsed_seconds < turn_reminder_next_sound_seconds:
		return
	turn_reminder_was_played = true
	turn_reminder_play_count += 1
	turn_reminder_next_sound_seconds = (
		floorf(turn_reminder_elapsed_seconds / TURN_REMINDER_DELAY_SECONDS) + 1.0
	) * TURN_REMINDER_DELAY_SECONDS
	_play_sound(
		SoundEffect.TURN_REMINDER
		if turn_reminder_play_count == 1
		else SoundEffect.TURN_REMINDER_URGENT
	)


func _get_local_turn_reminder_decision_key() -> String:
	if _is_steam_p2p_main_table_active():
		if network_card_play_presentation_active or network_round_finish_presentation_active:
			return ""
		var snapshot := _get_network_main_snapshot()
		if snapshot.is_empty():
			return ""
		var undo_state: Dictionary = snapshot.get("undo_state", {})
		if bool(undo_state.get("pending", false)):
			return ""
		var round_data: Dictionary = snapshot.get("round", {})
		var state := int(round_data.get("state", Round.State.SETUP))
		if state != Round.State.BIDDING and state != Round.State.PLAYING:
			return ""
		var active_trick: Dictionary = snapshot.get("active_trick", {})
		var recipient_player_index := int(snapshot.get("recipient_player_index", -1))
		var active_player_index := _get_network_table_active_player_index(round_data, active_trick)
		if recipient_player_index < 0 or active_player_index != recipient_player_index:
			return ""
		var played_cards: Array = active_trick.get("played_cards", [])
		return "network:%d:%d:%d:%d:%d:%d" % [
			int(snapshot.get("round_number", 0)),
			state,
			active_player_index,
			int(round_data.get("bids_made", 0)),
			int(round_data.get("tricks_played", 0)),
			played_cards.size()
		]

	if not _is_human_decision_pending() or local_first_turn_roll_active:
		return ""
	var active_trick_size := game.active_trick.played_cards.size() if game.active_trick != null else 0
	return "local:%d:%d:%d:%d:%d" % [
		game.current_round.number,
		game.current_round.state,
		game.current_round.bids_made,
		game.current_round.tricks_played,
		active_trick_size
	]


func _reset_turn_reminder() -> void:
	turn_reminder_decision_key = ""
	turn_reminder_elapsed_seconds = 0.0
	turn_reminder_was_played = false
	turn_reminder_play_count = 0
	turn_reminder_next_sound_seconds = TURN_REMINDER_DELAY_SECONDS
	if _is_steam_p2p_main_table_active():
		for indicator in avatar_turn_timer_indicators:
			indicator.visible = false


func _is_human_decision_pending() -> bool:
	return (
		not is_bug_report_review_mode
		and not is_processing_automatic_actions
		and (game.current_round.state == Round.State.BIDDING or game.current_round.state == Round.State.PLAYING)
		and _get_current_player_index() == HUMAN_PLAYER_INDEX
	)


func _start_human_turn_timer() -> void:
	if not auto_turn_enabled or turn_timer_active or not _is_human_decision_pending():
		return

	turn_timer_remaining = AUTO_TURN_DURATION_SECONDS
	turn_timer_active = true
	_refresh_turn_timer_indicator()


func _stop_human_turn_timer() -> void:
	turn_timer_active = false
	turn_timer_remaining = AUTO_TURN_DURATION_SECONDS
	_refresh_turn_timer_indicator()


func _refresh_turn_timer_indicator() -> void:
	if not is_instance_valid(turn_timer_indicator):
		return

	if _is_steam_p2p_main_table_active():
		for indicator in avatar_turn_timer_indicators:
			indicator.visible = false
		var snapshot := _get_network_main_snapshot()
		var active_player_index := int(snapshot.get("active_auto_turn_player_index", -1))
		var viewer_index := int(snapshot.get("recipient_player_index", 0))
		var relative_slot := _network_slot_for_player(active_player_index, viewer_index, snapshot)
		if relative_slot >= 0 and relative_slot < avatar_turn_timer_indicators.size():
			var network_indicator := avatar_turn_timer_indicators[relative_slot]
			var total_seconds := float(snapshot.get("active_auto_turn_total_seconds", AUTO_TURN_DURATION_SECONDS))
			network_indicator.visible = true
			network_indicator.set_time_remaining(
				float(snapshot.get("active_auto_turn_remaining_seconds", total_seconds)),
				total_seconds
			)
		return

	for indicator in avatar_turn_timer_indicators:
		indicator.visible = indicator == turn_timer_indicator and indicator.visible
	var last_card_auto_play_pending := _is_last_human_card_auto_play_pending()
	var should_show_timer := (
		last_card_auto_play_pending
		or (auto_turn_enabled and turn_timer_active and _is_human_decision_pending())
	)
	turn_timer_indicator.visible = should_show_timer
	if should_show_timer:
		if last_card_auto_play_pending:
			turn_timer_indicator.set_time_remaining(
				maxf(0.0, LAST_CARD_AUTO_PLAY_DELAY_SECONDS - turn_reminder_elapsed_seconds),
				LAST_CARD_AUTO_PLAY_DELAY_SECONDS
			)
		else:
			turn_timer_indicator.set_time_remaining(turn_timer_remaining, AUTO_TURN_DURATION_SECONDS)


func _resolve_human_turn_timeout() -> void:
	_stop_human_turn_timer()

	if game.current_round.state == Round.State.BIDDING:
		_play_automatic_human_bid()
		return

	if game.current_round.state == Round.State.PLAYING:
		_play_automatic_human_card()


func _play_automatic_human_bid() -> void:
	var cards_were_hidden := _is_dark_round() and not game.cards_are_dealt
	var bid := _choose_automatic_bid(HUMAN_PLAYER_INDEX)

	_commit_test_checkpoint()
	if not game.place_bid(HUMAN_PLAYER_INDEX, bid):
		action_text = "Время вышло, но автоматический заказ не удалось применить."
		_refresh_ui()
		return

	action_text = tr("ACTION_TIMEOUT_BID") % bid
	_add_history_event("ACTION_TIMEOUT_BID", [bid])
	_announce_dark_cards_dealt(cards_were_hidden)
	_save_current_session()
	_refresh_ui()
	_advance_automatic_actions()


func _play_automatic_human_card(
	is_last_card_auto_play := false,
	continue_automatic_actions := true
) -> void:
	var player := game.players[HUMAN_PLAYER_INDEX]
	var card: Card = pending_joker_card
	if card == null:
		card = _choose_automatic_card(player)

	if card == null:
		action_text = tr("ACTION_AUTO_CARD_MISSING")
		_refresh_ui()
		return

	var is_leading_joker := card.is_joker and game.active_trick == null
	var joker_mode: Trick.JokerMode = Trick.JokerMode.NONE
	var declared_suit := -1
	var played_successfully := false

	_commit_test_checkpoint()
	if card.is_joker:
		joker_mode = _choose_automatic_joker_mode(player)
		declared_suit = pending_joker_suit if pending_joker_suit >= 0 else _choose_automatic_joker_suit(player, joker_mode == Trick.JokerMode.NORMAL_CARD_WINS)
		played_successfully = game.play_card(HUMAN_PLAYER_INDEX, card, joker_mode, declared_suit)
	else:
		played_successfully = game.play_card(HUMAN_PLAYER_INDEX, card)

	if not played_successfully:
		action_text = tr("ACTION_AUTO_CARD_INVALID")
		_refresh_ui()
		return

	pending_joker_card = null
	pending_joker_suit = -1
	action_text = (
		tr("ACTION_LAST_CARD_AUTO_PLAYED") % card.get_card_name()
		if is_last_card_auto_play
		else tr("ACTION_TIMEOUT_CARD_PLAYED") % card.get_card_name()
	)
	_add_history(action_text)
	_record_play(game.players[HUMAN_PLAYER_INDEX].display_name, card, HUMAN_PLAYER_INDEX)
	if card.is_joker:
		_add_history_joker_rule(joker_mode, declared_suit, Trick.ForcedCardRank.NONE, is_leading_joker)
	_save_current_session()
	if continue_automatic_actions:
		_advance_automatic_actions()


func _try_auto_play_last_human_card(continue_automatic_actions := true) -> bool:
	# Do not take the last card away while the player is selecting/dragging it.
	if is_instance_valid(mobile_hand_input) and (mobile_hand_input.active_pointer != -1 or not mobile_hand_input.selected_key.is_empty()):
		return false
	if (
		not _is_last_human_card_auto_play_pending()
		or turn_reminder_elapsed_seconds < LAST_CARD_AUTO_PLAY_DELAY_SECONDS
	):
		return false
	_play_automatic_human_card(true, continue_automatic_actions)
	return true


func _is_last_human_card_auto_play_pending() -> bool:
	if (
		_is_steam_p2p_main_table_active()
		or not _is_human_decision_pending()
		or game.current_round.state != Round.State.PLAYING
		or game.players[HUMAN_PLAYER_INDEX].hand.size() != 1
	):
		return false
	# The five-second shortcut is only safe for an ordinary card. A Joker still
	# needs an explicit mode/suit decision even when it is the player's last card.
	if game.players[HUMAN_PLAYER_INDEX].hand[0].is_joker:
		return false
	return _get_legal_cards(game.players[HUMAN_PLAYER_INDEX]).size() == 1


func _is_card_available_to_human(card: Card) -> bool:
	if game.active_trick == null:
		return true

	return game.active_trick.is_card_allowed_for_player(game.players[HUMAN_PLAYER_INDEX], card)


func _can_prepare_local_premove() -> bool:
	return (
		not is_bug_report_review_mode
		and pending_joker_card == null
		and game.current_round.state == Round.State.PLAYING
		and game.active_trick != null
		and not game.active_trick.played_cards.is_empty()
		and _get_current_player_index() != HUMAN_PLAYER_INDEX
		and not game.active_trick.played_by.has(HUMAN_PLAYER_INDEX)
	)


func _handle_local_premove_card_pressed(card: Card) -> void:
	if not _can_prepare_local_premove() or not _is_card_available_to_human(card):
		return
	local_premove_round_number = game.current_round.number
	local_premove_tricks_played = game.current_round.tricks_played
	if local_premove_card == card:
		_clear_local_premove()
		action_text = "Предварительный ход отменён."
	elif local_premove_candidate == card:
		local_premove_candidate = null
		local_premove_card = card
		action_text = "Предварительный ход готов: %s сыграет автоматически в твой ход." % card.get_card_name()
	else:
		local_premove_candidate = card
		local_premove_card = null
		action_text = "Предварительный ход: нажми %s ещё раз для подтверждения." % card.get_card_name()
	_refresh_ui()


func _try_apply_local_premove() -> bool:
	if local_premove_card == null:
		return false
	var card := local_premove_card
	if (
		local_premove_round_number != game.current_round.number
		or local_premove_tricks_played != game.current_round.tricks_played
		or card not in game.players[HUMAN_PLAYER_INDEX].hand
		or not _is_card_available_to_human(card)
	):
		_clear_local_premove()
		return false

	_prepare_test_checkpoint()
	if card.is_joker:
		_clear_local_premove()
		_capture_bug_report_timeline("Перед условием заранее выбранного Джокера")
		pending_joker_card = card
		pending_joker_suit = -1
		action_text = "Предварительно выбран Джокер: укажи, берёт он взятку или нет."
		return true

	_capture_bug_report_timeline("Перед предварительным ходом: %s" % card.get_card_name())
	_commit_test_checkpoint()
	if not game.play_card(HUMAN_PLAYER_INDEX, card):
		_clear_local_premove()
		return false
	_clear_local_premove()
	_stop_human_turn_timer()
	action_text = "Предварительный ход: ты играешь %s." % card.get_card_name()
	_record_play("Ты", card, HUMAN_PLAYER_INDEX)
	_save_current_session()
	return true


func _sync_local_premove_scope() -> void:
	if local_premove_candidate == null and local_premove_card == null:
		return
	var selected_card: Card = local_premove_card if local_premove_card != null else local_premove_candidate
	if (
		local_premove_round_number != game.current_round.number
		or local_premove_tricks_played != game.current_round.tricks_played
		or selected_card == null
		or selected_card not in game.players[HUMAN_PLAYER_INDEX].hand
		or game.active_trick == null
		or game.active_trick.played_by.has(HUMAN_PLAYER_INDEX)
	):
		_clear_local_premove()
		return
	if _get_current_player_index() == HUMAN_PLAYER_INDEX and local_premove_card == null:
		_clear_local_premove()


func _clear_local_premove() -> void:
	local_premove_candidate = null
	local_premove_card = null
	local_premove_round_number = -1
	local_premove_tricks_played = -1


func _choose_automatic_bid(player_index: int) -> int:
	var player := game.players[player_index]
	var is_dark_bid := game.current_round.round_type == Round.RoundType.DARK
	var min_bid := 2 if is_dark_bid else 0
	var max_bid := 4 if is_dark_bid else game.current_round.cards_per_player

	if bot_difficulty == BotDifficulty.EASY:
		return _choose_random_valid_bid(player_index, min_bid, max_bid)

	var desired_bid := bot_random.randi_range(2, 4) if is_dark_bid else _estimate_automatic_bid(player)
	if bot_difficulty == BotDifficulty.HARD and not is_dark_bid:
		var planned_bid := BotMonteCarloStrategy.choose_bid(game, player_index, bot_random, _is_local_team_match())
		if planned_bid >= 0:
			return planned_bid
		desired_bid = _estimate_hard_automatic_bid(player)

	var closest_bid := _find_closest_valid_bid(player_index, desired_bid, min_bid, max_bid)

	if closest_bid >= 0:
		return closest_bid

	return _find_closest_valid_bid(player_index, desired_bid, 0, game.current_round.cards_per_player)


func _choose_random_valid_bid(player_index: int, min_bid: int, max_bid: int) -> int:
	var valid_bids: Array[int] = []

	for bid_value in game.current_round.cards_per_player + 1:
		var bid: int = bid_value
		if bid < min_bid or bid > max_bid:
			continue
		if game.current_round.can_place_bid(player_index, bid):
			valid_bids.append(bid)

	if valid_bids.is_empty():
		return _find_closest_valid_bid(player_index, 0, 0, game.current_round.cards_per_player)

	var random_index: int = bot_random.randi_range(0, valid_bids.size() - 1)
	return valid_bids[random_index]


func _find_closest_valid_bid(player_index: int, desired_bid: int, min_bid: int, max_bid: int) -> int:
	var closest_bid: int = -1
	var closest_difference: int = game.current_round.cards_per_player + 1

	for bid_value in game.current_round.cards_per_player + 1:
		var bid: int = bid_value
		if bid < min_bid or bid > max_bid:
			continue

		if not game.current_round.can_place_bid(player_index, bid):
			continue

		var difference: int = absi(bid - desired_bid)
		if difference < closest_difference:
			closest_bid = bid
			closest_difference = difference

	return closest_bid


func _choose_automatic_card(player: Player) -> Card:
	var legal_cards := _get_legal_cards(player)

	if legal_cards.is_empty():
		return null

	if bot_difficulty == BotDifficulty.EASY:
		var random_index: int = bot_random.randi_range(0, legal_cards.size() - 1)
		return legal_cards[random_index]

	if bot_difficulty == BotDifficulty.HARD:
		return _choose_hard_automatic_card(player, legal_cards)

	var wants_trick := _bot_wants_trick(player)

	if game.active_trick == null:
		if game.current_round.round_type == Round.RoundType.MISERE:
			return _select_misere_lead_card(player, legal_cards)
		if wants_trick:
			var safe_regular_lead := _select_safe_winning_lead_card(player, legal_cards)
			if safe_regular_lead != null:
				return safe_regular_lead
			return _get_joker_from_cards(legal_cards)

		var low_lead_card := _select_non_joker_card_by_strength(legal_cards, false)
		return low_lead_card if low_lead_card != null else legal_cards[0]

	if wants_trick:
		var weakest_winning_regular_card: Card = _select_weakest_winning_regular_card(legal_cards)
		if weakest_winning_regular_card != null:
			return weakest_winning_regular_card

		var taking_joker := _get_joker_from_cards(legal_cards)
		if taking_joker != null and _should_spend_joker_for_trick(player, legal_cards):
			return taking_joker

		# Взятку уже невозможно забрать: сохраняем сильные карты для следующего захода.
		var weakest_losing_regular_card := _select_weakest_losing_regular_card(legal_cards)
		if weakest_losing_regular_card != null:
			return weakest_losing_regular_card

		return _select_card_by_strength(legal_cards, true)

	if _should_shed_high_card_in_misere(legal_cards):
		return _select_non_joker_card_by_strength(legal_cards, true)

	var discarding_joker := _get_joker_from_cards(legal_cards)
	if discarding_joker != null:
		return discarding_joker

	return _select_card_by_strength(legal_cards, false)


func _choose_hard_automatic_card(player: Player, legal_cards: Array[Card]) -> Card:
	if _should_shed_high_card_in_misere(legal_cards):
		return _select_non_joker_card_by_strength(legal_cards, true)
	var planning_cards := legal_cards.duplicate()
	var wants_trick := _bot_wants_trick(player)
	var held_joker := _get_joker_from_cards(planning_cards)
	if (
		wants_trick
		and held_joker != null
		and planning_cards.size() > 1
		and not _should_spend_joker_for_trick(player, planning_cards)
	):
		planning_cards.erase(held_joker)
	var planned_card: Card = BotMonteCarloStrategy.choose_card(
		game,
		player.player_id,
		planning_cards,
		bot_random,
		_is_local_team_match(),
		BotMonteCarloStrategy.DEFAULT_SIMULATION_COUNT
	)
	if planned_card != null:
		return planned_card

	# The existing deterministic rules remain a safe fallback if no sampled
	# world could be completed (for example after loading an old malformed save).

	if game.active_trick == null:
		if game.current_round.round_type == Round.RoundType.GOLDEN:
			return _select_golden_lead_card(legal_cards, game.current_round.trump)
		if game.current_round.round_type == Round.RoundType.MISERE:
			return _select_misere_lead_card(player, legal_cards)
		if wants_trick:
			var safe_regular_lead := _select_safe_winning_lead_card(player, legal_cards)
			return safe_regular_lead if safe_regular_lead != null else _get_joker_from_cards(legal_cards)

		var weak_regular_lead := _select_non_joker_card_by_strength(legal_cards, false)
		return weak_regular_lead if weak_regular_lead != null else legal_cards[0]

	if wants_trick:
		var weakest_winning_regular_card := _select_weakest_winning_regular_card(legal_cards)
		if weakest_winning_regular_card != null:
			return weakest_winning_regular_card

		var taking_joker := _get_joker_from_cards(legal_cards)
		if taking_joker != null and _should_spend_joker_for_trick(player, legal_cards):
			return taking_joker

		# Даже при невыполненном заказе не тратим туза, если эта взятка проиграна.
		var weakest_losing_regular_card := _select_weakest_losing_regular_card(legal_cards)
		if weakest_losing_regular_card != null:
			return weakest_losing_regular_card

		return _select_card_by_strength(legal_cards, true)

	if _should_shed_high_card_in_misere(legal_cards):
		return _select_non_joker_card_by_strength(legal_cards, true)

	var weakest_losing_regular_card := _select_weakest_losing_regular_card(legal_cards)
	if weakest_losing_regular_card != null:
		return weakest_losing_regular_card

	var discarding_joker := _get_joker_from_cards(legal_cards)
	if discarding_joker != null:
		return discarding_joker

	return _select_card_by_strength(legal_cards, false)


func _estimate_automatic_bid(player: Player) -> int:
	if player.hand.is_empty():
		return 0

	var estimate := 0
	var trump_cards := 0
	var high_non_trump_cards := 0

	for card in player.hand:
		if card.is_joker:
			estimate += 1
			continue

		if card.suit == game.current_round.trump:
			trump_cards += 1
			if card.rank >= Card.Rank.TEN:
				estimate += 1
		elif card.rank == Card.Rank.ACE:
			high_non_trump_cards += 1
		elif card.rank == Card.Rank.KING:
			high_non_trump_cards += 1

	estimate += floori(float(high_non_trump_cards) / 2.0)

	if trump_cards >= 3 and estimate == 0:
		estimate = 1

	return clampi(estimate, 0, game.current_round.cards_per_player)


func _estimate_hard_automatic_bid(player: Player) -> int:
	var estimate := _estimate_automatic_bid(player)
	var aces := 0
	var high_trumps := 0

	for card in player.hand:
		if card.is_joker:
			continue

		if card.rank == Card.Rank.ACE:
			aces += 1
		if game.current_round.trump != Round.TrumpSuit.NONE and card.suit == game.current_round.trump and card.rank >= Card.Rank.JACK:
			high_trumps += 1

	if aces >= 2:
		estimate += 1
	if high_trumps >= 2:
		estimate += 1

	return clampi(estimate, 0, game.current_round.cards_per_player)


func _get_legal_cards(player: Player) -> Array[Card]:
	var legal_cards: Array[Card] = []

	for card in player.hand:
		if game.active_trick == null or game.active_trick.can_play_card(player, card):
			legal_cards.append(card)

	return legal_cards


func _select_weakest_winning_regular_card(legal_cards: Array[Card]) -> Card:
	var winning_cards: Array[Card] = []

	for card in legal_cards:
		if not card.is_joker and _would_regular_card_win_current_trick(card):
			winning_cards.append(card)

	return _select_card_by_strength(winning_cards, false)


func _select_weakest_losing_regular_card(legal_cards: Array[Card]) -> Card:
	var losing_cards: Array[Card] = []

	for card in legal_cards:
		if not card.is_joker and not _would_regular_card_win_current_trick(card):
			losing_cards.append(card)

	return _select_card_by_strength(losing_cards, false)


func _would_regular_card_win_current_trick(card: Card) -> bool:
	if card.is_joker or game.active_trick == null:
		return false

	var active_trick: Trick = game.active_trick
	var simulated_trick := Trick.new()
	simulated_trick.player_count = active_trick.played_cards.size() + 1
	simulated_trick.trump = active_trick.trump
	simulated_trick.lead_suit = active_trick.lead_suit
	simulated_trick.joker_mode = active_trick.joker_mode
	simulated_trick.declared_suit = active_trick.declared_suit
	simulated_trick.forced_card_rank = active_trick.forced_card_rank
	simulated_trick.played_cards.assign(active_trick.played_cards)
	simulated_trick.played_by.assign(active_trick.played_by)
	simulated_trick.played_cards.append(card)
	simulated_trick.played_by.append(-1)

	return simulated_trick.get_winner_index() == -1


func _should_shed_high_card_in_misere(legal_cards: Array[Card]) -> bool:
	if (
		game.current_round.round_type != Round.RoundType.MISERE
		or game.active_trick == null
		or game.active_trick.played_cards.size() != game.players.size() - 1
		or _get_joker_from_cards(legal_cards) != null
	):
		return false

	var regular_cards: Array[Card] = []

	for card in legal_cards:
		if card.is_joker:
			continue

		regular_cards.append(card)
		if not _would_regular_card_win_current_trick(card):
			return false

	return not regular_cards.is_empty()


func _bot_wants_trick(player: Player) -> bool:
	if game.current_round.round_type == Round.RoundType.GOLDEN:
		return true

	if game.current_round.round_type == Round.RoundType.MISERE:
		return false

	# После перебора точный заказ уже не вернуть, поэтому выгоднее продолжать
	# собирать взятки: перебор приносит очки, недобор оставляет штраф.
	return player.bid != player.tricks_taken


func _should_spend_joker_for_trick(player: Player, legal_cards: Array[Card]) -> bool:
	if game.current_round.round_type == Round.RoundType.GOLDEN:
		return true
	if player.tricks_taken > player.bid:
		return true

	var regular_cards := 0
	for card in legal_cards:
		if not card.is_joker:
			regular_cards += 1
	if regular_cards == 0:
		return true

	var tricks_still_needed := maxi(0, player.bid - player.tricks_taken)
	# Джокер гарантирует будущую взятку. Тратим его раньше конца только тогда,
	# когда для выполнения заказа уже необходимо забрать каждую оставшуюся.
	return tricks_still_needed > 0 and player.hand.size() <= tricks_still_needed


func _select_misere_lead_card(player: Player, cards: Array[Card]) -> Card:
	cards = BotMonteCarloStrategy._filter_misere_lead_candidates(
		game,
		player.player_id,
		cards
	)
	var regular_cards: Array[Card] = []
	var safely_coverable_cards: Array[Card] = []
	var cards_with_live_suit: Array[Card] = []
	for card in cards:
		if card.is_joker:
			continue
		regular_cards.append(card)
		var unseen_ranks := _get_unseen_regular_ranks_for_suit(player, card.suit)
		if not unseen_ranks.is_empty():
			cards_with_live_suit.append(card)
		for unseen_rank in unseen_ranks:
			if unseen_rank > card.rank:
				safely_coverable_cards.append(card)
				break

	if not safely_coverable_cards.is_empty():
		# Сбрасываем наиболее опасную старшую карту, которую ещё может накрыть
		# известная несыгранная карта соперника.
		return _select_card_by_strength(safely_coverable_cards, true)
	if not cards_with_live_suit.is_empty():
		return _select_card_by_strength(cards_with_live_suit, false)
	if not regular_cards.is_empty():
		return _select_card_by_strength(regular_cards, false)
	return _get_joker_from_cards(cards)


func _get_unseen_regular_ranks_for_suit(player: Player, suit: int) -> Array[int]:
	var known_ranks: Dictionary = {}
	for card in game.played_cards_this_round:
		if not card.is_joker and card.suit == suit:
			known_ranks[card.rank] = true
	for card in player.hand:
		if not card.is_joker and card.suit == suit:
			known_ranks[card.rank] = true

	var unseen_ranks: Array[int] = []
	for rank in Card.Rank.values():
		# Семёрка пик в этой колоде является Джокером, а не обычной картой.
		if suit == Card.Suit.SPADES and rank == Card.Rank.SEVEN:
			continue
		if not known_ranks.has(rank):
			unseen_ranks.append(rank)
	return unseen_ranks


func _select_safe_winning_lead_card(player: Player, cards: Array[Card]) -> Card:
	var regular_cards: Array[Card] = []
	var guaranteed_winners: Array[Card] = []
	for card in cards:
		if card.is_joker:
			continue
		regular_cards.append(card)
		var has_unseen_higher_card := false
		for unseen_rank in _get_unseen_regular_ranks_for_suit(player, card.suit):
			if unseen_rank > card.rank:
				has_unseen_higher_card = true
				break
		if not has_unseen_higher_card:
			guaranteed_winners.append(card)

	# Сначала используем карту, которую уже никто не может накрыть. Если такой
	# нет, сбрасываем слабую и сохраняем короля/даму до выхода старшей карты.
	if not guaranteed_winners.is_empty():
		return _select_card_by_strength(guaranteed_winners, false)
	if not regular_cards.is_empty():
		return _select_card_by_strength(regular_cards, false)
	return null


func _select_golden_lead_card(cards: Array[Card], trump: Round.TrumpSuit) -> Card:
	var joker := _get_joker_from_cards(cards)
	if joker != null:
		return joker

	for card in cards:
		if not card.is_joker and card.suit == trump and card.rank == Card.Rank.ACE:
			return card
	for card in cards:
		if not card.is_joker and card.suit != trump and card.rank == Card.Rank.ACE:
			return card

	var non_trumps: Array[Card] = []
	var trumps: Array[Card] = []
	for card in cards:
		if card.is_joker:
			continue
		if card.suit == trump:
			trumps.append(card)
		else:
			non_trumps.append(card)
	# Без гарантированной старшей карты не дарим козырного короля неизвестному
	# тузу: сначала выпускаем младшую некозырную карту и сохраняем силу.
	if not non_trumps.is_empty():
		return _select_card_by_strength(non_trumps, false)
	return _select_card_by_strength(trumps, false)


func _get_joker_from_cards(cards: Array[Card]) -> Card:
	for card in cards:
		if card.is_joker:
			return card

	return null


func _select_non_joker_card_by_strength(cards: Array[Card], choose_highest: bool) -> Card:
	var non_joker_cards: Array[Card] = []

	for card in cards:
		if not card.is_joker:
			non_joker_cards.append(card)

	return _select_card_by_strength(non_joker_cards, choose_highest)


func _select_card_by_strength(cards: Array[Card], choose_highest: bool) -> Card:
	var selected_card: Card

	for card in cards:
		if selected_card == null:
			selected_card = card
			continue

		var card_strength := _get_automatic_card_strength(card)
		var selected_strength := _get_automatic_card_strength(selected_card)
		var replaces_selected := card_strength > selected_strength if choose_highest else card_strength < selected_strength

		if replaces_selected:
			selected_card = card

	return selected_card


func _get_automatic_card_strength(card: Card) -> int:
	if card.is_joker:
		return 100

	var strength := card.rank

	if game.current_round.trump != Round.TrumpSuit.NONE and card.suit == game.current_round.trump:
		strength += 20

	if game.active_trick != null and card.suit == game.active_trick.lead_suit:
		strength += 10

	return strength


func _choose_joker_suit(player: Player, prefer_rare_suit := false) -> int:
	var suit_counts: Array[int] = [0, 0, 0, 0]

	for card in player.hand:
		if not card.is_joker:
			suit_counts[card.suit] += 1

	var selected_suit := Card.Suit.CLUBS

	for suit in Card.Suit.values():
		if prefer_rare_suit:
			if suit_counts[suit] < suit_counts[selected_suit]:
				selected_suit = suit
		elif suit_counts[suit] > suit_counts[selected_suit]:
			selected_suit = suit

	return selected_suit


func _choose_automatic_joker_mode(player: Player) -> Trick.JokerMode:
	if bot_difficulty == BotDifficulty.EASY:
		return Trick.JokerMode.JOKER_WINS if bot_random.randi_range(0, 1) == 0 else Trick.JokerMode.NORMAL_CARD_WINS

	return BotMonteCarloStrategy.choose_joker_mode(game, player.player_id, _is_local_team_match())


func _choose_automatic_joker_suit(player: Player, prefer_rare_suit: bool) -> int:
	if bot_difficulty == BotDifficulty.EASY:
		return bot_random.randi_range(Card.Suit.CLUBS, Card.Suit.DIAMONDS)

	return _choose_joker_suit(player, prefer_rare_suit)


func _get_active_trick_text() -> String:
	var play_texts := PackedStringArray()

	for card_index in game.active_trick.played_cards.size():
		play_texts.append("%s: %s" % [
			game.players[game.active_trick.played_by[card_index]].display_name,
			game.active_trick.played_cards[card_index].get_card_name()
		])

	var declaration_text := _get_active_joker_declaration_text()
	var title := "Текущая взятка"

	if not declaration_text.is_empty():
		title += "\n%s" % declaration_text

	return "%s\n%s" % [title, "   •   ".join(play_texts)]


func _get_active_joker_declaration_text() -> String:
	if game.active_trick == null or game.active_trick.played_cards.is_empty():
		return ""

	if not game.active_trick.played_cards[0].is_joker:
		return ""

	return _get_joker_declaration_text(
		game.active_trick.joker_mode,
		game.active_trick.declared_suit,
		game.active_trick.forced_card_rank
	)


func _get_joker_rule_text(
	mode: Trick.JokerMode,
	declared_suit: int,
	forced_card_rank: Trick.ForcedCardRank,
	is_leading_joker: bool
) -> String:
	if not is_leading_joker:
		return tr("JOKER_TAKES") if mode == Trick.JokerMode.JOKER_WINS else tr("JOKER_DISCARD")
	var suit_name := _get_localized_suit_name(declared_suit)
	if forced_card_rank == Trick.ForcedCardRank.HIGHEST:
		return tr("JOKER_PLAY_HIGH_TAKES" if mode == Trick.JokerMode.JOKER_WINS else "JOKER_PLAY_HIGH_NOT_TAKES") % suit_name
	if forced_card_rank == Trick.ForcedCardRank.LOWEST:
		return tr("JOKER_PLAY_LOW_TAKES" if mode == Trick.JokerMode.JOKER_WINS else "JOKER_PLAY_LOW_NOT_TAKES") % suit_name
	match mode:
		Trick.JokerMode.JOKER_WINS:
			return "%s: %s" % [suit_name, tr("JOKER_TAKES")]
		Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS:
			return tr("JOKER_HIGH_TAKES") % suit_name
		Trick.JokerMode.LOWEST_DECLARED_CARD_WINS:
			return tr("JOKER_LOW_TAKES") % suit_name
	return tr("HISTORY_JOKER_NORMAL") % suit_name


func _get_joker_declaration_text(
	mode: Trick.JokerMode,
	declared_suit: int,
	forced_card_rank: Trick.ForcedCardRank
) -> String:
	var suit_symbol := _get_suit_symbol(declared_suit)
	var winner_text := "Джокер забирает" if mode == Trick.JokerMode.JOKER_WINS else "Джокер не забирает"

	if forced_card_rank == Trick.ForcedCardRank.HIGHEST:
		return "Условие: кладите старшую %s — %s" % [suit_symbol, winner_text]

	if forced_card_rank == Trick.ForcedCardRank.LOWEST:
		return "Условие: кладите младшую %s — %s" % [suit_symbol, winner_text]

	match mode:
		Trick.JokerMode.JOKER_WINS:
			return "Условие: %s — Джокер забирает" % suit_symbol
		Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS:
			return "Условие: %s — старшая масть забирает" % suit_symbol
		Trick.JokerMode.LOWEST_DECLARED_CARD_WINS:
			return "Условие: %s — младшая масть забирает" % suit_symbol

	return "Условие: %s — обычный розыгрыш" % suit_symbol


func _get_localized_suit_name(suit: int) -> String:
	match suit:
		Card.Suit.CLUBS:
			return tr("SUIT_CLUBS")
		Card.Suit.SPADES:
			return tr("SUIT_SPADES")
		Card.Suit.HEARTS:
			return tr("SUIT_HEARTS")
		Card.Suit.DIAMONDS:
			return tr("SUIT_DIAMONDS")
	return "?"


func _get_suit_icon_path(symbol: String) -> String:
	match symbol:
		"♣":
			return "res://Assets/UI/suit_clubs.svg"
		"♠":
			return "res://Assets/UI/suit_spades.svg"
		"♥":
			return "res://Assets/UI/suit_hearts.svg"
		"♦":
			return "res://Assets/UI/suit_diamonds.svg"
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

	return "?"


func _get_localized_trump_name(trump: int) -> String:
	match trump:
		Round.TrumpSuit.CLUBS:
			return "♣"
		Round.TrumpSuit.SPADES:
			return "♠"
		Round.TrumpSuit.HEARTS:
			return "♥"
		Round.TrumpSuit.DIAMONDS:
			return "♦"
		Round.TrumpSuit.NONE:
			return tr("TRUMP_NONE_NAME")
	return tr("TRUMP_UNDEFINED_NAME")


func _get_localized_card_name(card: Card) -> String:
	if card == null:
		return "—"
	var rank_name := str(int(card.rank) + 6)
	match card.rank:
		Card.Rank.TEN:
			rank_name = "10"
		Card.Rank.JACK:
			rank_name = "J" if interface_locale in ["en", "pl"] else "В"
		Card.Rank.QUEEN:
			rank_name = "Q" if interface_locale in ["en", "pl"] else "Д"
		Card.Rank.KING:
			rank_name = "K" if interface_locale in ["en", "pl"] else "К"
		Card.Rank.ACE:
			rank_name = "A" if interface_locale in ["en", "pl"] else "Т"
	var compact_name := "%s%s" % [rank_name, _get_suit_symbol(card.suit)]
	return "%s %s (%s)" % ["🃏", tr("JOKER_NAME"), compact_name] if card.is_joker else compact_name


func _format_suit_symbols_for_dark_ui(plain_text: String) -> String:
	return _replace_suit_symbols_with_icons(plain_text)


func _format_suit_symbols_for_light_ui(plain_text: String) -> String:
	return _replace_suit_symbols_with_icons(plain_text)


func _replace_suit_symbols_with_icons(plain_text: String) -> String:
	var safe_text := plain_text.replace("[", "[lb]")
	for symbol in ["♣", "♠", "♥", "♦"]:
		safe_text = safe_text.replace(symbol, "[img=22x22]%s[/img]" % _get_suit_icon_path(symbol))
	return safe_text

func _get_round_type_display_name(round_type: int) -> String:
	match round_type:
		Round.RoundType.DARK:
			return tr("ROUND_DARK")
		Round.RoundType.NO_TRUMP:
			return tr("ROUND_NO_TRUMP")
		Round.RoundType.GOLDEN:
			return tr("ROUND_GOLDEN")
		Round.RoundType.MISERE:
			return tr("ROUND_MISERE")
	return tr("ROUND_NORMAL")


func _get_network_scheduled_trump_text(mode_name: String, round_data: Dictionary) -> String:
	var scheduled_trump := int(round_data.get("trump", Round.TrumpSuit.NONE))
	if scheduled_trump == Round.TrumpSuit.NONE:
		return tr("TRUMP_SPECIAL_NONE") % mode_name
	return tr("TRUMP_SPECIAL_SUIT") % [mode_name, _get_localized_trump_name(scheduled_trump)]


func _get_cards_per_player_for_current_round() -> int:
	if _is_dark_round() or _is_no_trump_round() or _is_golden_round() or _is_misere_round():
		return 9

	if normal_round_index < 8:
		return normal_round_index + 1

	return 9


func _get_trump_for_current_round() -> Round.TrumpSuit:
	if _is_misere_round():
		return _get_fixed_trump_for_special_round(misere_round_index)

	if _is_golden_round():
		return _get_fixed_trump_for_special_round(golden_round_index)

	if _is_no_trump_round():
		return Round.TrumpSuit.NONE

	if _is_dark_round():
		match dark_round_index:
			0:
				return Round.TrumpSuit.CLUBS
			1:
				return Round.TrumpSuit.SPADES
			2:
				return Round.TrumpSuit.HEARTS
			3:
				return Round.TrumpSuit.DIAMONDS
			_:
				return Round.TrumpSuit.NONE

	if normal_round_index < 8:
		return Round.TrumpSuit.RANDOM

	match normal_round_index - 8:
		0:
			return Round.TrumpSuit.CLUBS
		1:
			return Round.TrumpSuit.SPADES
		2:
			return Round.TrumpSuit.HEARTS
		3:
			return Round.TrumpSuit.DIAMONDS
		_:
			return Round.TrumpSuit.NONE


func _get_fixed_trump_for_special_round(round_index: int) -> Round.TrumpSuit:
	match round_index:
		0:
			return Round.TrumpSuit.CLUBS
		1:
			return Round.TrumpSuit.SPADES
		2:
			return Round.TrumpSuit.HEARTS
		3:
			return Round.TrumpSuit.DIAMONDS
		_:
			return Round.TrumpSuit.NONE


func _get_current_round_type() -> Round.RoundType:
	if _is_misere_round():
		return Round.RoundType.MISERE

	if _is_golden_round():
		return Round.RoundType.GOLDEN

	if _is_no_trump_round():
		return Round.RoundType.NO_TRUMP

	return Round.RoundType.DARK if _is_dark_round() else Round.RoundType.NORMAL


func _is_dark_round() -> bool:
	return dark_round_index >= 0 and no_trump_round_index < 0


func _is_no_trump_round() -> bool:
	return no_trump_round_index >= 0 and golden_round_index < 0


func _is_golden_round() -> bool:
	return golden_round_index >= 0 and misere_round_index < 0


func _is_misere_round() -> bool:
	return misere_round_index >= 0


func _is_full_game_complete() -> bool:
	return (
		_is_misere_round()
		and misere_round_index >= MISERE_ROUND_COUNT - 1
		and game.current_round.state == Round.State.FINISHED
	)


func _is_normal_round() -> bool:
	return dark_round_index < 0


func _can_start_next_round() -> bool:
	return (
		normal_round_index < NORMAL_ROUND_COUNT - 1
		or dark_round_index < DARK_ROUND_COUNT - 1
		or no_trump_round_index < NO_TRUMP_ROUND_COUNT - 1
		or golden_round_index < GOLDEN_ROUND_COUNT - 1
		or misere_round_index < MISERE_ROUND_COUNT - 1
	)


func _get_phase_text(phase_name: String) -> String:
	if _is_misere_round():
		return tr("TABLE_MISERE_PROGRESS") % [misere_round_index + 1, MISERE_ROUND_COUNT, phase_name]

	if _is_golden_round():
		return tr("TABLE_GOLDEN_PROGRESS") % [golden_round_index + 1, GOLDEN_ROUND_COUNT, phase_name]

	if _is_no_trump_round():
		return tr("TABLE_NO_TRUMP_PROGRESS") % [no_trump_round_index + 1, NO_TRUMP_ROUND_COUNT, phase_name]

	if _is_dark_round():
		return tr("TABLE_DARK_PROGRESS") % [dark_round_index + 1, DARK_ROUND_COUNT, phase_name]

	return tr("TABLE_ROUND_PROGRESS") % [normal_round_index + 1, NORMAL_ROUND_COUNT, phase_name]


func _round_uses_bids() -> bool:
	return _round_type_uses_bids(game.current_round.round_type)


func _round_type_uses_bids(round_type: int) -> bool:
	return (
		round_type == Round.RoundType.NORMAL
		or round_type == Round.RoundType.DARK
		or round_type == Round.RoundType.NO_TRUMP
	)


func _get_special_trump_text(mode_name: String) -> String:
	if game.current_round.trump == Round.TrumpSuit.NONE:
		return tr("TRUMP_SPECIAL_NONE") % mode_name

	return tr("TRUMP_SPECIAL_SUIT") % [mode_name, _get_localized_trump_name(game.current_round.trump)]


func _announce_dark_cards_dealt(cards_were_hidden: bool) -> void:
	if cards_were_hidden and game.cards_are_dealt:
		action_text = tr("ACTION_ALL_BIDS_DONE")
		_add_history_event("ACTION_ALL_BIDS_DONE")


func _prepare_test_checkpoint() -> void:
	pending_test_checkpoint = _create_test_checkpoint()
	undo_requests_for_current_decision = 0
	_reset_undo_vote_states()


func _commit_test_checkpoint() -> void:
	if pending_test_checkpoint.is_empty():
		return

	test_checkpoints.append(pending_test_checkpoint.duplicate())
	pending_test_checkpoint.clear()


func _create_test_checkpoint() -> Dictionary:
	return {
		"game": game.create_snapshot(),
		"last_trick_text": last_trick_text,
		"recent_actions": recent_actions.duplicate()
	}


const HISTORY_EVENT_PREFIX := "@history:"


func _add_history_event(key: String, args: Array = []) -> void:
	recent_actions.append(HISTORY_EVENT_PREFIX + JSON.stringify({"key": key, "args": args}))


func _add_history_round_start(format_key: String, round_key: String, index: int, total: int, dealer: String, first_player: String) -> void:
	_add_history_event("HISTORY_ROUND_START_EVENT", [format_key, round_key, index, total, dealer, first_player])


func _add_history_card_play(player_name: String, card: Card) -> void:
	_add_history_event("HISTORY_CARD_PLAY_EVENT", [player_name, card.suit, card.rank, card.is_joker])


func _add_history_joker_rule(mode: Trick.JokerMode, declared_suit: int, forced_card_rank: Trick.ForcedCardRank, is_leading_joker: bool) -> void:
	_add_history_event("HISTORY_JOKER_RULE_EVENT", [mode, declared_suit, forced_card_rank, is_leading_joker])


func _add_history(action: String) -> void:
	recent_actions.append(action)


func _get_localized_history_lines(lines: PackedStringArray) -> PackedStringArray:
	var localized_lines: PackedStringArray = []
	for line in lines:
		localized_lines.append(_localize_canonical_history_line(line))
	return localized_lines


func _localize_history_event(line: String) -> String:
	var payload = JSON.parse_string(line.trim_prefix(HISTORY_EVENT_PREFIX))
	if not payload is Dictionary:
		return line
	var key := str((payload as Dictionary).get("key", ""))
	var args: Array = (payload as Dictionary).get("args", [])
	if key == "HISTORY_ROUND_START_EVENT" and args.size() >= 6:
		var result := tr(str(args[0])) % [tr(str(args[1])), int(args[2]), int(args[3]), str(args[4])]
		if not str(args[5]).is_empty():
			result += tr("ROUND_FIRST_PLAYER") % str(args[5])
		return result
	if key == "HISTORY_CARD_PLAY_EVENT" and args.size() >= 4:
		var card := _create_card(int(args[1]), int(args[2]), bool(args[3]))
		return tr("ACTION_PLAYER_PLAYED") % [str(args[0]), _get_localized_card_name(card)]
	if key == "HISTORY_JOKER_RULE_EVENT" and args.size() >= 4:
		return _get_joker_rule_text(int(args[0]), int(args[1]), int(args[2]), bool(args[3]))
	var translated := tr(key)
	if args.is_empty():
		return translated
	return translated % args if args.size() > 1 else translated % args[0]


func _localize_canonical_history_line(line: String) -> String:
	if line.begins_with(HISTORY_EVENT_PREFIX):
		return _localize_history_event(line)
	var legacy_round_start := _localize_legacy_round_start(line)
	if not legacy_round_start.is_empty():
		return legacy_round_start
	if line == "Все заказы сделаны. Карты сданы — начинается розыгрыш.":
		return tr("ACTION_ALL_BIDS_DONE")
	if line == "Обычная серия из 13 раздач завершена. Далее — тёмные раздачи.":
		return tr("HISTORY_NORMAL_SERIES_DONE")
	if line == "Тёмная серия из 5 раздач завершена. Далее — бескозырка.":
		return tr("HISTORY_DARK_SERIES_DONE")
	if line == "Бескозырная серия из 4 раздач завершена. Далее — золотые раздачи.":
		return tr("HISTORY_NO_TRUMP_SERIES_DONE")
	if line == "Золотая серия из 5 раздач завершена. Далее — мизерные раздачи.":
		return tr("HISTORY_GOLDEN_SERIES_DONE")
	if line == "Мизерная серия из 5 раздач завершена. Полный локальный цикл партии сыгран.":
		return tr("HISTORY_MISERE_SERIES_DONE")
	if line == "Раздача завершена.":
		return tr("HISTORY_ROUND_FINISHED")
	var patterns := [
		{"regex": "^(.+) сыграл (.+)\\.$", "key": "ACTION_PLAYER_PLAYED"},
		{"regex": "^(.+) заказывает ([0-9]+)\\.$", "key": "ACTION_PLAYER_BID"},
		{"regex": "^Ты заказываешь ([0-9]+)\\.$", "key": "ACTION_YOU_BID"},
		{"regex": "^Взятку забирает (.+)\\.$", "key": "ACTION_TRICK_WINNER"},
		{"regex": "^Козырь: (.+)\\.$", "key": "HISTORY_TRUMP"},
		{"regex": "^Первым заказывает: (.+)\\.$", "key": "HISTORY_FIRST_BID"},
		{"regex": "^Раздача без заказов\\. Первым ходит: (.+)\\.$", "key": "HISTORY_FIRST_PLAY_NO_BIDS"},
		{"regex": "^Раздача завершена\\. Следующим сдаёт (.+)\\.$", "key": "HISTORY_NEXT_DEALER"},
		{"regex": "^Время вышло: за тебя выбран заказ ([0-9]+)\\.$", "key": "ACTION_TIMEOUT_BID"},
		{"regex": "^Ты включил звук «(.+)»\\.$", "key": "HISTORY_SOUND_PLAYED"},
	]
	for pattern_data in patterns:
		var regex := RegEx.new()
		if regex.compile(str(pattern_data["regex"])) != OK:
			continue
		var match_result := regex.search(line)
		if match_result == null:
			continue
		var captures: Array = []
		for capture_index in range(1, match_result.get_group_count() + 1):
			captures.append(match_result.get_string(capture_index))
		if str(pattern_data["key"]) == "ACTION_PLAYER_PLAYED" and captures.size() > 0 and str(captures[0]) == "Ты":
			captures[0] = tr("PLAYER_YOU")
		if str(pattern_data["key"]) == "ACTION_PLAYER_BID" and captures.size() > 1:
			captures[1] = int(captures[1])
		elif str(pattern_data["key"]) in ["ACTION_YOU_BID", "ACTION_TIMEOUT_BID"] and captures.size() > 0:
			captures[0] = int(captures[0])
		var translated_template := tr(str(pattern_data["key"]))
		return translated_template % captures if captures.size() > 1 else translated_template % captures[0]
	return line


func _localize_legacy_round_start(line: String) -> String:
	var regex := RegEx.new()
	if regex.compile("^(Обычная|Тёмная|Бескозырка|Золотая|Мизерная)(?: раздача)? ([0-9]+) из ([0-9]+)\\. (.+)$") != OK:
		return ""
	var found := regex.search(line)
	if found == null:
		return ""
	var round_keys := {"Обычная": "ROUND_NORMAL", "Тёмная": "ROUND_DARK", "Бескозырка": "ROUND_NO_TRUMP", "Золотая": "ROUND_GOLDEN", "Мизерная": "ROUND_MISERE"}
	var format_key := "ROUND_START_DARK" if found.get_string(1) == "Тёмная" else "ROUND_START_NO_BIDS" if found.get_string(1) in ["Золотая", "Мизерная"] else "ROUND_START_WITH_DEALER"
	var remainder := found.get_string(4)
	var dealer_regex := RegEx.new()
	dealer_regex.compile("(?:сдающий|Сдающий):? ([^.]+)\\.")
	var dealer_match := dealer_regex.search(remainder)
	if dealer_match == null:
		return ""
	var result := tr(format_key) % [tr(str(round_keys[found.get_string(1)])), int(found.get_string(2)), int(found.get_string(3)), dealer_match.get_string(1)]
	var first_regex := RegEx.new()
	first_regex.compile("Первым заказывает и ходит ([^.]+)\\.")
	var first_match := first_regex.search(remainder)
	if first_match != null:
		result += tr("ROUND_FIRST_PLAYER") % first_match.get_string(1)
	return result


func _run_joker_rule_checks() -> void:
	var player := Player.new(0, "Проверка")
	var leader := Player.new(1, "Заход")
	var joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var discard_card := _create_card(Card.Suit.CLUBS, Card.Rank.SIX)
	var lead_card := _create_card(Card.Suit.DIAMONDS, Card.Rank.TEN)

	player.receive_card(joker)
	player.receive_card(discard_card)
	leader.receive_card(lead_card)

	var trick := Trick.new()
	trick.setup(1, 2, Round.TrumpSuit.HEARTS)
	assert(trick.play_card(leader, lead_card), "Проверка: заходящая карта должна быть сыграна.")
	assert(trick.can_play_card(player, discard_card), "Джокер не должен запрещать обычный сброс.")
	assert(trick.can_play_card(player, joker), "Джокер должен оставаться допустимым специальным ходом.")

	var joker_suit_leader := Player.new(1, "Заход в пику")
	var joker_suit_lead_card := _create_card(Card.Suit.SPADES, Card.Rank.TEN)
	joker_suit_leader.receive_card(joker_suit_lead_card)

	var joker_suit_trick := Trick.new()
	joker_suit_trick.setup(1, 2, Round.TrumpSuit.HEARTS)
	assert(joker_suit_trick.play_card(joker_suit_leader, joker_suit_lead_card), "Проверка: заход в пику должен быть сыгран.")
	assert(joker_suit_trick.can_play_card(player, discard_card), "Джокер 7♠ не должен считаться обычной пиковой картой.")
	assert(joker_suit_trick.can_play_card(player, joker), "Джокер должен оставаться добровольным ходом.")

	var actual_club_card := _create_card(Card.Suit.CLUBS, Card.Rank.EIGHT)
	player.receive_card(actual_club_card)
	var suited_leader := Player.new(1, "Заход в кресту")
	var suited_lead_card := _create_card(Card.Suit.CLUBS, Card.Rank.JACK)
	suited_leader.receive_card(suited_lead_card)

	var suited_trick := Trick.new()
	suited_trick.setup(1, 2, Round.TrumpSuit.HEARTS)
	assert(suited_trick.play_card(suited_leader, suited_lead_card), "Проверка: заход в кресту должен быть сыгран.")
	assert(suited_trick.can_play_card(player, joker), "Джокер должен быть доступен даже при наличии обычной масти захода.")
	assert(suited_trick.can_play_card(player, actual_club_card), "Обычная карта масти захода должна быть доступна.")

	var no_trump_leader := Player.new(1, "Заход в бескозырке")
	var no_trump_lead_card := _create_card(Card.Suit.CLUBS, Card.Rank.QUEEN)
	no_trump_leader.receive_card(no_trump_lead_card)

	var no_trump_trick := Trick.new()
	no_trump_trick.setup(1, 2, Round.TrumpSuit.NONE)
	assert(no_trump_trick.play_card(no_trump_leader, no_trump_lead_card), "Проверка: заход в бескозырке должен быть сыгран.")
	assert(no_trump_trick.can_play_card(player, joker), "В бескозырке Джокер должен быть доступен при наличии масти захода.")

	var response_leader := Player.new(0, "Заход")
	var response_joker_player := Player.new(1, "Сброс Джокера")
	var response_last_player := Player.new(2, "Старшая карта")
	var response_lead_card := _create_card(Card.Suit.DIAMONDS, Card.Rank.TEN)
	var response_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var response_winning_card := _create_card(Card.Suit.DIAMONDS, Card.Rank.JACK)
	response_leader.receive_card(response_lead_card)
	response_joker_player.receive_card(response_joker)
	response_last_player.receive_card(response_winning_card)

	var response_trick := Trick.new()
	response_trick.setup(0, 3, Round.TrumpSuit.HEARTS)
	assert(response_trick.play_card(response_leader, response_lead_card), "Проверка: обычный заход должен быть сыгран.")
	assert(response_trick.play_card(response_joker_player, response_joker, Trick.JokerMode.NORMAL_CARD_WINS), "Проверка: Джокер должен сбрасываться без заказа победителя.")
	assert(response_trick.play_card(response_last_player, response_winning_card), "Проверка: старшая карта масти захода должна быть сыграна.")
	assert(response_trick.get_winner_index() == 2, "Сброшенный Джокер не должен менять обычного победителя взятки.")

	var trump_response_player := Player.new(0, "Ответ козырем")
	var trump_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var actual_trump_card := _create_card(Card.Suit.CLUBS, Card.Rank.EIGHT)
	var trump_leader := Player.new(1, "Заход козырем")
	var trump_lead_card := _create_card(Card.Suit.CLUBS, Card.Rank.KING)
	trump_response_player.receive_card(trump_joker)
	trump_response_player.receive_card(actual_trump_card)
	trump_leader.receive_card(trump_lead_card)

	var trump_trick := Trick.new()
	trump_trick.setup(1, 2, Round.TrumpSuit.CLUBS)
	assert(trump_trick.play_card(trump_leader, trump_lead_card), "Проверка: заход козырем должен быть сыгран.")
	assert(trump_trick.can_play_card(trump_response_player, trump_joker), "При заходе козырем Джокер должен быть доступен.")
	assert(trump_trick.can_play_card(trump_response_player, actual_trump_card), "Обычный козырь должен оставаться доступен.")

	var joker_leader := Player.new(0, "Джокер-заход")
	var forced_player := Player.new(1, "Старшая бубна")
	var leading_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var diamond_queen := _create_card(Card.Suit.DIAMONDS, Card.Rank.QUEEN)
	var diamond_ace := _create_card(Card.Suit.DIAMONDS, Card.Rank.ACE)
	joker_leader.receive_card(leading_joker)
	forced_player.receive_card(diamond_queen)
	forced_player.receive_card(diamond_ace)

	var forced_trick := Trick.new()
	forced_trick.setup(0, 2, Round.TrumpSuit.DIAMONDS)
	assert(
		forced_trick.play_card(
			joker_leader,
			leading_joker,
			Trick.JokerMode.JOKER_WINS,
			Card.Suit.DIAMONDS,
			Trick.ForcedCardRank.HIGHEST
		),
		"Проверка: Джокер должен объявить старшую бубну."
	)
	assert(not forced_trick.can_play_card(forced_player, diamond_queen), "При заказе старшей бубны нельзя положить даму при наличии туза.")
	assert(forced_trick.can_play_card(forced_player, diamond_ace), "При заказе старшей бубны туз должен быть обязательным.")

	var free_trump_player := Player.new(1, "Свободный козырь")
	var heart_six := _create_card(Card.Suit.HEARTS, Card.Rank.SIX)
	var heart_ace := _create_card(Card.Suit.HEARTS, Card.Rank.ACE)
	free_trump_player.receive_card(heart_six)
	free_trump_player.receive_card(heart_ace)
	var free_trump_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var free_trump_leader := Player.new(0, "Джокер-заход")
	free_trump_leader.receive_card(free_trump_joker)

	var free_trump_trick := Trick.new()
	free_trump_trick.setup(0, 2, Round.TrumpSuit.HEARTS)
	assert(
		free_trump_trick.play_card(
			free_trump_leader,
			free_trump_joker,
			Trick.JokerMode.JOKER_WINS,
			Card.Suit.SPADES,
			Trick.ForcedCardRank.HIGHEST
		),
		"Проверка: Джокер должен объявить старшую пику."
	)
	assert(free_trump_trick.can_play_card(free_trump_player, heart_six), "При отсутствии заказанной масти можно выбрать любой козырь.")
	assert(free_trump_trick.can_play_card(free_trump_player, heart_ace), "Старшинство обязательного козыря выбирается свободно.")

	var alternative_player := Player.new(1, "Козырь или Джокер")
	var alternative_trump := _create_card(Card.Suit.HEARTS, Card.Rank.TEN)
	var alternative_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var alternative_leader := Player.new(0, "Заход в пику")
	var alternative_lead := _create_card(Card.Suit.SPADES, Card.Rank.NINE)
	alternative_player.receive_card(alternative_trump)
	alternative_player.receive_card(alternative_joker)
	alternative_leader.receive_card(alternative_lead)
	var alternative_trick := Trick.new()
	alternative_trick.setup(0, 2, Round.TrumpSuit.HEARTS)
	assert(alternative_trick.play_card(alternative_leader, alternative_lead), "Проверка: заход в отсутствующую масть должен быть сыгран.")
	assert(alternative_trick.can_play_card(alternative_player, alternative_trump), "При отсутствии масти обычный козырь должен быть доступен.")
	assert(alternative_trick.can_play_card(alternative_player, alternative_joker), "При отсутствии масти Джокер должен оставаться альтернативой козырю.")

	var fallback_leader := Player.new(0, "Джокер-заход")
	var fallback_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var fallback_first := Player.new(1, "Сброс 1")
	var fallback_second := Player.new(2, "Сброс 2")
	var fallback_third := Player.new(3, "Сброс 3")
	fallback_leader.receive_card(fallback_joker)
	fallback_first.receive_card(_create_card(Card.Suit.CLUBS, Card.Rank.SIX))
	fallback_second.receive_card(_create_card(Card.Suit.DIAMONDS, Card.Rank.EIGHT))
	fallback_third.receive_card(_create_card(Card.Suit.CLUBS, Card.Rank.JACK))

	var fallback_trick := Trick.new()
	fallback_trick.setup(0, 4, Round.TrumpSuit.HEARTS)
	assert(fallback_trick.play_card(fallback_leader, fallback_joker, Trick.JokerMode.NORMAL_CARD_WINS, Card.Suit.SPADES, Trick.ForcedCardRank.LOWEST), "Проверка: Джокер должен объявить младшую пику без взятки.")
	assert(fallback_trick.play_card(fallback_first, fallback_first.hand[0]), "Первый сброс должен быть допустим.")
	assert(fallback_trick.play_card(fallback_second, fallback_second.hand[0]), "Второй сброс должен быть допустим.")
	assert(fallback_trick.play_card(fallback_third, fallback_third.hand[0]), "Третий сброс должен быть допустим.")
	assert(fallback_trick.get_winner_index() == 0, "Если нет заказанной масти и козыря, Джокер должен забрать взятку.")

	var spade_leader := Player.new(0, "Джокер-заход")
	var spade_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var spade_player := Player.new(1, "Шестёрка пик")
	var spade_discard_one := Player.new(2, "Сброс 1")
	var spade_discard_two := Player.new(3, "Сброс 2")
	spade_leader.receive_card(spade_joker)
	spade_player.receive_card(_create_card(Card.Suit.SPADES, Card.Rank.SIX))
	spade_discard_one.receive_card(_create_card(Card.Suit.CLUBS, Card.Rank.EIGHT))
	spade_discard_two.receive_card(_create_card(Card.Suit.DIAMONDS, Card.Rank.NINE))

	var spade_trick := Trick.new()
	spade_trick.setup(0, 4, Round.TrumpSuit.HEARTS)
	assert(spade_trick.play_card(spade_leader, spade_joker, Trick.JokerMode.NORMAL_CARD_WINS, Card.Suit.SPADES, Trick.ForcedCardRank.LOWEST), "Проверка: Джокер должен объявить младшую пику без взятки.")
	assert(spade_trick.play_card(spade_player, spade_player.hand[0]), "Шестёрка пик должна быть обязательной.")
	assert(spade_trick.play_card(spade_discard_one, spade_discard_one.hand[0]), "Первый сброс должен быть допустим.")
	assert(spade_trick.play_card(spade_discard_two, spade_discard_two.hand[0]), "Второй сброс должен быть допустим.")
	assert(spade_trick.get_winner_index() == 1, "Шестёрка пик должна перебивать виртуальную младшую пику Джокера.")


func _run_score_rule_checks() -> void:
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.DARK, 3, 3) == 45,
		"Точный тёмный заказ должен давать +15 за каждую взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.DARK, 3, 2) == -10,
		"Недобор в тёмной раздаче должен штрафоваться на −10 за взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.DARK, 0, 0) == 50,
		"Нулевой тёмный заказ должен давать +50."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.NO_TRUMP, 3, 3) == 45,
		"Точный заказ в бескозырке должен давать +15 за каждую взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.NO_TRUMP, 3, 2) == -10,
		"Недобор в бескозырке должен штрафоваться на −10 за взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.NO_TRUMP, 3, 4) == 1,
		"Перебор в бескозырке должен давать +1 за лишнюю взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.NO_TRUMP, 0, 0) == 5,
		"Нулевой заказ в бескозырке должен давать +5."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.GOLDEN, 3, 3) == 60,
		"Золотая раздача должна давать +20 за каждую взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.GOLDEN, 0, 0) == -50,
		"Ноль взяток в золотой раздаче должен давать −50."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.MISERE, 3, 3) == -60,
		"Мизерная раздача должна отнимать 20 за каждую взятку."
	)
	assert(
		ScoreCalculator.calculate_round_score(Round.RoundType.MISERE, 0, 0) == 50,
		"Ноль взяток в мизерной раздаче должен давать +50."
	)


func _run_dark_round_checks() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(9, Round.RoundType.DARK, Round.TrumpSuit.CLUBS, false),
		"Тёмная раздача должна запускаться без сдачи карт."
	)
	assert(not test_game.cards_are_dealt, "До заказов карты в тёмной раздаче должны быть скрыты.")

	for player in test_game.players:
		assert(player.hand.is_empty(), "До заказов у игрока не должно быть карт на руках.")

	for bid_number in test_game.players.size():
		var player_index := test_game.current_round.current_player_index
		assert(test_game.place_bid(player_index, 0), "Нулевой заказ должен быть допустим в тёмной раздаче.")

	assert(test_game.cards_are_dealt, "После последнего заказа карты должны быть сданы.")

	for player in test_game.players:
		assert(player.hand.size() == 9, "После заказов каждый игрок должен получить 9 карт.")


func _run_no_trump_round_checks() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(9, Round.RoundType.NO_TRUMP, Round.TrumpSuit.NONE),
		"Бескозырная раздача должна запускаться."
	)
	assert(test_game.cards_are_dealt, "В бескозырке карты должны быть сданы до заказов.")
	assert(test_game.current_round.state == Round.State.BIDDING, "В бескозырке должен быть этап заказов.")

	for player in test_game.players:
		assert(player.hand.size() == 9, "В бескозырке каждый игрок должен получить 9 карт.")

	for bid_number in test_game.players.size():
		var player_index := test_game.current_round.current_player_index
		assert(test_game.place_bid(player_index, 0), "Нулевой заказ должен быть допустим в бескозырке.")

	assert(test_game.current_round.state == Round.State.PLAYING, "После заказов бескозырка должна перейти к розыгрышу.")


func _run_no_bid_round_checks() -> void:
	_assert_no_bid_round(Round.RoundType.GOLDEN, "Золотая")
	_assert_no_bid_round(Round.RoundType.MISERE, "Мизерная")


func _assert_no_bid_round(round_type: Round.RoundType, mode_name: String) -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(9, round_type, Round.TrumpSuit.CLUBS),
		"%s раздача должна запускаться." % mode_name
	)
	assert(test_game.cards_are_dealt, "%s раздача должна сразу раздать карты." % mode_name)
	assert(test_game.current_round.state == Round.State.PLAYING, "%s раздача должна сразу перейти к розыгрышу без заказов." % mode_name)

	for player in test_game.players:
		assert(player.hand.size() == 9, "%s: каждый игрок должен получить 9 карт." % mode_name)
		assert(player.bid == -1, "%s: у игрока не должно быть заказа." % mode_name)


func _run_round_history_checks() -> void:
	var original_actions: PackedStringArray = recent_actions.duplicate()
	recent_actions.clear()

	for action_number in 8:
		_add_history("Проверка журнала %d" % action_number)

	assert(recent_actions.size() == 8, "Проверка журнала: должны сохраняться все действия раздачи.")
	assert(recent_actions[0] == "Проверка журнала 0", "Проверка журнала: ранние действия не должны удаляться.")
	recent_actions = original_actions


func _run_hand_sort_checks() -> void:
	var diamond_six := _create_card(Card.Suit.DIAMONDS, Card.Rank.SIX)
	var heart_eight := _create_card(Card.Suit.HEARTS, Card.Rank.EIGHT)
	var spade_joker := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true)
	var club_ace := _create_card(Card.Suit.CLUBS, Card.Rank.ACE)
	var club_eight := _create_card(Card.Suit.CLUBS, Card.Rank.EIGHT)
	var source_cards: Array[Card] = [diamond_six, heart_eight, spade_joker, club_ace, club_eight]
	var suit_sorted_cards := _sort_cards_for_display(source_cards, Round.TrumpSuit.CLUBS, HandSortMode.BY_SUIT)
	var trumps_left_cards := _sort_cards_for_display(source_cards, Round.TrumpSuit.CLUBS, HandSortMode.TRUMPS_LEFT)

	assert(suit_sorted_cards[0] == club_eight, "Проверка сортировки: при порядке по мастям первой должна быть младшая трефа.")
	assert(suit_sorted_cards[1] == club_ace, "Проверка сортировки: туз трефы должен идти после младшей трефы.")
	assert(trumps_left_cards[0] == spade_joker, "Проверка сортировки: Джокер должен быть слева.")
	assert(trumps_left_cards[1] == club_eight, "Проверка сортировки: козыри должны идти после Джокера.")
	assert(trumps_left_cards[2] == club_ace, "Проверка сортировки: козыри должны сохранять порядок по возрастанию.")
	assert(source_cards[0] == diamond_six, "Проверка сортировки: отображение не должно менять реальную руку.")


func _run_bot_rule_checks() -> void:
	var original_game := game
	var original_bot_difficulty: BotDifficulty = bot_difficulty
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(9, Round.RoundType.NORMAL, Round.TrumpSuit.HEARTS),
		"Проверка бота: обычная раздача должна запускаться."
	)
	game = test_game

	var estimated_bid := _estimate_automatic_bid(game.players[1])
	assert(estimated_bid >= 0 and estimated_bid <= 9, "Проверка бота: оценка заказа должна быть в допустимом диапазоне.")

	while game.current_round.state == Round.State.BIDDING:
		var player_index := game.current_round.current_player_index
		var valid_bid := -1

		for bid in game.current_round.cards_per_player + 1:
			if game.current_round.can_place_bid(player_index, bid):
				valid_bid = bid
				break

		assert(valid_bid >= 0, "Проверка бота: должен существовать допустимый заказ.")
		assert(game.place_bid(player_index, valid_bid), "Проверка бота: допустимый заказ должен приниматься.")

	var lead_player_index := _get_current_player_index()
	var lead_player := game.players[lead_player_index]
	var lead_card := _select_non_joker_card_by_strength(lead_player.hand, false)
	assert(lead_card != null, "Проверка бота: у ведущего должна быть обычная карта.")
	assert(game.play_card(lead_player_index, lead_card), "Проверка бота: ведущая карта должна быть сыграна.")

	var response_player := game.players[_get_current_player_index()]
	var response_card := _choose_automatic_card(response_player)
	assert(response_card != null, "Проверка бота: бот должен выбрать карту в ответ.")
	assert(game.active_trick.can_play_card(response_player, response_card), "Проверка бота: выбранная карта должна быть допустима.")
	response_player.bid = 1
	response_player.tricks_taken = 2
	assert(_bot_wants_trick(response_player), "Проверка бота: после перебора обычный и сложный бот должны продолжать брать взятки.")

	assert(test_game.start_round(9, Round.RoundType.GOLDEN, Round.TrumpSuit.CLUBS), "Проверка бота: золотая раздача должна запускаться.")
	assert(_bot_wants_trick(game.players[_get_current_player_index()]), "Проверка бота: в золотой раздаче бот должен стремиться брать взятки.")
	var unsafe_trump_king := _create_card(Card.Suit.CLUBS, Card.Rank.KING)
	var safe_low_lead := _create_card(Card.Suit.HEARTS, Card.Rank.SIX)
	var golden_leads: Array[Card] = [unsafe_trump_king, safe_low_lead]
	assert(
		_select_golden_lead_card(golden_leads, Round.TrumpSuit.CLUBS) == safe_low_lead,
		"Проверка бота: без козырного туза сложный бот не должен дарить козырного короля."
	)
	assert(test_game.start_round(9, Round.RoundType.MISERE, Round.TrumpSuit.CLUBS), "Проверка бота: мизерная раздача должна запускаться.")
	assert(not _bot_wants_trick(game.players[_get_current_player_index()]), "Проверка бота: в мизерной раздаче бот должен избегать взяток.")
	for player in test_game.players:
		player.hand.clear()
	var misere_memory_bot := game.players[_get_current_player_index()]
	var exhausted_spade := _create_card(Card.Suit.SPADES, Card.Rank.SIX)
	var coverable_heart := _create_card(Card.Suit.HEARTS, Card.Rank.KING)
	misere_memory_bot.receive_card(exhausted_spade)
	misere_memory_bot.receive_card(coverable_heart)
	for rank in Card.Rank.values():
		if rank != Card.Rank.SIX:
			game.played_cards_this_round.append(_create_card(Card.Suit.SPADES, rank))
	bot_difficulty = BotDifficulty.HARD
	assert(
		_choose_automatic_card(misere_memory_bot) == coverable_heart,
		"Проверка бота: на мизере нельзя заходить полностью вышедшей мастью, если есть карта, которую ещё могут накрыть."
	)
	assert(test_game.start_round(9, Round.RoundType.DARK, Round.TrumpSuit.CLUBS, false), "Проверка бота: тёмная раздача должна запускаться.")
	var dark_player_index := game.current_round.current_player_index
	var dark_bid := _choose_automatic_bid(dark_player_index)
	assert(dark_bid >= 2 and dark_bid <= 4, "Проверка бота: тёмный заказ должен быть от 2 до 4.")
	assert(game.current_round.can_place_bid(dark_player_index, dark_bid), "Проверка бота: тёмный заказ должен быть допустим.")

	assert(test_game.start_round(1, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS), "Проверка бота: раздача для сохранения Джокера должна запускаться.")
	test_game.current_round.start_playing_without_bids()
	for player in test_game.players:
		player.hand.clear()

	var joker_check_leader_index: int = test_game.current_round.current_player_index
	var joker_check_bot_index: int = (joker_check_leader_index + 1) % test_game.players.size()
	var heart_lead := _create_card(Card.Suit.HEARTS, Card.Rank.NINE)
	var saving_trump := _create_card(Card.Suit.CLUBS, Card.Rank.EIGHT)
	var saving_joker := _create_card(Card.Suit.DIAMONDS, Card.Rank.SEVEN, true)
	test_game.players[joker_check_leader_index].receive_card(heart_lead)
	test_game.players[joker_check_bot_index].receive_card(saving_trump)
	test_game.players[joker_check_bot_index].receive_card(saving_joker)
	test_game.players[joker_check_bot_index].bid = 1
	assert(test_game.play_card(joker_check_leader_index, heart_lead), "Проверка бота: ведущая карта для сохранения Джокера должна быть сыграна.")
	var joker_saving_choice: Card = _choose_automatic_card(test_game.players[joker_check_bot_index])
	assert(joker_saving_choice == saving_trump, "Проверка бота: обычный козырь должен сохранять Джокера.")

	assert(test_game.start_round(2, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS), "Проверка бота: раздача для обязательного Джокера должна запускаться.")
	test_game.current_round.start_playing_without_bids()
	for player in test_game.players:
		player.hand.clear()

	joker_check_leader_index = test_game.current_round.current_player_index
	joker_check_bot_index = (joker_check_leader_index + 1) % test_game.players.size()
	var ace_trump_lead := _create_card(Card.Suit.CLUBS, Card.Rank.ACE)
	var losing_trump := _create_card(Card.Suit.CLUBS, Card.Rank.KING)
	var required_joker := _create_card(Card.Suit.DIAMONDS, Card.Rank.SEVEN, true)
	test_game.players[joker_check_leader_index].receive_card(ace_trump_lead)
	test_game.players[joker_check_bot_index].receive_card(losing_trump)
	test_game.players[joker_check_bot_index].receive_card(required_joker)
	test_game.players[joker_check_bot_index].bid = 2
	assert(test_game.play_card(joker_check_leader_index, ace_trump_lead), "Проверка бота: ведущий туз-козырь должен быть сыгран.")
	var joker_required_choice: Card = _choose_automatic_card(test_game.players[joker_check_bot_index])
	assert(joker_required_choice == required_joker, "Проверка бота: Джокер должен быть выбран, когда обычный козырь не перебивает взятку.")

	assert(test_game.start_round(1, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS), "Проверка бота: раздача для сохранения туза должна запускаться.")
	test_game.current_round.start_playing_without_bids()
	for player in test_game.players:
		player.hand.clear()

	var discard_leader_index: int = test_game.current_round.current_player_index
	var discard_bot_index: int = (discard_leader_index + 1) % test_game.players.size()
	var trump_lead := _create_card(Card.Suit.CLUBS, Card.Rank.ACE)
	var low_discard := _create_card(Card.Suit.HEARTS, Card.Rank.SIX)
	var saved_ace := _create_card(Card.Suit.DIAMONDS, Card.Rank.ACE)
	test_game.players[discard_leader_index].receive_card(trump_lead)
	test_game.players[discard_bot_index].receive_card(low_discard)
	test_game.players[discard_bot_index].receive_card(saved_ace)
	test_game.players[discard_bot_index].bid = 2
	assert(test_game.play_card(discard_leader_index, trump_lead), "Проверка бота: козырная карта захода должна быть сыграна.")

	bot_difficulty = BotDifficulty.NORMAL
	var normal_discard_choice: Card = _choose_automatic_card(test_game.players[discard_bot_index])
	assert(normal_discard_choice == low_discard, "Проверка бота: обычный бот должен сохранить туза, если взятку уже не забрать.")
	bot_difficulty = BotDifficulty.HARD
	var hard_discard_choice: Card = _choose_automatic_card(test_game.players[discard_bot_index])
	assert(hard_discard_choice == low_discard, "Проверка бота: сложный бот должен сохранить туза, если взятку уже не забрать.")

	assert(test_game.start_round(1, Round.RoundType.MISERE, Round.TrumpSuit.CLUBS), "Проверка бота: мизерная раздача для сброса старшей карты должна запускаться.")
	for player in test_game.players:
		player.hand.clear()

	var misere_leader_index: int = test_game.current_round.current_player_index
	var misere_second_index: int = (misere_leader_index + 1) % test_game.players.size()
	var misere_third_index: int = (misere_leader_index + 2) % test_game.players.size()
	var misere_bot_index: int = (misere_leader_index + 3) % test_game.players.size()
	var nine_spades := _create_card(Card.Suit.SPADES, Card.Rank.NINE)
	var seven_spades := _create_card(Card.Suit.SPADES, Card.Rank.SEVEN)
	var six_spades := _create_card(Card.Suit.SPADES, Card.Rank.SIX)
	var ten_spades := _create_card(Card.Suit.SPADES, Card.Rank.TEN)
	var jack_spades := _create_card(Card.Suit.SPADES, Card.Rank.JACK)
	var king_spades := _create_card(Card.Suit.SPADES, Card.Rank.KING)
	test_game.players[misere_leader_index].receive_card(nine_spades)
	test_game.players[misere_second_index].receive_card(seven_spades)
	test_game.players[misere_third_index].receive_card(six_spades)
	test_game.players[misere_bot_index].receive_card(ten_spades)
	test_game.players[misere_bot_index].receive_card(jack_spades)
	test_game.players[misere_bot_index].receive_card(king_spades)
	assert(test_game.play_card(misere_leader_index, nine_spades), "Проверка бота: девятка пики должна быть сыграна.")
	assert(test_game.play_card(misere_second_index, seven_spades), "Проверка бота: семёрка пики должна быть сыграна.")
	assert(test_game.play_card(misere_third_index, six_spades), "Проверка бота: шестёрка пики должна быть сыграна.")
	var misere_choice: Card = _choose_automatic_card(test_game.players[misere_bot_index])
	assert(misere_choice == king_spades, "Проверка бота: в неизбежной мизерной взятке нужно сбрасывать старшую карту.")

	game = original_game
	bot_difficulty = original_bot_difficulty


func _run_network_snapshot_checks() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(2, Round.RoundType.GOLDEN, Round.TrumpSuit.CLUBS),
		"Проверка сети: тестовая раздача должна запускаться."
	)

	var lead_player_index := test_game.current_round.current_player_index
	var lead_card: Card = _select_non_joker_card_by_strength(test_game.players[lead_player_index].hand, false)
	var lead_played := false
	if lead_card == null:
		lead_card = test_game.players[lead_player_index].hand[0]
		lead_played = test_game.play_card(lead_player_index, lead_card, Trick.JokerMode.JOKER_WINS)
	else:
		lead_played = test_game.play_card(lead_player_index, lead_card)
	assert(
		lead_played,
		"Проверка сети: публичная карта должна быть сыграна."
	)

	var recipient_player_index := (lead_player_index + 1) % test_game.players.size()
	var player_snapshot: Dictionary = NetworkSnapshot.create_player_snapshot(test_game, recipient_player_index, 7)
	assert(
		NetworkSnapshot.is_player_snapshot_safe(player_snapshot, recipient_player_index),
		"Проверка сети: клиентский снимок не должен содержать закрытые карты соперников."
	)
	assert(
		player_snapshot["private_hand"].size() == test_game.players[recipient_player_index].hand.size(),
		"Проверка сети: игрок должен получить все карты только своей руки."
	)
	assert(
		player_snapshot["active_trick"]["played_cards"].size() == 1,
		"Проверка сети: сыгранная карта должна быть видна всем игрокам."
	)

	for player_data: Dictionary in player_snapshot["players"]:
		assert(
			not player_data.has("hand") and not player_data.has("cards"),
			"Проверка сети: в публичных данных игрока не должно быть его карт."
		)

	var host_snapshot: Dictionary = NetworkSnapshot.create_host_snapshot(test_game, 7)
	assert(
		host_snapshot["deck_cards"].size() == test_game.deck.cards_left(),
		"Проверка сети: хост должен хранить остаток общей колоды."
	)
	assert(
		host_snapshot["private_hands"].size() == test_game.players.size(),
		"Проверка сети: хост должен хранить закрытые руки всех игроков."
	)


func _run_local_match_host_checks() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(2, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS),
		"Проверка хоста: тестовая раздача должна запускаться."
	)

	var host = NetworkHost.new(test_game)
	var first_bidder_index := test_game.current_round.current_player_index
	var first_bid := NetworkCommand.new(
		NetworkCommand.Type.BID,
		first_bidder_index,
		test_game.round_number,
		host.revision,
		{"bid": 1}
	)
	var first_bid_result: Dictionary = host.apply_command(first_bid)
	assert(first_bid_result["accepted"], "Проверка хоста: допустимый заказ должен приниматься.")
	assert(host.revision == 1, "Проверка хоста: после принятой команды должна вырасти ревизия.")

	var stale_bid := NetworkCommand.new(
		NetworkCommand.Type.BID,
		test_game.current_round.current_player_index,
		test_game.round_number,
		0,
		{"bid": 0}
	)
	var stale_bid_result: Dictionary = host.apply_command(stale_bid)
	assert(
		not stale_bid_result["accepted"] and stale_bid_result["reason"] == "outdated_revision",
		"Проверка хоста: устаревшая команда не должна менять партию."
	)

	while test_game.current_round.state == Round.State.BIDDING:
		var bidder_index := test_game.current_round.current_player_index
		var bid_command := NetworkCommand.new(
			NetworkCommand.Type.BID,
			bidder_index,
			test_game.round_number,
			host.revision,
			{"bid": 0}
		)
		var bid_result: Dictionary = host.apply_command(bid_command)
		assert(bid_result["accepted"], "Проверка хоста: очередь допустимых заказов должна приниматься.")

	var lead_player_index := test_game.current_round.current_player_index
	var lead_card: Card
	for hand_card in test_game.players[lead_player_index].hand:
		if not hand_card.is_joker:
			lead_card = hand_card
			break
	assert(lead_card != null, "Проверка хоста: у заходящего должна быть обычная карта.")
	var play_command := NetworkCommand.new(
		NetworkCommand.Type.PLAY_CARD,
		lead_player_index,
		test_game.round_number,
		host.revision,
		{"card_key": "joker" if lead_card.is_joker else "%d_%d" % [lead_card.suit, lead_card.rank]}
	)
	var play_result: Dictionary = host.apply_command(play_command)
	assert(play_result["accepted"], "Проверка хоста: допустимый ход должен приниматься.")

	var rejected_play := NetworkCommand.new(
		NetworkCommand.Type.PLAY_CARD,
		lead_player_index,
		test_game.round_number,
		host.revision,
		{"card_key": "joker" if lead_card.is_joker else "%d_%d" % [lead_card.suit, lead_card.rank]}
	)
	var rejected_play_result: Dictionary = host.apply_command(rejected_play)
	assert(
		not rejected_play_result["accepted"] and rejected_play_result["reason"] == "rule_rejected",
		"Проверка хоста: игрок не может сходить второй раз вне очереди."
	)

	var player_snapshots := host.create_all_player_snapshots()
	assert(player_snapshots.size() == 4, "Проверка хоста: каждый игрок должен получить свой снимок.")
	for player_index in player_snapshots.size():
		assert(
			NetworkSnapshot.is_player_snapshot_safe(player_snapshots[player_index], player_index),
			"Проверка хоста: каждому игроку отправляется только безопасный снимок."
		)


func _run_network_special_round_checks() -> void:
	_run_network_joker_command_check()
	_run_network_dark_round_check()
	_run_network_no_trump_check()


func _run_network_joker_command_check() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(2, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS),
		"Проверка сети: обычная раздача для Джокера должна запускаться."
	)
	var host = NetworkHost.new(test_game)
	while test_game.current_round.state == Round.State.BIDDING:
		var bidder_index := test_game.current_round.current_player_index
		var bid_command := NetworkCommand.new(
			NetworkCommand.Type.BID,
			bidder_index,
			test_game.round_number,
			host.revision,
			{"bid": 0}
		)
		assert(host.apply_command(bid_command)["accepted"], "Проверка сети: заказ для Джокера должен приниматься.")

	var leader_index := test_game.current_round.current_player_index
	for player in test_game.players:
		player.hand.clear()
	test_game.players[leader_index].receive_card(_create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true))
	test_game.players[(leader_index + 1) % 4].receive_card(_create_card(Card.Suit.HEARTS, Card.Rank.SIX))
	test_game.players[(leader_index + 2) % 4].receive_card(_create_card(Card.Suit.DIAMONDS, Card.Rank.SIX))
	test_game.players[(leader_index + 3) % 4].receive_card(_create_card(Card.Suit.SPADES, Card.Rank.SIX))

	var joker_command := NetworkCommand.new(
		NetworkCommand.Type.PLAY_CARD,
		leader_index,
		test_game.round_number,
		host.revision,
		{
			"card_key": "joker",
			"joker_mode": Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS,
			"declared_suit": Card.Suit.SPADES,
			"forced_card_rank": Trick.ForcedCardRank.HIGHEST
		}
	)
	assert(
		host.apply_command(joker_command)["accepted"],
		"Проверка сети: ведущий должен принять Джокера с объявленной мастью и условием."
	)
	assert(
		test_game.active_trick.joker_mode == Trick.JokerMode.HIGHEST_DECLARED_CARD_WINS,
		"Проверка сети: условие Джокера должно попасть в состояние ведущего."
	)
	assert(
		test_game.active_trick.declared_suit == Card.Suit.SPADES,
		"Проверка сети: объявленная масть Джокера должна сохраниться у ведущего."
	)


func _run_network_dark_round_check() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(2, Round.RoundType.DARK, Round.TrumpSuit.CLUBS, false),
		"Проверка сети: тёмная раздача должна запускаться без карт на руках."
	)
	var host = NetworkHost.new(test_game)
	assert(not test_game.cards_are_dealt, "Проверка сети: тёмные карты не должны быть розданы до заказов.")

	while test_game.current_round.state == Round.State.BIDDING:
		var bidder_index := test_game.current_round.current_player_index
		var bid_command := NetworkCommand.new(
			NetworkCommand.Type.BID,
			bidder_index,
			test_game.round_number,
			host.revision,
			{"bid": 0}
		)
		assert(host.apply_command(bid_command)["accepted"], "Проверка сети: тёмный заказ должен приниматься ведущим.")

	assert(test_game.cards_are_dealt, "Проверка сети: после последнего тёмного заказа карты должны раздаваться.")
	for player_index in test_game.players.size():
		var player_snapshot := host.create_player_snapshot(player_index)
		assert(
			player_snapshot["private_hand"].size() == 2,
			"Проверка сети: игрок должен получить только свою руку после тёмных заказов."
		)


func _run_network_no_trump_check() -> void:
	var test_game := Game.new(["Игрок 1", "Игрок 2", "Игрок 3", "Игрок 4"])
	assert(
		test_game.start_round(2, Round.RoundType.NO_TRUMP, Round.TrumpSuit.NONE),
		"Проверка сети: бескозырная раздача должна запускаться."
	)
	var host = NetworkHost.new(test_game)
	while test_game.current_round.state == Round.State.BIDDING:
		var bidder_index := test_game.current_round.current_player_index
		var bid_command := NetworkCommand.new(
			NetworkCommand.Type.BID,
			bidder_index,
			test_game.round_number,
			host.revision,
			{"bid": 0}
		)
		assert(host.apply_command(bid_command)["accepted"], "Проверка сети: бескозырный заказ должен приниматься ведущим.")

	var leader_index := test_game.current_round.current_player_index
	var joker_player_index := (leader_index + 1) % 4
	for player in test_game.players:
		player.hand.clear()
	test_game.players[leader_index].receive_card(_create_card(Card.Suit.CLUBS, Card.Rank.SIX))
	test_game.players[joker_player_index].receive_card(_create_card(Card.Suit.SPADES, Card.Rank.SEVEN, true))
	test_game.players[joker_player_index].receive_card(_create_card(Card.Suit.CLUBS, Card.Rank.ACE))
	test_game.players[(leader_index + 2) % 4].receive_card(_create_card(Card.Suit.HEARTS, Card.Rank.SIX))
	test_game.players[(leader_index + 3) % 4].receive_card(_create_card(Card.Suit.DIAMONDS, Card.Rank.SIX))

	var lead_command := NetworkCommand.new(
		NetworkCommand.Type.PLAY_CARD,
		leader_index,
		test_game.round_number,
		host.revision,
		{"card_key": "0_0"}
	)
	assert(host.apply_command(lead_command)["accepted"], "Проверка сети: заход в бескозырке должен приниматься ведущим.")

	var joker_command := NetworkCommand.new(
		NetworkCommand.Type.PLAY_CARD,
		joker_player_index,
		test_game.round_number,
		host.revision,
		{"card_key": "joker", "joker_mode": Trick.JokerMode.JOKER_WINS}
	)
	assert(
		host.apply_command(joker_command)["accepted"],
		"Проверка сети: в бескозырке Джокер должен быть допустим даже при наличии масти захода."
	)


func _run_session_save_checks() -> void:
	var original_game := game
	var test_names: Array[String] = ["Тест 1", "Тест 2", "Тест 3", "Тест 4"]
	var test_game := Game.new(test_names)
	assert(test_game.start_round(2, Round.RoundType.NORMAL, Round.TrumpSuit.CLUBS), "Проверка сохранения: тестовая раздача должна запускаться.")
	test_game.current_round.start_playing_without_bids()
	game = test_game

	var leader_index := test_game.current_round.current_player_index
	var leading_card: Card = null
	for candidate_card in test_game.players[leader_index].hand:
		if not candidate_card.is_joker:
			leading_card = candidate_card
			break
	if leading_card == null:
		leading_card = _create_card(Card.Suit.CLUBS, Card.Rank.SIX)
		test_game.players[leader_index].receive_card(leading_card)
	assert(test_game.play_card(leader_index, leading_card), "Проверка сохранения: первая карта должна сыграться.")

	var saved_game_data := _serialize_game_state()
	var restored_game := _deserialize_game_state(saved_game_data, test_names)
	assert(restored_game != null, "Проверка сохранения: состояние игры должно восстановиться.")
	assert(restored_game.players.size() == test_game.players.size(), "Проверка сохранения: число игроков должно сохраниться.")
	assert(restored_game.deck.cards.size() == test_game.deck.cards.size(), "Проверка сохранения: остаток колоды должен сохраниться.")
	assert(restored_game.active_trick != null, "Проверка сохранения: незавершённая взятка должна сохраниться.")
	assert(restored_game.active_trick.played_cards.size() == 1, "Проверка сохранения: карта на столе должна сохраниться.")
	assert(restored_game.players[leader_index].hand.size() == test_game.players[leader_index].hand.size(), "Проверка сохранения: рука игрока должна сохраниться.")

	game = original_game


func _create_card(suit: Card.Suit, rank: Card.Rank, is_joker := false) -> Card:
	var card := Card.new()
	card.suit = suit
	card.rank = rank
	card.is_joker = is_joker
	return card


func _clear_children(container: Container) -> void:
	if container == menu_content:
		mobile_reading_page = false
		mobile_settings_page = false
		mobile_compact_menu = false
		_refresh_menu_presentation()
	for child in container.get_children():
		if child is Control:
			child.hide()
		if container == menu_content:
			# Keep retired controls in the tree until deferred deletion. Android
			# may still reference the tapped button during this input dispatch.
			child.process_mode = Node.PROCESS_MODE_DISABLED
			child.reparent(self)
		else:
			container.remove_child(child)
		child.queue_free()
