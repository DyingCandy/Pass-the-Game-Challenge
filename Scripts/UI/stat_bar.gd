extends Control

@onready var player: CharacterBody2D = $"../.."

@onready var statpoint_boxes : Array = [$statpoints/statpoint1, $statpoints/statpoint2, $statpoints/statpoint3, $statpoints/statpoint4, $statpoints/statpoint5, $statpoints/statpoint6, $statpoints/statpoint7, $statpoints/statpoint8, $statpoints/statpoint9, $statpoints/statpoint10]
var statpoint_box_number = 0
@onready var statpoints: HBoxContainer = $statpoints



func _on_player_stat_point_added(shown_stat_points: int) -> void:
	stat_box_fill_in()
	statpoint_box_number = shown_stat_points
	print("stat recieved")
	if shown_stat_points == 11:
		eleventh_panel()
	
	
	

func eleventh_panel():
	#Add the eleventh panel
	var panel_11 = Panel.new()
	panel_11.custom_minimum_size = statpoint_boxes[0].custom_minimum_size
	var style_box = statpoint_boxes[0].get_theme_stylebox("panel").duplicate()
	style_box.bg_color = Color(0.691, 0.0, 0.0, 1.0)
	panel_11.add_theme_stylebox_override("panel", style_box)
	statpoint_boxes[0].get_parent().add_child(panel_11)
	panel_11.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	player.to_the_max()


func stat_box_fill_in():
	var num_stat_box : Panel = statpoint_boxes.get(statpoint_box_number)
	if num_stat_box:
		var style_box = num_stat_box.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
		style_box.bg_color = Color(0.788, 0.447, 0.184, 1.0)
		num_stat_box.add_theme_stylebox_override("panel", style_box)
