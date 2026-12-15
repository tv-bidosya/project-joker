extends SceneTree

const Host = preload("res://Host.gd")
const Client = preload("res://Scripts/core/RemoteEnetMatch.gd")
const Duel = preload("res://Scripts/core/TwoPlayerSchedule.gd")

# Test-only adapter and profile. stage.py never copies this to release builds.
class LoopHost extends Host:
	var options := PackedStringArray()
	var path := "user://test-" + str(OS.get_process_id()) + "-" + str(Time.get_ticks_usec()) + "/"
	func _addresses() -> PackedStringArray:
		return options
	func _profile() -> String:
		return path

var host: LoopHost
var players: Array[Node] = []

func _initialize() -> void:
	call_deferred("_run")

func _wait(check: Callable, seconds := 8.0) -> bool:
	var deadline := Time.get_ticks_msec() + int(seconds * 1000)
	while Time.get_ticks_msec() < deadline:
		if check.call():
			return true
		await process_frame
	return false

func _tap(button: Button) -> void:
	assert(button.is_visible_in_tree() and not button.disabled)
	var point := button.get_global_rect().get_center()
	assert(root.get_visible_rect().has_point(point))
	for down in [true, false]:
		var click := InputEventMouseButton.new()
		click.button_index = MOUSE_BUTTON_LEFT
		click.position = point
		click.pressed = down
		root.push_input(click, true)
		await process_frame

func _roll() -> bool:
	for p in players:
		if p.can_submit_first_turn_roll():
			assert(p.submit_first_turn_roll())
	return players.all(func(p): return p.is_first_turn_roll_complete())

func _run() -> void:
	for ip in ["192.168.0.1", "10.0.0.10", "172.16.0.1", "172.31.255.254"]:
		assert(Host.is_private_v4(ip))
	for ip in ["", "*", "0.0.0.0", "127.0.0.1", "169.254.2.3", "172.15.0.2", "172.32.0.1", "192.16.1.3", "8.8.8.8", "10.1.2.256", "10.2.3.+4", "10.02.3.4", "::1", "10.0.0", "10.1.1.4:8765"]:
		assert(not Host.is_private_v4(ip))
	root.size = Vector2i(720, 540)
	var real_scene = load("res://Host.tscn").instantiate()
	root.add_child(real_scene)
	await process_frame
	await process_frame
	assert(real_scene.server == null and not real_scene.lock.is_listening())
	for index in real_scene.address.item_count:
		assert(Host.is_private_v4(real_scene.address.get_item_text(index)))
	real_scene.free()
	host = LoopHost.new()
	root.add_child(host)
	await process_frame
	await process_frame
	assert(host.server == null and host.toggle.disabled)
	host.options = PackedStringArray(["192.168.2.3", "10.0.0.15"])
	await _tap(host.refresh)
	assert(host.address.selected == -1 and host.toggle.disabled)
	host.address.select(1)
	host.address.item_selected.emit(1)
	host.options = PackedStringArray(["127.0.0.1"])
	await _tap(host.toggle)
	assert(host.server == null and host.state.text.contains("изменился"))
	await _tap(host.toggle)
	assert(host.server != null and host.server.is_running())
	assert(host.server._sanitize_game_type("ranked") == "casual")
	assert(host.address.disabled and host.refresh.disabled)
	assert(host.state.text.contains("127.0.0.1"))
	assert(FileAccess.file_exists(host.path + "accounts.json"))
	var second := LoopHost.new()
	second.options = host.options
	root.add_child(second)
	second._toggle()
	assert(second.server == null and not FileAccess.file_exists(second.path + "accounts.json"))
	second.free()
	for i in 2:
		var p := Client.new()
		p.enable_duel_for_testing = true
		p.enable_trio_for_testing = true
		p.enable_wide_for_testing = true
		players.append(p)
		root.add_child(p)
		assert(p.start_client("127.0.0.1", 8765, "Seat %d" % i))
	assert(await _wait(func(): return players.all(func(p): return p.is_directory_connected())))
	assert(players[0].create_lobby("Private trial", true, "tabletest", Duel.TURBO))
	assert(await _wait(func(): return players[0].client_seat_confirmed))
	var rid: int = players[0].current_room_id
	assert(players[1].join_lobby(rid, "tabletest"))
	assert(await _wait(func(): return players[1].client_seat_confirmed))
	for p in players:
		assert(p.set_ready(true))
	assert(await _wait(func(): return players[0].can_start_match()))
	assert(players[0].start_match())
	assert(await _wait(_roll, 20))
	assert(players[0].start_first_real_round())
	assert(await _wait(func(): return players.all(func(p): return p.client_snapshot_is_safe and p.client_private_hand_size == 10)))
	assert(await _wait(func(): return host.stats.text.contains("за столами: 2") and host.stats.text.contains("Партий: 1")))
	assert(host.state.text.contains("127.0.0.1"))
	for item in host.tip.get_parent().get_children():
		assert(item.get_global_rect().end.y <= 540 and item.get_global_rect().end.x <= 720)
	assert(host.tip.get_global_rect().end.y < 540)
	assert(host.tip.get_line_count() == host.tip.get_visible_line_count())
	var seats: Array[Dictionary] = []
	for p in players:
		seats.append({"token":p.session_token, "device":p.account_device_token, "id":p.account_id,
			"seat":p.client_player_index, "hand": p.client_snapshot["private_hand"].duplicate(true)})
	# The other player sees the pause; rejoin must not re-deal a hand.
	players[1].stop()
	assert(await _wait(func(): return players[0].is_match_paused_for_reconnect()))
	var saved := seats[1]
	assert(players[1].start_client("127.0.0.1", 8765, "Rejoin", saved.token, rid, saved.device, "", "", saved.id))
	assert(await _wait(func(): return players[1].is_directory_connected()))
	assert(players[1].join_lobby(rid))
	assert(await _wait(func(): return players[1].client_snapshot_is_safe and not players[0].is_match_paused_for_reconnect()))
	assert(players[1].client_player_index == saved.seat and players[1].client_snapshot["private_hand"] == saved.hand)
	await _tap(host.toggle)
	assert(host.confirm_stop.visible)
	host.confirm_stop.hide()
	assert(host.server.is_running())
	await _tap(host.toggle)
	assert(host.confirm_stop.visible)
	host.confirm_stop.get_ok_button().pressed.emit()
	await process_frame
	assert(host.server == null and not host.address.disabled and not host.refresh.disabled)
	for p in players:
		p.stop()
	await _tap(host.toggle)
	assert(host.server != null and host.server.get_room_count() == 1)
	for i in 2:
		var s := seats[i]
		assert(players[i].start_client("127.0.0.1", 8765, "Returning", s.token, rid, s.device, "", "", s.id))
	assert(await _wait(func(): return players.all(func(p): return p.is_directory_connected())))
	for p in players:
		assert(p.join_lobby(rid))
	assert(await _wait(func(): return players.all(func(p): return p.client_snapshot_is_safe and p.client_seat_confirmed)))
	for i in 2:
		assert(players[i].client_player_index == seats[i].seat)
		assert(players[i].client_snapshot["private_hand"] == seats[i].hand)
		players[i].stop()
	host.free()
	print("HOST_PREVIEW_PASS: selection, stale IP, duplicate launch, ENet duel turbo, stop + restart, both seats and hands")
	quit()
