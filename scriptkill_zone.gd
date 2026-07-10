extends Area2D
@onready var timer: Timer = $Timer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:

	print("your dead womp womp try again")
	
	Engine.time_scale = 2 # Replace with function body.
	body.get_node("CollisionShape2D").queue_free()
	print(body)
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene() # Replace with function body.
