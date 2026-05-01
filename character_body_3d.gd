extends CharacterBody3D


const SPEED = 15.0
const JUMP_VELOCITY = 8.5
var sensitivity = 0.008

var score : int
var kills := []

var can_deposit = false
var box 

var boxsavings

@export var savedboxpath : NodePath
@onready var savedbox = %box
@onready var label = %Label
@onready var status = %Label2


var dont_save := false

func _ready() -> void:
	%panel.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	autoload()

func _physics_process(delta: float) -> void:
	label.text = "MONEY: " + str(score)
	exit()
	deposit()
	# Add the gravity.
	if not is_on_floor():
		velocity += (get_gravity()*2) * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_just_pressed("delete_save"):
		delete_save()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if !can_deposit:
		move_and_slide()

func exit():

	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()

func _input(event):
	if event is InputEventMouseMotion and !can_deposit:
		rotate_y(-event.relative.x * sensitivity)
		

func addscore(amount):
	score += amount
	if amount == 1:
		%score_sound.play()
	
func addkill(name):
	kills.append(name)
	#print(kills)
	
func _exit_tree() -> void:
	autosave()
	
func autosave():
	
	if !dont_save:
		var file = FileAccess.open("user://save.dat",FileAccess.WRITE)
		
		var data = {"score" : score,
				"position" : global_position,
				"kills" : kills,
				"rotation": global_rotation,
				"savings": savedbox.saved}
				
		file.store_var(data)	

func remove_killed(data):
	
	for kill in data:
		get_tree().current_scene.get_node(kill).queue_free()
		

func deposit():
	if can_deposit:
		pass
			

func autoload():

	if FileAccess.file_exists("user://save.dat"):
		status.text = "status: load success"
		print("loading savegame...")
		
		var file = FileAccess.open("user://save.dat",FileAccess.READ)
		var data = file.get_var()
		
		global_position = data["position"]
		global_rotation = data["rotation"]
		score = data["score"]
		kills = data["kills"]
		savedbox.saved = data["savings"]
		
		
		remove_killed(kills)
		
	else:
		status.text = "status: no savegame, close game to autosave"
		print("no savegame, proceeding and autosave will happen when closing game.")

func delete_save():
	
	dont_save = true
	if FileAccess.file_exists("user://save.dat"):
		status.text = "status: deleting save..."
		delete_save_prompt("deleting save...")
		var err = DirAccess.remove_absolute("user://save.dat")
		
		if err == OK:
			print("Save deleted")
			status.text = "status: save deleted"
		else:
			print("Error : ", err)
	else:
		delete_save_prompt("no savefile to delete \nbut game won't save when closing")
		status.text = "status: no savefile to delete"
		print("No savefile to delete")		
		
func ask_deposit(depobox):
	%panel.visible = true
	can_deposit = true
	%deposit_button.visible = true
	%withdraw_button.visible = true 
	%input_money.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	%prompt.text = "deposit or withdraw money: "
	box = depobox
	boxsavings = box.saved
	
	
func out_deposit():
	%panel.visible = false
	can_deposit = false
	%deposit_button.visible = false
	%withdraw_button.visible = false 
	%input_money.visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	%prompt.text = " "	
	
func delete_save_prompt(prompt):
	print(prompt + ": command sent")
	%panel.visible = true
	%deposit_button.visible = false
	%withdraw_button.visible = false 
	%input_money.visible = false
	%prompt.text = prompt	
	$Timer.start()


func _on_timer_timeout() -> void:
	can_deposit = false
	%panel.visible = false
	%prompt.text = " "	


func _on_deposit_button_button_down() -> void:
	
	if score >= int(%input_money.text):

		savedbox.saved += int(%input_money.text)
		score -= int(%input_money.text)
		%deposit_sound.play()
	else:
		%nope_sound.play()


func _on_withdraw_button_button_down() -> void:
	
	if savedbox.saved >= int(%input_money.text):
		%withdraw_sound.play()
		score += int(%input_money.text)
		savedbox.saved -= int(%input_money.text)
	else:
		%nope_sound.play()


func _on_close_button_down() -> void:
	out_deposit()
