extends CharacterBody2D

var win_height: int
var p_height: int

func _ready() -> void:
	win_height = get_viewport_rect().size.y
	p_height = $ColorRect.get_size().y

func _get_y_dir() -> float:
	#Down movement - Up movement
	return Input.get_action_strength("down") - Input.get_action_strength("up")

func _physics_process(delta: float) -> void:
	var dir: Vector2 = Vector2(0, _get_y_dir())
	velocity = dir * Global.PADDLE_SPEED
	move_and_slide()
	position.y = clamp(position.y, p_height/2, win_height - p_height/2)
	pass
