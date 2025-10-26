extends Area2D
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("increase_score"):
		body.increase_score(1)
		audio_stream_player.play()
		hide()
func _on_audio_stream_player_finished() -> void:
	queue_free()
