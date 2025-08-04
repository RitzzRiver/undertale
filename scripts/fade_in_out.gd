extends CanvasLayer

signal on_fadeOut_finished
signal on_fadeIn_finished

func fadeOut():
	$AnimationPlayer.play("FadeOut")
	on_fadeOut_finished.emit()

func fadeIn():
	$AnimationPlayer.play("FadeIn")
	on_fadeIn_finished.emit()
