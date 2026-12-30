extends StateMachine

@export var idle: State;
@export var fight: State;
@export var walk: State;
@export var knock: State;

func go_to_idle_state():
	current_state = idle;
	current_state.init()
	
func go_to_fight_state():
	current_state = fight;
	current_state.init()

func go_to_walk_state():
	current_state = walk;
	current_state.init()

func go_to_knock_state():
	current_state = knock;
	current_state.init()
