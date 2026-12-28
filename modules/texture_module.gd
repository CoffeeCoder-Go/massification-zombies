extends AnimatedSprite2D

enum DIRECTION {
	LEFT = 1,
	RIGHT = 0
}
@export var flip_direction: DIRECTION = DIRECTION.RIGHT;

func update():
	flip_h = bool(flip_direction);
	
