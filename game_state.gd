extends Node

var current_day: int = 0
var midpoint_reached = false
var is_minigame = false

# Whether or not you've picked up the item. Displayed in inventory if true.
var inventory = {
	"sewing_kit": false,
	"belt": false,
	"allergy_meds": false,
	"pocket_shakespeare": false,
	"silver_nugget": true,
	"pocket_watch": false,
	"acceptance_letter": false
}

var item_collectible = {
	"sewing_kit": false,
	"belt": false,
	"allergy_meds": true,
	"pocket_shakespeare": false,
	"silver_nugget": false,
	"pocket_watch": false,
	"acceptance_letter": false,
	"fancy_hat": false,
	"clown_wig": false
}

# Note: this currently includes both notes added on character pages
# and additional buttons (ex. dagger's polaroid for lm_dagger_vouch
# and bff photo) to more easily keep track of them. Could be used
# both for journal display and mini game button appearances?
var facts = {
	"v_case_study": false,
	"v_future_worries": false,
	"b_camp_story": false,
	"b_clown_school": true,
	"n_detention": true,
	"d_brother_death": false,
	"d_zombie_plan": false,
	"m_suspicion": false, # lmd is causing the loop?
	"m_absolved": false, #no she's not
	"m_shakespeare_hate": false,
	"m_phone": false, #LMD phone number
	"m_name": false, # LMD name change to Knightmare
	"j_clairvoyance": false,
	"j_bffs": false, # bff sticker (clickable, visible always)
	"j_past_adventures": false # beastiary page (clickable. visible always)
}

var dialogue_facts = {
	"example": false, #testing
	"example_2": -1, #0 = burgers, 1 = fries, 2 = pizza
	"v_car": false,
	"d_monologue_1": false, #you hear dagger's graveyard monologue on day 1
	"k_lost_found": false, #lady saw the lost and found on day 7
	"parents_show_knowledge": false, #you tell your parents about the show
	"epilogue_j_spoken": false, #talked to juniper in diner
	"epilogue_b_spoken": false, #talked to barb in diner
	"epilogue_n_spoken": false, #talked to noah in diner
	"epilogue_d_spoken": false, #talked to dagger in diner
	"epilogue_k_spoken": false, #talked to knightmare in diner
	"epilogue_parents_spoken": false, #talked to parents in diner
	"epilogue_v_spoken": false, #talked to valerie in diner
	 #can't think of a better place to put this and i'm tired. designed to keep the j and d MGs separate
	"juniper_minigame_5_done": false
}

var objectives = {
	# 0 = not visible, 1 = visible, 2 = crossed out
	"stop_timeloop": 0,
	"convince_V": 0,
	"convince_B": 0,
	"convince_N": 0,
	"convince_J": 0,
	"convince_M": 0,
	"timeloop_aware": false,
	"m_blamed": false,
	"b_dress": false,
	"n_glitter_reaction": false,
	"prank_machine_breaks": false,
	"j_powers_wonky": false,
	"d_oblivious": false,
	"silver_importance": false,
	"l_oblivious": false,
	"j_at_fault": false,
}

