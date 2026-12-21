extends CharacterBody2D

enum STATE {
	IDLE,
	WALKING,
	KNOCKBACK
};

@onready var core = $Core;
@export var state: STATE;

func _ready() -> void:
	state = STATE.IDLE;
	core.init();
	
func _physics_process(delta: float) -> void:
	$Core.update();
	
	match state:
		STATE.IDLE:
			idle_state();
		STATE.WALKING:
			walking_state();
		STATE.KNOCKBACK:
			knockback_state();
	
	move_and_slide()

func go_to_idle_state():
	state = STATE.IDLE;
	$Texture.play("idle");

func go_to_walking_state():
	state = STATE.WALKING;
	$Texture.play("walking");
	
func knockback_state():
	pass
	
func idle_state():
	velocity = core.move();
	
	if velocity != Vector2.ZERO:
		go_to_walking_state();
	
func walking_state():
	velocity = core.move();
	
	if velocity == Vector2.ZERO:
		go_to_idle_state();
	

		
