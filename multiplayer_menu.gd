extends Control

var peer=ENetMultiplayerPeer.new()

@export var player_scene:PackedScene

func _on_host_pressed() -> void:
	peer.create_server(7777)
	multiplayer.multiplayer_peer=peer
	
	multiplayer.peer_connected.connect(_add_player)
	multiplayer.peer_disconnected.connect(_remove_player)
	
	_add_player(multiplayer.get_unique_id())
	
func _add_player(id) -> void:
	var player=player_scene.instantiate()
	player.name=str(id)
	player.set_multiplayer_authority(id)
	call_deferred("add_child", player)
	
func _remove_player(id) -> void:
	var player=get_node_or_null(str(id))
	if player:
		player.queue_free()

func _on_join_pressed() -> void:
	peer.create_client("localhost", 7777)
	multiplayer.multiplayer_peer=peer
	
	
	
	
	
	
	
	
	
	
	
