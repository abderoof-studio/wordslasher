# level_bar.gd
# Attach this script directly to your ProgressBar node.
extends ProgressBar

# Ensure you have two child labels named "gingerLevel" and "PercentageLabel"
@onready var level_label: Label = $gingerLevel

func _ready() -> void:
	# Connect to signals from GameConfig.
	# The bar will now only update when these signals are sent.
	GameConfig.level_up.connect(update_display)
	GameConfig.exp_changed.connect(update_display)
	
	# Set the initial state when the scene loads.
	update_display()

# This single function handles all UI updates.
func update_display() -> void:
	var percent_float: float = GameConfig.get_exp_progress_percent() * 100.0
	
	# 1. Update the ProgressBar's visual value.
	value = percent_float
	
	# 2. Update the Level text.
	level_label.text = "%d" % GameConfig.ginger_level
	
