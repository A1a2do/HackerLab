extends Area3D

@onready var respawn_point: Marker3D = $Marker3D

func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D:
		GameManager.last_checkpoint_pos = respawn_point.global_position
		GameManager.has_checkpoint = true
