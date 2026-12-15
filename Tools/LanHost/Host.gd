extends Control

# Only this standalone host forces classic games to casual as well.
class PreviewServer extends WebSocketGameServer:
	func _sanitize_game_type(_value: String) -> String:
		return GAME_TYPE_CASUAL

const PORT := 8765
const MINT := Color("73ecc1")
const MUTED := Color("b4c6dc")
const AMBER := Color("ffd08a")
const INK := Color("0a1423")
var server: PreviewServer
var lock := TCPServer.new()
var address := OptionButton.new()
var refresh := Button.new()
var toggle := Button.new()
var state := Label.new()
var stats := Label.new()
var tip := Label.new()
var elapsed := 0.0
var confirm_stop := ConfirmationDialog.new()
var close_after_stop := false

static func is_private_v4(value: String) -> bool:
	var octets := value.split(".")
	if octets.size() != 4:
		return false
	for part in octets:
		if part.length() > 3 or not part.is_valid_int() or str(int(part)) != part or int(part) not in range(256):
			return false
	var a := int(octets[0])
	var b := int(octets[1])
	return a == 10 or (a == 172 and b >= 16 and b <= 31) or (a == 192 and b == 168)

func _addresses() -> PackedStringArray:
	var result := PackedStringArray()
	for ip in IP.get_local_addresses():
		if is_private_v4(ip) and not result.has(ip):
			result.append(ip)
	result.sort()
	return result

func _label(parent: Control, item: Label, caption: String, size_px: int, tint := Color.WHITE) -> void:
	item.text = caption
	item.add_theme_font_size_override("font_size", size_px)
	item.add_theme_color_override("font_color", tint)
	item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	parent.add_child(item)

func _style_button(button: Button, fill: Color, fg: Color) -> void:
	button.custom_minimum_size.y = 48
	button.add_theme_font_size_override("font_size", 18)
	for kind in ["normal", "hover", "pressed", "disabled"]:
		var style := StyleBoxFlat.new()
		style.bg_color = fill.lightened(0.12) if kind == "hover" else fill.darkened(0.3) if kind == "pressed" else Color("25354a") if kind == "disabled" else fill
		style.set_corner_radius_all(10)
		style.content_margin_left = 16
		style.content_margin_right = 16
		button.add_theme_stylebox_override(kind, style)
	for key in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		button.add_theme_color_override(key, fg)

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_tree().auto_accept_quit = false
	get_window().min_size = Vector2i(720, 540)
	var outer := MarginContainer.new()
	add_child(outer)
	outer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		outer.add_theme_constant_override("margin_" + side, 30)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 12)
	outer.add_child(box)
	_label(box, Label.new(), "PROJECT JOKER     /     LAN PREVIEW     •     2–6 ИГРОКОВ", 15, MINT)
	_label(box, Label.new(), "Домашний стол", 35)
	_label(box, Label.new(), "Выбери IPv4 компьютера в той же сети, что и телефоны.", 18, MUTED)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	box.add_child(row)
	address.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_style_button(address, Color("1e324a"), Color.WHITE)
	address.add_theme_font_size_override("font_size", 21)
	row.add_child(address)
	refresh.text = "Обновить"
	_style_button(refresh, Color("1e324a"), Color.WHITE)
	row.add_child(refresh)
	refresh.pressed.connect(_refresh)
	address.item_selected.connect(func(_i): _selection_changed())
	_style_button(toggle, MINT, INK)
	box.add_child(toggle)
	toggle.pressed.connect(_toggle)
	_label(box, state, "", 22, MINT)
	_label(box, stats, "", 17, MUTED)
	_label(box, tip, "", 17)
	tip.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_label(box, Label.new(), "Только доверенная сеть  •  UDP 8765  •  Без рейтинга  •  Android LAN 0.6.21", 15, MUTED)
	add_child(confirm_stop)
	confirm_stop.title = "Остановить сервер?"
	confirm_stop.dialog_text = "Игроки отключатся. Вернуться в начатую партию можно после перезапуска.\nЛобби без начатой партии не сохраняются."
	confirm_stop.ok_button_text = "Остановить"
	confirm_stop.cancel_button_text = "Отмена"
	confirm_stop.confirmed.connect(_stop)
	_refresh()

func _refresh() -> void:
	if server != null:
		return
	address.clear()
	var ips := _addresses()
	for ip in ips:
		address.add_item(ip)
	address.disabled = ips.is_empty()
	if ips.size() != 1:
		address.select(-1)
		address.text = "Нет локального IPv4" if ips.is_empty() else "Выбери адрес"
	_selection_changed()

func _selection_changed() -> void:
	tip.add_theme_color_override("font_color", Color.WHITE)
	toggle.text = "Запустить сервер"
	toggle.disabled = address.selected < 0
	_status("Сервер остановлен", MUTED)
	stats.text = "Подключи ПК и оба телефона к одной домашней сети."
	tip.text = "Если адресов несколько, сверь IPv4 адаптера Wi-Fi или Ethernet через ipconfig.\nНе выбирай VPN. Не отключай брандмауэр и не открывай порт на роутере."

func _status(caption: String, tint: Color) -> void:
	state.text = caption
	state.add_theme_color_override("font_color", tint)

func _profile() -> String:
	return "user://lan-v1/"

func _toggle() -> void:
	if server != null:
		_request_stop(false)
		return
	if address.selected < 0:
		return
	var ip := address.get_item_text(address.selected)
	if not _addresses().has(ip):
		_refresh()
		_status("Адрес изменился. Выбери сеть ещё раз.", AMBER)
		return
	# One local writer even if two windows select different adapters.
	if lock.listen(PORT, "127.0.0.1") != OK:
		_status("Уже запущен другой хост или занят локальный порт.", AMBER)
		return
	var host := PreviewServer.new()
	host.enable_duel_for_testing = true
	host.enable_trio_for_testing = true
	host.enable_wide_for_testing = true
	var base := _profile()
	var result := host.start(PORT, ip, base + "accounts.json", base + "matches.json")
	if result != OK:
		lock.stop()
		_status(host.status, AMBER)
		return
	server = host
	host.status_changed.connect(_on_host_status)
	refresh.disabled = true
	address.disabled = true
	toggle.text = "Остановить сервер"
	_status("Адрес для обоих телефонов:  " + ip, MINT)
	tip.text = "В сетевой игре введи адрес без порта. Создай «Дуэль → Турбо», на втором телефоне войди в ту же комнату.\nОставь окно открытым. Для проверки вернись в игру после перезапуска приложения."
	_update_stats()

func _on_host_status(message: String) -> void:
	# Routine room names and activity must not replace the connection address.
	if message.begins_with("Не удалось"):
		tip.text = message
		tip.add_theme_color_override("font_color", AMBER)

func _update_stats() -> void:
	var health := server.get_health()
	stats.text = "Комнат: %d     •     Игроков за столами: %d     •     Партий: %d" % [health.rooms, health.players_connected, health.matches_running]

func _process(delta: float) -> void:
	if server == null:
		return
	server.poll()
	elapsed += delta
	if elapsed >= 0.5:
		elapsed = 0.0
		_update_stats()

func _request_stop(close: bool) -> void:
	close_after_stop = close
	if server != null and server.get_room_count() > 0:
		confirm_stop.popup_centered()
	else:
		_stop()

func _stop() -> void:
	_shutdown()
	if close_after_stop:
		get_tree().quit()
	else:
		_refresh()

func _shutdown() -> void:
	if server != null:
		server.stop()
		server = null
	lock.stop()
	refresh.disabled = false

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_request_stop(true)

func _exit_tree() -> void:
	_shutdown()
