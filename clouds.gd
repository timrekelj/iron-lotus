extends ParallaxLayer

@export var speed := 4.0

func _process(delta: float) -> void:
	motion_offset.x += speed * delta
