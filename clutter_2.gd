extends Node3D

var label: Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Crear Label
	label = Label.new()
	label.text = "FPS: 0"

	# Posición en pantalla (arriba izquierda)
	label.position = Vector2(10, 10)

	# Opcional: que siempre esté encima
	label.z_index = 100

	# Añadir a la escena (root para que siempre se vea)
	get_tree().root.add_child(label)
	print("fps creado")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.y += 0.005
	var fps = Engine.get_frames_per_second()
	label.text = "FPS: " + str(fps)
