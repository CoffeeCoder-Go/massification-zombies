extends Node2D

enum DIRECTION {
	LEFT = 1,
	RIGHT = 0
}

@export var life = 100;
@export var direction: int;
@export var texture: AnimatedSprite2D;
@export var delays: Timer;
@export var dead: Timer;
@export var flip_direction: DIRECTION;
@export var directions: Dictionary[String,RayCast2D] = {
	"right": null,
	"left": null,
	"up": null,
	"down": null
};
@export var hunter_core: Node2D;
@export var lifeBar: ProgressBar;
@export var is_dead = false;


func init() -> void:
	direction = randi_range(0,4);
	delays.timeout.connect(delay);
	dead.timeout.connect(dead_func);
	lifeBar.set_value_no_signal(life);

func dead_func():
	var charac:CharacterBody2D = get_parent();
	charac.queue_free();

func update():
	if is_dead:
		return
		
	lifeBar.set_value_no_signal(life);
	
	if life <= 0:
		dead.start();
		is_dead = true;
		texture.play("dead");
		return;
		
	texture.flip_h = bool(flip_direction);
	
	if directions["right"].is_colliding():
		direction = 3;
	elif directions["up"].is_colliding():
		direction = 4;
	elif directions["left"].is_colliding():
		direction = 1;
	elif directions["down"].is_colliding():
		direction = 2;
		
	

func delay():
	direction = randi_range(0,4);

func knockback(damage: int):
	var velocity;
	velocity = Vector2(damage,0);
	return velocity

func damage(damage: int):
	life = clampi(life-damage,0,100);
	
func mov_without_players():
	var velocity: Vector2;
	
	match direction:
		0:
			velocity = Vector2.ZERO;
		1:
			velocity = directions["right"].target_position;
		2:
			velocity = directions["up"].target_position;
		3:
			velocity = directions["left"].target_position;
		4:
			velocity = directions["down"].target_position;
	
	if direction == 3:
		flip_direction = DIRECTION.LEFT;
	elif direction == 1:
		flip_direction = DIRECTION.RIGHT;
	
	return velocity;
	
func move():
	var player = hunter_core.player;
	
	if player == null:
		return mov_without_players()
		
	return hunter_core.move_with_player();
