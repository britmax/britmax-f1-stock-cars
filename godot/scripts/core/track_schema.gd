class_name TrackSchema
extends Resource
@export var track_name := ""
@export var surface := "shale" # shale or tarmac
@export var length_m := 402.0
@export var counter_clockwise := true
@export var outside_fence := "armco" # armco, concrete, post-wire, steel plate
@export var slippy_centre := true
func validate() -> bool:
	return length_m <= 600.0 and counter_clockwise
