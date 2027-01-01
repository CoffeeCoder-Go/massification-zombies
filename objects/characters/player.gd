class_name Player extends Character

enum DIRECTION {
	LEFT = 1,
	RIGHT = 0
}

@export var speed = 200;
@export var strength = 50;
@export var current_direction = DIRECTION.LEFT;

func move():
	var direction_input = Input.get_vector("ui_left","ui_right","ui_up","ui_down");

	if direction_input.x != 0 or direction_input.y != 0:
		velocity = direction_input*speed;
	else:
		velocity = Vector2.ZERO;
	
	if direction_input.x < 0:
		texture.flip_h = true;
	elif direction_input.x > 0:
		texture.flip_h = false;

func fight(character: Character):
	var direction = get_attack_direction();
	character.knockback(strength*direction);
	character.damage(strength);

func get_attack_direction():
	if current_direction == DIRECTION.LEFT:
		return -1;
	return 1; 
