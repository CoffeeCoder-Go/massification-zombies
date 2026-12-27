extends CharacterBody2D

enum STATE {
	IDLE,
	WALKING,
	KNOCKBACK,
	ATTACKING
};

@onready var core = $Core;
@onready var knockback_time = $KnockbackTime;
@export var state: STATE;

func _ready() -> void:
	state = STATE.IDLE;
	core.init();
	knockback_time.timeout.connect(knockback_end);
	$Texture.animation_finished.connect(animation_fin);

func animation_fin():
	if $Texture.animation == &"knockbacking":
		velocity = Vector2.ZERO;
	elif $Texture.animation == &"attack":
		go_to_idle_state();

func knockback_end():
	go_to_idle_state();
	
func _physics_process(delta: float) -> void:
	$Core.update();
	
	match state:
		STATE.IDLE:
			idle_state();
		STATE.WALKING:
			walking_state();
		STATE.KNOCKBACK:
			knockback_state();
		STATE.ATTACKING:
			attacking_state();
	
	move_and_slide()

func go_to_idle_state():
	state = STATE.IDLE;
	$Texture.play("idle");
	
func go_to_walking_state():
	state = STATE.WALKING;
	$Texture.play("walking");
	
func go_to_knockback_state(damage: int):
	velocity = core.knockback(damage);
	knockback_time.start();
	$Texture.play("knockbacking");
	state = STATE.KNOCKBACK;

func go_to_attacking_state():
	
	state = STATE.ATTACKING;
	$Texture.play("attacking");

func attacking_state():
	$Hunter.update_direction();
	$Hunter.attack();
	
	if not $Hunter.can_attack() and not $Texture.is_playing():
		go_to_idle_state();

func knockback_state():
	pass
	
func idle_state():
	velocity = core.move();
	
	if velocity != Vector2.ZERO:
		go_to_walking_state();
	
	if $Hunter.can_attack():
		go_to_attacking_state();
func walking_state():
	velocity = core.move();
	
	if velocity == Vector2.ZERO:
		go_to_idle_state();
	
	if $Hunter.can_attack():
		go_to_attacking_state();
	

		