# TODO: should reset to all false when the day ends!!!
# might change how this is structured, but this makes the most sense atm
var spoken_today = {
	"juniper": false,
	"noah": false,
	"barb": false,
	"valerie": false,
	"lady_macdeath": false,
	"dagger": false,
	"mr_bright": false,
	"parents" : false
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	refresh_gamestate()

func refresh_gamestate():
	if !SaveManager.save_files.is_empty():
		var current_file_name = SaveManager.save_files[0].trim_prefix("save_slot_").get_basename()
		SaveManager.load_game(current_file_name)
	Dialogic.VAR.set_variable("cur_day", current_day)
	print("Dialogic day = ", Dialogic.VAR.get_variable("cur_day"))
	Dialogic.VAR.set_variable("is_evening", midpoint_reached)
	set_dialogic_layer()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# ------------ Save/Load section START ---------------

func get_save_data() -> Dictionary:
	return {
		"current_day": current_day,
		"midpoint_reached": midpoint_reached,
		"is_minigame": is_minigame,
		"inventory": inventory,
		"item_collectible": item_collectible,
		"facts": facts,
		"dialogue_facts": dialogue_facts,
		"objectives": objectives,
		"spoken_today": spoken_today
	}

func load_save_data(data: Dictionary):
	#print("GAME STATE: \n")
	current_day = data.get("current_day", current_day)
	Dialogic.VAR.set_variable("cur_day", current_day)
	print("Dialogic Day: ",Dialogic.VAR.get_variable("cur_day"))
	midpoint_reached = data.get("midpoint_reached", midpoint_reached)
	is_minigame = data.get("is_minigame", is_minigame)
	inventory = data.get("inventory", inventory)
	item_collectible = data.get("item_collectible", item_collectible)
	facts = data.get("facts", facts)
	dialogue_facts = data.get("dialogue_facts", dialogue_facts)
	objectives = data.get("objectives", objectives)
	spoken_today = data.get("spoken_today", spoken_today)
	
	#print(spoken_today)

# ------------ Save/Load section END ---------------

func start_minigame():
	print("Minigame Started!")
	Dialogic.VAR.set_variable("strikes_number", 0)
	print("Old convincers: ", MinigameManager.convincers)
	MinigameManager.reset_convincers()
	print("New convincers: ", MinigameManager.convincers)
	is_minigame = true

func end_minigame():
	Dialogic.VAR.set_variable("strikes_number", 0)
	MinigameManager.reset_convincers()
	is_minigame = false
	
func mark_characters_as_spoken(char_names):
	#print(names)
	for char_name in char_names:
		spoken_today[char_name] = true
	print(spoken_today)

func pick_up_item(item_name):
	inventory[item_name] = true
	
func give_away_item(item_name):
	inventory[item_name] = false

func learn_fact(fact_name):
	facts[fact_name] = true
	
func learn_dialogue_fact(fact_name):
	dialogue_facts[fact_name] = true
	print(dialogue_facts[fact_name])
	
func set_dialogue_fact(fact_name,value):
	dialogue_facts[fact_name] = value
	print(dialogue_facts[fact_name])

func make_item_collectible(item_name):
	item_collectible[item_name] = true
	#print(item_collectible)

func complete_task(task_name):
	objectives[task_name] = true

func reach_midpoint():
	midpoint_reached = true
	reset_all_spoken_states()
	Dialogic.VAR.set_variable("is_evening", midpoint_reached)

func reset_midpoint():
	midpoint_reached = false
	Dialogic.VAR.set_variable("is_evening", midpoint_reached)

func reset_all_spoken_states():
	spoken_today = {
	"juniper": false,
	"noah": false,
	"barb": false,
	"valerie": false,
	"lady_macdeath": false,
	"dagger": false,
	"mr_bright": false,
	"parents" : false
}

func set_dialogic_layer():
	var dialogic_canvas = get_tree().root.find_child("DialogicLayout_DefaultStyle", true, false)
	if dialogic_canvas:
		print("Dialogic canvas layer set to 15")
		dialogic_canvas.layer = 15
	else:
		print("error, no dialogic canvas found")

func next_day():
	current_day += 1
	Dialogic.VAR.set_variable("cur_day", current_day)
	reset_all_spoken_states()
	midpoint_reached = false
	Dialogic.VAR.set_variable("is_evening", midpoint_reached)
	get_tree().change_scene_to_file("res://Scenes/Lizzy's Room/Lizzy's Room.tscn")
	print("Cur day: ", current_day) #TODO:remove debug print

# ---------debug helper section-----------

# just for the tester button so it doesn't change scenes from the menu
func increase_day_tester():
	current_day += 1
	Dialogic.VAR.set_variable("cur_day", current_day)
	midpoint_reached = false
	print("Cur day (tester): ", current_day) #TODO:remove debug print
