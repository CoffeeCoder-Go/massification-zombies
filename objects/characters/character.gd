class_name Character extends CharacterBody2D

@export var max_life = 100;
@export var level = 1;
@export var stamina = 100;
var life;

@export var hurtbox: Area2D;
@export var texture: AnimatedSprite2D;

func _ready() -> void:
	life = max_life;

# Programar depois
func move():
	pass
	
func fight(character: Character):
	pass
	
func defend():
	pass

func knockback(impulse: int):
	velocity.x = impulse

func damage(damage: int):
	var new_life = life-damage;
	life = clampi(new_life,0,max_life);
