extends SceneTree
## Uses the real main scene and connect button, without dialing any server.

class LanGame extends "res://Scripts/core/GameManager.gd":
	func _is_lan_test_build() -> bool:
		return true

class CapturedConnection extends RefCounted:
	var status_text := "Test transport capture"
	var account_avatar_index := 0
	var sent: Array = []

	func is_running() -> bool:
		return false

	func start_client(host, port, _name, session, room, device, _recovery_id, _recovery_code, account) -> bool:
		sent = [host, port, session, room, device, account]
		return true

const CONFIG := "user://lan_host_persistence_probe.cfg"
const MAIN_SCENE := preload("res://Scenes/main.tscn")
var failures := 0


func _init() -> void:
	call_deferred("_run")


func _check(ok: bool, label: String) -> void:
	if not ok:
		failures += 1
		printerr(label)


func _new_game(lan: bool):
	var game = MAIN_SCENE.instantiate()
	if lan:
		game.set_script(LanGame)
	game.persistent_settings_path = CONFIG
	root.add_child(game)
	return game


func _field(game) -> LineEdit:
	game._show_online_hub(0, false)
	return game.menu_content.find_child("RemoteLanTestHost", true, false) as LineEdit


func _find_button(node: Node, label: String) -> Button:
	if node is Button and (node as Button).text == label:
		return node
	for child in node.get_children():
		var match_button := _find_button(child, label)
		if match_button != null:
			return match_button
	return null


func _run() -> void:
	var fixture := ConfigFile.new()
	fixture.set_value("online", "remote_session_token", "ordinary-session")
	fixture.set_value("online", "remote_lobby_id", 980)
	fixture.set_value("account", "account_id", "ordinary-account")
	fixture.set_value("account", "device_token", "ordinary-device")
	if fixture.save(CONFIG) != OK:
		quit(2)
		return

	var game = _new_game(true)
	var field := _field(game)
	if field == null:
		printerr("LAN menu is missing its address field.")
		quit(1)
		return
	_check(field.text.is_empty(), "An upgrade must not invent a previous IP.")
	_check(game.remote_account_device_token.is_empty(), "LAN must not import credentials with no previous server binding.")
	for value in ["8.8.8.8", "127.0.0.1", "172.32.0.1", "::1", "not-an-ip"]:
		field.text_changed.emit(value)
		_check(game._prepare_remote_game_server_host().is_empty(), "Rejected IP must not become the saved LAN address: " + value)
	field.text_changed.emit("192.168.77.20")
	_check(game._prepare_remote_game_server_host() == "192.168.77.20", "Private PC address accepted.")
	game.remote_enet_session_token = "saved-seat-token"
	game.remote_enet_saved_lobby_id = 24
	game.remote_account_id = "test-account"
	game.remote_account_device_token = "test-device-token"
	game._save_persistent_settings()
	game.queue_free()
	await process_frame
	await process_frame

	game = _new_game(true)
	field = _field(game)
	_check(field != null and field.text == "192.168.77.20", "Cold scene load prefills the same PC address.")
	_check(game._prepare_remote_game_server_host() == "192.168.77.20", "No address re-entry required.")
	_check(game.remote_enet_session_token == "saved-seat-token" and game.remote_enet_saved_lobby_id == 24, "The same host keeps its saved room and seat token.")
	_check(game.remote_account_id == "test-account" and game.remote_account_device_token == "test-device-token", "The same host keeps its account.")
	var capture := CapturedConnection.new()
	var real_transport = game.remote_enet_match
	game.remote_enet_match = capture
	var connect_button := _find_button(game.menu_content, tr("Подключиться к серверу"))
	_check(connect_button != null, "Connect action is visible after relaunch.")
	if connect_button != null:
		connect_button.pressed.emit()
	_check(capture.sent == ["192.168.77.20", game.REMOTE_GAME_SERVER_PORT, "saved-seat-token", 24, "test-device-token", "test-account"], "Real menu action hands the saved address and room to the transport.")
	game.remote_enet_match = real_transport
	field = _field(game)
	if field != null:
		field.text_changed.emit("172.16.9.10")
	_check(game._prepare_remote_game_server_host() == "172.16.9.10", "Another private PC can be selected.")
	_check(game.remote_enet_session_token.is_empty() and game.remote_enet_saved_lobby_id == 0 and game.remote_account_device_token.is_empty(), "Another PC gets no previous room or device credentials.")
	game.queue_free()
	await process_frame
	await process_frame

	game = _new_game(false)
	_check(_field(game) == null, "The ordinary client has no test address field.")
	_check(game._prepare_remote_game_server_host() == game.REMOTE_GAME_SERVER_HOST, "The ordinary client retains its fixed server.")
	_check(game.remote_account_device_token.is_empty(), "The ordinary client does not read LAN credentials.")
	game.queue_free()
	await process_frame
	await process_frame
	DirAccess.remove_absolute(CONFIG)
	print("LAN_HOST_PERSISTENCE failures=", failures)
	quit(1 if failures else 0)
