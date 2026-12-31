extends Control

func _on_server_pressed() -> void:
	NetworkingShih.start_Server()


func _on_client_pressed() -> void:
	NetworkingShih.start_client()
