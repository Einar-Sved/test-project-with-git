extends CharacterBody2D
class_name Player

const MAX_SPEED = 400
const acc =1500



# Called every frame. 'delta' is the elapsed time since the previous frame.
func physics_process(delta: float) -> void:
	var direction = input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	#velocity är fördefinerad av godot och är knuten till noden charecterbody
	velocity = velocity.move_forward(direction*MAX_SPEED, ACC*delta)
	
	#rör spelobjektet enligt velocity vektorn och hanterar kollisioner
	move_and_slide()


func die():
