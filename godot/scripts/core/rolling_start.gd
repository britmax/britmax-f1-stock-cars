class_name RollingStart
extends Node
const CAR_LENGTH_M := 4.5
const GAP_CAR_LENGTHS := 7.0
var restart_after_laps := 5
func grid_offset(index: int) -> float:
	return -float(index) * GAP_CAR_LENGTHS * CAR_LENGTH_M # grid order, single file
func single_file_restart(laps_completed: int) -> bool:
	return laps_completed >= restart_after_laps
