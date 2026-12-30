extends CharacterBody2D

enum STATE {
	RUNNING,
	IDLE,
	FIGHTING
};

enum DIRECTION {
	LEFT = 1,
	RIGHT = 0
}

const SPEED = 50.0;
@export var current_state = STATE.IDLE;
@export var direction: DIRECTION = 0;

func _ready() -> void:
	$Hurtbox/Collision.disabled = true;
	$Hurtbox.body_entered.connect(hit)
	

func hit(body:Node2D):
	if body is CharacterBody2D and body.name != "Player":
		if direction == DIRECTION.LEFT:
			body.go_to_knockback_state(-50);
		else:
			body.go_to_knockback_state(50)
		$Hit.play();
	
func _physics_process(delta: float) -> void:
	$Hurtbox/Collision.disabled = true;
	$Texture.flip_h = bool(direction);
	
	match current_state:
		STATE.IDLE:
			idle_state()
		STATE.RUNNING:
			running_state()
		STATE.FIGHTING:
			fighting_state()
			
	move_and_slide();

func go_to_idle_state():
	current_state = STATE.IDLE;
	$Texture.play("idle");

func go_to_running_state():
	current_state = STATE.RUNNING;
	$Texture.play("running");

func go_to_fighting_state():
	current_state = STATE.FIGHTING;
	$Texture.play("fighting");
	

func fighting_end():
	if $Texture.animation == &"fighting":
		go_to_idle_state();

func fighting_state():
	$Hurtbox/Collision.disabled = false;
	$Texture.animation_finished.connect(fighting_end);

func idle_state():
	move();
	if velocity != Vector2.ZERO:
		go_to_running_state();
		
	if Input.is_action_just_pressed("punch"):
		go_to_fighting_state()
	
func running_state():
	move();
	
	if velocity == Vector2.ZERO:
		go_to_idle_state();
		
	if Input.is_action_just_pressed("punch"):
		go_to_fighting_state()

func move():
	var direction_input = Input.get_vector("ui_left","ui_right","ui_up","ui_down");

	if direction_input.x != 0 or direction_input.y != 0:
		velocity = direction_input*SPEED;
	else:
		velocity = Vector2.ZERO;
	
	if direction_input.x < 0:
		direction = DIRECTION.LEFT;
	elif direction_input.x > 0:
		direction = DIRECTION.RIGHT;
		
	
