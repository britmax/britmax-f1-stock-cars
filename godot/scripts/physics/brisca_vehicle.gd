class_name BriscaF1Vehicle
extends VehicleBody3D
# Locked differential (spool), BriSCA 2 forward gears + reverse, rev limiter.
@export var max_engine_rpm := 6500.0
@export var idle_rpm := 1000.0
@export var gear_ratios: Array[float] = [2.0, 1.0] # gear 1, gear 2
@export var reverse_ratio := -1.5
@export var final_drive := 3.5
var current_gear := 1 # -1 reverse, 0 neutral, 1/2 forward
var current_rpm := 1000.0
var limiter_active := false
func _physics_process(delta: float) -> void:
	var throttle := Input.get_action_strength("accelerate")
	var rear_rpm := 0.0
	var rear_count := 0
	for child in get_children():
		if child is VehicleWheel3D and child.position.z > 0.0:
			rear_rpm += abs(child.get_rpm()); rear_count += 1
	if rear_count > 0: rear_rpm /= rear_count # locked axle: both rear wheels share speed
	var ratio := 0.0
	if current_gear == 1 or current_gear == 2: ratio = gear_ratios[current_gear - 1]
	elif current_gear == -1: ratio = reverse_ratio
	var target := clamp(rear_rpm * abs(ratio) * final_drive, idle_rpm, max_engine_rpm) if ratio != 0.0 else idle_rpm
	current_rpm = lerpf(current_rpm, target, minf(delta * 10.0, 1.0))
	limiter_active = current_rpm >= max_engine_rpm - 50.0
	engine_force = 0.0 if limiter_active else throttle * 4200.0 * (2.2 if current_gear == 1 else 1.0)
	if Input.is_action_just_pressed("gear_up"): current_gear = mini(current_gear + 1, 2)
	if Input.is_action_just_pressed("gear_down"): current_gear = maxi(current_gear - 1, -1)
