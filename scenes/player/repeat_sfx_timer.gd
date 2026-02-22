extends StateComponent

@export var actor: CharacterBody3D
@export var sounds: Array[AudioStream]
@export var wait_time: float

func _exit() -> void:
	$SoundTimer.stop()

func _enter() -> void:
	$SoundTimer.start(wait_time / actor.velocity.length())

func _on_sound_timer_timeout() -> void:
	AudioManager._play_random_clip(sounds, "SFX")
	if $"..".is_active_state: $SoundTimer.start(wait_time / actor.velocity.length())
