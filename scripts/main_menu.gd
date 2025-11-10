# ==============================================================================
# MAIN MENU - Menu Principal do Jogo
# ==============================================================================
# Responsável: [ANTONIO FILHO]
# Descrição: Menu inicial com botão para iniciar o jogo
# ==============================================================================

extends Control

func _ready() -> void:
	print("=== MAIN MENU CARREGADO ===")
	print("Botões encontrados:")
	print("  - PlayButton existe: ", has_node("VBoxContainer/PlayButton"))
	print("  - QuitButton existe: ", has_node("VBoxContainer/QuitButton"))

func _on_play_button_pressed() -> void:
	# Carrega a primeira fase do jogo
	print("Botão JOGAR pressionado!")
	print("Tentando carregar: res://scenes/level_1.tscn")
	var result = get_tree().change_scene_to_file("res://scenes/level_1.tscn")
	print("Resultado do carregamento: ", result)
	if result != OK:
		push_error("Erro ao carregar a cena level_1.tscn")

func _on_quit_button_pressed() -> void:
	# Fecha o jogo
	get_tree().quit()
