# ==============================================================================
# CAMERA - Câmera que segue o player
# ==============================================================================
# Responsável: [SAMUEL VICTOR]
# Descrição: Câmera simples que acompanha o player
# ==============================================================================

extends Camera2D

var target: Node2D 
func _ready() -> void: 
	get_target() 
	
func _process(_delta: float) -> void: 
	if target and is_instance_valid(target): 
		position = target.position 

func get_target(): 
	var nodes = get_tree().get_nodes_in_group("Player") 
	if nodes.size() == 0: 
		push_error("Player not found") 
		return 
		target = nodes[0]
