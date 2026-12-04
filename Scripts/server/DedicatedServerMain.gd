extends SceneTree

const Server = preload("res://Scripts/server/WebSocketGameServer.gd")
var server


func _init() -> void:
	server = Server.new()
	server.enable_wide_for_testing = "--enable-wide-test" in OS.get_cmdline_user_args()
	server.enable_duel_for_testing = "--enable-duel-test" in OS.get_cmdline_user_args()
	server.enable_trio_for_testing = "--enable-trio-test" in OS.get_cmdline_user_args()
	var result: int = server.start(_read_port_argument(), _read_bind_address(), _read_account_database_argument(), _read_match_database_argument())
	if result != OK:
		quit(result)
		return
	process_frame.connect(_poll_server)


func _poll_server() -> void:
	if server != null:
		server.poll()


func _finalize() -> void:
	if server != null:
		server.stop()


func _read_port_argument() -> int:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--port="):
			return clampi(int(argument.trim_prefix("--port=")), 1024, 65535)
	return Server.DEFAULT_PORT


func _read_account_database_argument() -> String:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--account-db="):
			return argument.trim_prefix("--account-db=").strip_edges()
	return ""


func _read_match_database_argument() -> String:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--match-db="):
			return argument.trim_prefix("--match-db=").strip_edges()
	return ""


func _read_bind_address() -> String:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--bind="):
			return argument.trim_prefix("--bind=").strip_edges()
	# Normal released servers keep their historical bind. The test flag alone
	# is loopback-only; a physical-device trial explicitly selects a LAN IP.
	return "127.0.0.1" if server.enable_trio_for_testing or server.enable_duel_for_testing or server.enable_wide_for_testing else "0.0.0.0"
