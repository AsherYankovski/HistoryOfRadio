extends CharacterBody3D

@export var g: float = 9.8
@export var speed: float = 0.4
@export var is_draging: bool = 0
@export var is_in_docking: bool = 0
@export var after_separation: bool = 0
@export var mode: bool = 0
@export var local_cord: Vector3
@export var rot_for_docking: Vector3 = rotation
@onready var RayCast = $/root/root/Camera3D/RayCast3D
@onready var root = $/root/root
@onready var MenuUI = $/root/root/menu_ui
@onready var blocks = ["Panel", "Plate", "Base"]
signal move_docking_blocks(b: String, v: Vector3, rot: Vector3)

func _delete_block(b: String) -> void:
	#print(root.find_child(b))
	if(self.name==b):
		self.queue_free()
		

func check_docking() -> Node:
	var a = self.position
	for obt in root.get_children():
		#print(obt,i)
		#if(obt.name == "BasePanel"):
		#	return null
		if(obt is CharacterBody3D and obt!=self):
			var b = obt.position
			#print(a.x-b.x, a.y-b.y, a.z-b.z, self.get_parent())
			#print(obt)
			if(a.x-b.x<0.5 and a.y-b.y<0.5 and a.z-b.z<0.5 and len(obt.get_children())>1):
				#self.position = b + self.local_cord - obt.local_cord
				return obt
	return null

func docking(obt: Node) -> void:
	if(len(obt.get_children())>2):
		obt.name = self.name + obt.name
		root.remove_child(self)
		self.position = self.local_cord
		obt.add_child(self)
		is_draging = 0
		mode = 0
	else:
		var docking_blocks = root.find_child("docking_blocks").duplicate()
		docking_blocks.name = self.name + obt.name
		docking_blocks.position = obt.position
		docking_blocks.position.y+=0.5
		root.remove_child(obt)
		root.remove_child(self)
		self.position = self.local_cord
		obt.position = obt.local_cord
		docking_blocks.add_child(obt)
		docking_blocks.add_child(self)
		self.owner = docking_blocks
		obt.owner = docking_blocks
		is_draging = 0
		mode = 0
		root.add_child(docking_blocks)

func separation(mode_) -> void:
	var par = get_parent()
	par.remove_child(self)
	self.position = par.position
	root.add_child(self)
	is_in_docking = 0
	self.owner = root
	if(mode_ == 1):
		mode = 1
	after_separation = 1
	


func _ready() -> void:
	MenuUI.delete_block.connect(_delete_block)
	check_docking()



func _physics_process(delta: float) -> void:
	var hit = RayCast.get_collider()
	var is_LKM: bool = Input.is_action_pressed("ЛКМ")
	if(self.get_parent()!=root):
		is_in_docking = 1
	if is_LKM and hit == self:
		is_draging = 1
	if(after_separation and not check_docking()):
		after_separation = 0
	if is_LKM and is_draging:
		velocity.x = Input.get_last_mouse_velocity().x*speed*delta
		velocity.y = -Input.get_last_mouse_velocity().y*speed*delta
		var tmp = check_docking()
		if(tmp and not after_separation):
			docking(tmp)
	else:
		if mode:
			velocity.x = Input.get_last_mouse_velocity().x*speed*delta
			velocity.y = -Input.get_last_mouse_velocity().y*speed*delta
			var tmp = check_docking()
			if(tmp and not after_separation):
				docking(tmp)
		else:
			is_draging = 0
	if Input.is_action_pressed("ThorowBlock") and mode:
		is_draging = 0
		mode = 0
	if not is_on_floor() and not is_draging:
		if is_in_docking and not self.get_parent().is_on_floor():
			velocity.y -= g*delta
		if not is_in_docking:
			velocity.y -= g*delta
	if Input.is_action_just_pressed("RotationYСlockwise") and is_draging  and not is_in_docking:
		rotation.y += PI/2
	if Input.is_action_just_pressed("RotationYCounterclockwise") and is_draging  and not is_in_docking:
		rotation.y -= PI/2
	if Input.is_action_just_pressed("RotationXСlockwise") and is_draging  and not is_in_docking:
		rotation.x += PI/2
	if Input.is_action_just_pressed("RotationXCounterclockwise") and is_draging  and not is_in_docking:
		rotation.x -= PI/2
	if Input.is_action_just_pressed("SchematicMode") and is_draging and self.name == "Plate" and not is_in_docking:
		get_tree().change_scene_to_file("res://scenes/InGameUI.tscn")
	if(is_in_docking):
			#print(hit == self,Input.is_action_pressed("CTRL"),is_LKM)
			if(hit == self and Input.is_action_pressed("CTRL") and is_LKM):
				separation(1)
			if Input.is_action_just_pressed("Separation"):
				separation(0)
			if Input.is_action_just_pressed("RotationYСlockwise"):
				rot_for_docking.y += PI/2
			if Input.is_action_just_pressed("RotationYCounterclockwise"):
				rot_for_docking.y -= PI/2
			if Input.is_action_just_pressed("RotationXСlockwise"):
				rot_for_docking.x += PI/2
			if Input.is_action_just_pressed("RotationXCounterclockwise"):
				rot_for_docking.x -= PI/2
			move_docking_blocks.emit(self.name, velocity, rot_for_docking)
			#print(velocity, is_draging)
			return
	move_and_slide()
