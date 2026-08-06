extends CharacterBody2D

@onready var ball: CharacterBody2D = $"../Ball"

var ball_pos : Vector2
var dist : int
var move_by : int
var win_height : int
var p_height : int

func _ready() -> void:
	win_height = get_viewport_rect().size.y
	p_height = $ColorRect.get_size().y

func _physics_process(delta: float) -> void:
	#move paddle towards ball
	if not ball:
		return
	dist =  ball.position.y - position.y
	
	move_by = 0
	if dist != 0:
		if abs(dist) > Global.PADDLE_SPEED * delta:
			move_by = Global.PADDLE_SPEED * (dist/abs(dist))
		else:
			move_by = dist / delta
	
	
	velocity = Vector2(0, move_by)
	move_and_slide()
	position.y = clamp(position.y, p_height/2, win_height - p_height/2)
	pass
