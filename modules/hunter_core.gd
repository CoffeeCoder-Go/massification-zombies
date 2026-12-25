extends Node2D

@export var area: Area2D;
@export var enemy: CharacterBody2D;
@export var directions: Dictionary[String,RayCast2D] = {
	"right": null,
	"left": null,
	"up": null,
	"down": null
};

@onready var player: CharacterBody2D

func _ready() -> void:
	area.body_entered.connect(someone_entered);
	
func someone_entered(body: CharacterBody2D):
	player = body;
	
func move_with_player():
	if player == null:
		return
		
	var local_player_position = to_local(player.position);
	var distance = position.distance_to(local_player_position)
	
	if distance < 40:
		return Vector2.ZERO
	
	
	return local_player_position;
	
