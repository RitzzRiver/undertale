extends Control

signal on_intro_finished

var index := 0
var introCompleted := false

func _ready() -> void:
	next_slide()

func next_slide() -> void:
	$FadeInOut/AnimationPlayer.play("FadeIn")
	
	var res = "res://assets/sprites/intro/spr_introimage_" + str(10-index) + ".png"
	
	$PowerPointSlides.texture = load(res)
	$Text.text = IntroText.TEXT[index]
	$Timer.start(3)

func _on_timer_timeout() -> void:
	$Timer.stop()
	$FadeInOut/AnimationPlayer.play("FadeOut")
	
	if !introCompleted:
		index = index + 1
		if (index < 10):
			next_slide()
		else:
			introCompleted = true
			on_intro_finished.emit()
