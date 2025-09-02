extends CharacterBody2D
class_name Enemy

const MAX_SPEED = 350
const ACC = 1500

#kommer defineras av föreldern som har åtkomst till sina barn
var player


func _physics_process(delta: float) -> void:
	if player:
		var direction_to_player = global_position.direction_to(player.global_position)
		velocty = velocity.move_forward(direction_to_player*MAX_SPEED, ACC*delta)
		move and slide()


#anropas automatiskt av godot när en kollisionskropp(player) överlappar arean
func _on_player_detect_area_body_entered(body: Node2D) -> void:
	if body is Player:
		body.die()
