extends Node2D

@export var area: Area2D;
@export var texture: AnimatedSprite2D;
@onready var player: CharacterBody2D;
@export var hurtbox: Area2D;
@export var attack_delay: Timer;
@onready var can_attack_after_delay = true;

func _ready() -> void:
	area.body_entered.connect(someone_entered);
	attack_delay.timeout.connect(turn_attack);
	hurtbox.area_entered.connect(damage);
	
func damage(body:CharacterBody2D):
	pass	
	
func turn_attack():
	can_attack_after_delay = true;

func attack():
	if player == null:
		return
	
	update_direction();
	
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
		texture.flip_direction = texture.DIRECTION.LEFT;
	elif local_player_position.x > 0:
		texture.flip_direction = texture.DIRECTION.RIGHT;

func move_with_player():
	if player == null:
		return
		
	var local_player_position = to_local(player.position);
	var distance = position.distance_to(local_player_position)
	
	if distance < 20:
		return Vector2.ZERO;
	
	update_direction();
	
	return local_player_position;
	
