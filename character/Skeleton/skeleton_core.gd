extends Node2D

@export var life = 100;
@export var direction: int;
@export var texture: AnimatedSprite2D;

@onready var delays: Timer = $Delay;
@onready var dead: Timer = $DeadTime;

@export var is_dead = false;

func init() -> void:
	direction = randi_range(0,4);
	delays.timeout.connect(delay);
	dead.timeout.connect(dead_func);
	$LifeBar.set_value_no_signal(life);

func dead_func():
	var charac:CharacterBody2D = get_parent();
	charac.queue_free();

func update():
	if is_dead:
		return
		
	$LifeBar.set_value_no_signal(life);
	
	if life <= 0:
		dead.start();
		is_dead = true;
		texture.play("dead");
		return;
	
	
	
	if $Right.is_colliding():
		direction = 3;
	elif $Up.is_colliding():
		direction = 4;
	elif $Left.is_colliding():
		direction = 1;
	elif $Down.is_colliding():
		direction = 2;

func delay():
	direction = randi_range(0,4);

func knockback(damage: int):
	var velocity;
	velocity = Vector2(damage,0);
	return velocity

func damage(damage: int):
	knockback(damage);
	life = clampi(life-damage,0,100);
	
func move():
	var velocity: Vector2;
	
	match direction:
		0:
			velocity = Vector2.ZERO;
		1:
			velocity = $Right.target_position;
		2:
			velocity = $Up.target_position;
		3:
			velocity = $Left.target_position;
		4:
			velocity = $Down.target_position;
	
	if direction == 1:
		texture.flip_h = false;
	elif direction == 3:
		texture.flip_h = true;
	
	return velocity;
