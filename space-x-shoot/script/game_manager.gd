extends Node2D

var score = 0
var lives = 3

func _ready():
	get_tree().paused = true
	$UI/GameOverPanel.hide()
	$UI/StartPanel/StartButton.pressed.connect(start)
	$UI/GameOverPanel/RestartButton.pressed.connect(restart)
	
func start():
		$UI/StartPanel.hide()
		get_tree().paused = false
		
func add_score():
		score += 20
		$UI/ScoreLabel.text = "Score: " + str(score)
		$Spawner.speed +=5
		
func game_over():
	lives -= 1
	$UI/LivesLabel.text = "Lives:" + str(lives)
	if lives >0:
		return
	$UI/GameOverPanel/ResultLabel.text = "Enemy won, player lost"
	$UI/GameOverPanel.show()
	get_tree().paused = true
	
func restart():
	get_tree().paused = false
	get_tree().reload_current_scene()
