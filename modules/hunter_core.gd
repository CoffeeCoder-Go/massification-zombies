extends Node2D

@export var area: Area2D;
@export var texture: AnimatedSprite2D;
@onready var player: CharacterBody2D;
@export var right_hurtbox: Area2D;
@export var left_hurtbox: Area2D;
@export var attack_delay: Timer;
@onready var can_attack_after_delay = true;

func _ready() -> void:
	area.body_entered.connect(someone_entered);
	attack_delay.timeout.connect(turn_attack);
	
func turn_attack():
	can_attack_after_delay = true;

func attack():
	if player == null:
		return
	
	var local_player_position = to_local(player.position);
	
	if local_player_position.x < 0:
		texture.flip_h = true
	
	if can_attack():
		can_attack_after_delay = false;
		attack_delay.start()

func someone_entered(body: CharacterBody2D):
	player = body;

func can_attack():
	if player == null:
		return false
	
	var local_player_position = to_local(player.position);
	var distance = position.distance_to(local_player_position)
	
	return distance < 20 && can_attack_after_delay;

func update_direction():
	if player == null:
		return false
	
	var local_player_position = to_local(player.position);
	print(local_player_position.x);
	
	if local_player_position.x < 0:
		texture.flip_h = true

func move_with_player():
	if player == null:
		return
		
	var local_player_position = to_local(player.position);
	var distance = position.distance_to(local_player_position)
	
	if distance < 20:
		return Vector2.ZERO;
	
	if local_player_position.x < 0:
		texture.flip_h = true;
	elif local_player_position.x > 0:
		texture.flip_h = false; 
	
	return local_player_position;
	
