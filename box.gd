extends Node3D

var saved := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if saved == 0:
		$StaticBody3D/STUFF.visible = false
	else:
		$StaticBody3D/STUFF.visible = true
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if saved == 0:
		$StaticBody3D/STUFF.visible = false
	else:
		$StaticBody3D/STUFF.visible = true
		
	$Label3D2.text = str(saved)

func add_saved(amount):
	
	saved += amount

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.ask_deposit(self)


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.out_deposit()
