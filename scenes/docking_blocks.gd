extends CharacterBody3D



@onready var MenuUI = $/root/root/menu_ui
@onready var root = $/root/root
@onready var v: Dictionary = {"Base":Vector3(0, 0, 0), "Panel":Vector3(0, 0, 0),"Plate":Vector3(0, 0, 0)}
@onready var r: Dictionary = {"Base":Vector3(0, 0, 0), "Panel":Vector3(0, 0, 0),"Plate":Vector3(0, 0, 0)}


#func _paste_block(b: String) -> void:
#	root.find_child(b, true, false).move_docking_blocks.connect(_move_blocks)

func _move_blocks(b: String, vel: Vector3, rot: Vector3) -> void:
	if(len(self.get_children()) !=1):
		v[b] = vel
		r[b] = rot

func _ready() -> void:
	#MenuUI.paste_block.connect(_paste_block)
	#if(len(self.get_children()) !=1):
		#for i in self.get_children():
			#if not(i is CollisionShape3D):
				#i.move_docking_blocks.connect(_move_blocks)
	pass



func _physics_process(delta: float) -> void:
	if(len(self.get_children()) !=1):
		'''
		var is_none = 1
		for i in v:
			if(v[i] != Vector3(0,0,0)):
				velocity = v[i]
				is_none = 0
		if(is_none):
			velocity = Vector3(0, 0, 0)
		is_none = 1
		for j in r:
			if(r[j] != Vector3(0,0,0)):
				rotation = r[j]
				is_none = 0
		if(is_none):
			rotation = Vector3(0, 0, 0)
	#if velocity.y == 0 and not is_on_floor():
	#print(velocity)
	'''
	if(len(self.get_children()) == 2):
		for i in self.get_children():
			print(i)
			if i is CharacterBody3D:
				i.separation(0) 
	velocity = v["Base"]
	rotation = r["Base"]
	move_and_slide()


func _on_child_entered_tree(node: Node) -> void:
	if not(node is CollisionShape3D):
		node.move_docking_blocks.connect(_move_blocks)


func _on_child_exiting_tree(node: Node) -> void:
	if(len(self.get_children()) == 2):
		for i in self.get_children():
			print(i)
			if i is CharacterBody3D:
				i.separation(0) 
