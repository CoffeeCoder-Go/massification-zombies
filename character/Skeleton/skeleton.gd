extends CharacterBody2D

enum STATE {
	IDLE,
	WALKING
};


@onready var delays = $Timer;

@export var life = 100;
@export var state: STATE;
@export var direction: int;

func _ready() -> void:
	state = STATE.IDLE;
	direction = randi_range(0,4);
	delays.timeout.connect(delay);
	$LifeBar.set_value_no_signal(life);

func delay():
	direction = randi_range(0,4);
	
func damage(damage: int):
	life = clampi(life-damage,0,100);
	print("Skeleton Life:",str(life))
	
func _physics_process(delta: float) -> void:
	$LifeBar.set_value_no_signal(life);
	
	if $Right.is_colliding():
		direction = 3;
	elif $Up.is_colliding():
		direction = 4;
	elif $Left.is_colliding():
		direction = 1;
	elif $Down.is_colliding():
		direction = 2;
	
	match state:
		STATE.IDLE:
			idle_state();
		STATE.WALKING:
			walking_state();
	
	move_and_slide()

func go_to_idle_state():
	state = STATE.IDLE;
	$Texture.play("idle");

func go_to_walking_state():
	state = STATE.WALKING;
	$Texture.play("walking");
	
func idle_state():
	move()
	
	if velocity != Vector2.ZERO:
		go_to_walking_state();
	
func walking_state():
	move()
	
	if velocity == Vector2.ZERO:
		go_to_idle_state();
	
func move():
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
		$Texture.flip_h = false;
	elif direction == 3:
		$Texture.flip_h = true;
		
