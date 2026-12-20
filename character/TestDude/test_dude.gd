extends CharacterBody2D

@export var life: float;
@export var is_death = false;

func _ready() -> void:
	life = 100;
	$Life.set_value_no_signal(life);
	$Death.timeout.connect(death_end)
	
func death_end():
	life = 100;
	is_death = false;
	rotation_degrees = 0;
	
func damage(value:float):
	life -= value;
	
func _physics_process(delta: float) -> void:
	$Life.set_value_no_signal(life);
	
	if life <= 0 and not is_death:
		rotation_degrees = 90
		is_death = true
		$Death.start()
