class_name RaceControl
extends Node
enum Flag { GREEN, YELLOW_STATIC, YELLOW_WAVED, BLACK, BRITISH_HALFWAY, CHEQUERED, RED_CHEQUERED }
signal flag_changed(flag: Flag)
var current_flag: Flag = Flag.GREEN
var total_laps := 16
func set_flag(f: Flag) -> void:
	current_flag = f
	flag_changed.emit(f) # starter podium + HUD listen
func hazard_check(cars: Array) -> void:
	for car in cars:
		if car.has_method("is_upside_down") and car.is_upside_down():
			set_flag(Flag.YELLOW_WAVED); return
		if car.has_method("blocks_track") and car.blocks_track():
			set_flag(Flag.YELLOW_WAVED); return
func speed_limit_mph() -> float:
	return 5.0 if current_flag == Flag.YELLOW_WAVED else 999.0
func overtaking_allowed() -> bool:
	return current_flag == Flag.GREEN or current_flag == Flag.BRITISH_HALFWAY
func black_flag(car: Node) -> void:
	set_flag(Flag.BLACK)
	if car.has_method("retire_to_infield"): car.retire_to_infield()
func leader_lap(lap: int) -> void:
	if lap >= total_laps: set_flag(Flag.CHEQUERED)
	elif lap * 2 >= total_laps and current_flag == Flag.GREEN: set_flag(Flag.BRITISH_HALFWAY)
func end_race() -> void: set_flag(Flag.RED_CHEQUERED)
