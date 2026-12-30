class_name StateMachine extends Node

@export var current_state: State;

func update():
	current_state.update();
