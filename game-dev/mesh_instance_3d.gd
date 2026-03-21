extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame."res://world.tscn::StandardMaterial3D_o3ebs"
func _process(delta: float) -> void:
	rotation.y += 0.003 * delta
