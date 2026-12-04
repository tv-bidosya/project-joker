extends Node
## Scroll a read-only history/result panel with a finger, independent of mouse emulation.

var target: Control
var allowed: Callable
var active_pointer := -1
var start_position := Vector2.ZERO
var start_scroll := 0.0
var start_horizontal := 0.0
var allow_horizontal := false
var follow_tail := true
var dragging := false


func configure(control: Control, input_allowed: Callable, horizontal := false) -> void:
	target = control
	allowed = input_allowed
	allow_horizontal = horizontal and control is ScrollContainer


func _bar() -> VScrollBar:
	return target.get_v_scroll_bar()


func _hbar() -> HScrollBar:
	return (target as ScrollContainer).get_h_scroll_bar() if allow_horizontal else null


func _input(event: InputEvent) -> void:
	if not is_instance_valid(target) or not target.is_visible_in_tree() or (allowed.is_valid() and not allowed.call()):
		active_pointer = -1
		dragging = false
		return
	if event is InputEventScreenTouch:
		if event.pressed and active_pointer == -1 and target.get_global_rect().has_point(event.position):
			var hbar := _hbar()
			if _bar().max_value <= _bar().page and (hbar == null or hbar.max_value <= hbar.page):
				return
			active_pointer = event.index
			start_position = event.position
			start_scroll = _bar().value
			start_horizontal = hbar.value if hbar != null else 0.0
			dragging = false
			get_viewport().set_input_as_handled()
		elif event.index == active_pointer and (not event.pressed or event.canceled):
			active_pointer = -1
			dragging = false
			get_viewport().set_input_as_handled()
	elif event is InputEventScreenDrag and event.index == active_pointer:
		var distance: Vector2 = event.position - start_position
		var hbar := _hbar()
		if absf(distance.y) >= 8.0 or (hbar != null and absf(distance.x) >= 8.0) or dragging:
			dragging = true
			_bar().value = start_scroll - distance.y
			if hbar != null:
				hbar.value = start_horizontal - distance.x
			follow_tail = _bar().value >= _bar().max_value - _bar().page - 2.0
		get_viewport().set_input_as_handled()


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		active_pointer = -1
		dragging = false
