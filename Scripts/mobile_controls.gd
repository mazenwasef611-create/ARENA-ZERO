extends Control

const BUTTON_SIZE := Vector2(88, 76)
const MARGIN := 24.0
const GAP := 12.0

func _ready() -> void:
    _add_button("◀", "move_left")
    _add_button("▶", "move_right")
    _add_button("▲", "move_forward")
    _add_button("▼", "move_back")
    _add_button("ATTACK", "attack")
    _layout_buttons()
    get_viewport().size_changed.connect(_layout_buttons)

func _add_button(label: String, action: String) -> void:
    var button := Button.new()
    button.text = label
    button.custom_minimum_size = BUTTON_SIZE
    button.add_theme_font_size_override("font_size", 22 if action == "attack" else 30)
    button.modulate = Color(1, 1, 1, 0.88)
    button.button_down.connect(func(): Input.action_press(action))
    button.button_up.connect(func(): Input.action_release(action))
    add_child(button)
    button.set_meta("control_action", action)

func _layout_buttons() -> void:
    var viewport_size := get_viewport_rect().size
    var left := MARGIN
    var bottom := viewport_size.y - MARGIN - BUTTON_SIZE.y
    var buttons := get_children()
    if buttons.size() != 5:
        return
    buttons[0].position = Vector2(left, bottom - BUTTON_SIZE.y - GAP)
    buttons[1].position = Vector2(left + BUTTON_SIZE.x + GAP, bottom - BUTTON_SIZE.y - GAP)
    buttons[2].position = Vector2(left + BUTTON_SIZE.x + GAP, bottom - (BUTTON_SIZE.y * 2.0) - (GAP * 2.0))
    buttons[3].position = Vector2(left + BUTTON_SIZE.x + GAP, bottom)
    buttons[4].position = Vector2(viewport_size.x - MARGIN - BUTTON_SIZE.x, bottom)
