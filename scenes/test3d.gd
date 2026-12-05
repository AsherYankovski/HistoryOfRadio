extends CharacterBody3D

@export var g: float = 9.8
@export var speed: float = 0.4
@export var is_draging: bool = 0
@export var mode: bool = 0
@export var local_cord: Vector3
@onready var RayCast = $/root/root/Camera3D/RayCast3D
@onready var root = $/root/root
@onready var MenuUI = $/root/root/menu_ui
var blocks = ["Panel", "Plate", "Base"]

func _delete_block(b: String) -> void:
	#print(root.find_child(b))
	if(self.name==b):
		self.queue_free()
		

func check_docking() -> bool:
	for i in blocks:
		var a = self.position
		var obt = root.find_child(i,true,false)
		#print(obt,i)
		if(obt is CharacterBody3D and obt!=self):
			var b = obt.position
			print(a.x-b.x, a.y-b.y, a.z-b.z)
			if(a.x-b.x<0.5 and a.y-b.y<0.5 and a.z-b.z<0.5):
				self.position = b + self.local_cord - obt.local_cord
				for child in self.get_children():
					self.remove_child(child) 
					obt.add_child(child)
					if(child is MeshInstance3D):
						child.position = self.local_cord - obt.local_cord
					child.owner = obt
					self.queue_free()

	return 0




func _ready() -> void:
	MenuUI.delete_block.connect(_delete_block)
	check_docking()



func _physics_process(delta: float) -> void:
	var hit = RayCast.get_collider()
	#print(RayCast.target_position, hit, test)
	var is_LKM: bool = Input.is_action_pressed("ЛКМ")
	if is_LKM and hit == self:
		is_draging = 1
	if is_LKM and is_draging:
		velocity.x = Input.get_last_mouse_velocity().x*speed*delta
		velocity.y = -Input.get_last_mouse_velocity().y*speed*delta
		check_docking()
			
	else:
		if mode:
			velocity.x = Input.get_last_mouse_velocity().x*speed*delta
			velocity.y = -Input.get_last_mouse_velocity().y*speed*delta
			check_docking()
		
		else:
			is_draging = 0
	if Input.is_action_pressed("ThorowBlock") and mode:
		is_draging = 0
		mode = 0
	if not is_on_floor() and not is_draging:
		velocity.y -= g*delta
	if Input.is_action_just_pressed("RotationYСlockwise") and is_draging:
		print(rotation.y)
		rotation.y += PI/2
	if Input.is_action_just_pressed("RotationYCounterclockwise") and is_draging:
		rotation.y -= PI/2
	if Input.is_action_just_pressed("RotationXСlockwise") and is_draging:
		rotation.x += PI/2
	if Input.is_action_just_pressed("RotationXCounterclockwise") and is_draging:
		rotation.x -= PI/2
	if Input.is_action_just_pressed("SchematicMode") and is_draging and self.name == "Plate":
		get_tree().change_scene_to_file("res://scenes/InGameUI.tscn")
	move_and_slide()
