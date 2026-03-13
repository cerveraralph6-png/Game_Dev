extends CanvasLayer

@onready var color_rect = $ColorRect
@onready var label = $Label

func _ready():

	color_rect.modulate.a = 0
	label.modulate.a = 0
	hide()

func play_transition(message: String):
	show()
	label.text = message
	

	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 1.0)
	await tween.finished
	

	var tween2 = create_tween()
	tween2.tween_property(label, "modulate:a", 1.0, 1.0)
	

	await get_tree().create_timer(3.0).timeout
	

	var tween3 = create_tween()
	tween3.tween_property(label, "modulate:a", 0.0, 0.5)
	await tween3.finished

	var tween4 = create_tween()
	tween4.tween_property(color_rect, "modulate:a", 0.0, 1.0)
	await tween4.finished
	
	hide()
