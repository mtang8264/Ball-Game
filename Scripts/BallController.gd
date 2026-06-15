extends RigidBody2D

@export var velocity_baseline := 25.0
@export var bounce_wiggle_limit_degrees := 25.0

var direction := Vector2(0.0, 0.0)

var flip_flag_horizontal := false
var flip_flag_vertical := false

var magnet_pull_flag = false

@export_category("Draw Values")
@export var draw_vertices : int = 4
@export var draw_radius : float = 20.0
@export var outline_thickness : float = 2.0

var ball_coords : PackedVector2Array = []
var ball_interior_coords : PackedVector2Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Pick a random angle for the ball to start in
	direction = Vector2(randf(), randf()).normalized()
	
	# Make the ball move at the given velocity
	linear_velocity = direction * velocity_baseline
	
	for i in range(0, draw_vertices):
		var v2 = Vector2.from_angle(2.0 * PI/draw_vertices * i).normalized()
		var point = v2 * draw_radius
		ball_coords.append(point)
		var point_interior = v2 * (draw_radius - outline_thickness)
		ball_interior_coords.append(point_interior)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if magnet_pull_flag:
		direction = Vector2(magnet_pull_flag.x - position.x, magnet_pull_flag.y - position.y).normalized()
		magnet_pull_flag = false
		
		linear_velocity = direction * velocity_baseline
	# If a bounce was detected we flip the direction
	elif flip_flag_horizontal or flip_flag_vertical:
		if flip_flag_vertical:
			direction.y = -1 * direction.y
			flip_flag_vertical = false
		if flip_flag_horizontal:
			direction.x = -1 * direction.x
			flip_flag_horizontal = false
		
		# Add some wiggle so its not 100% predictable
		var bounce_wiggle = randf_range(-1 * bounce_wiggle_limit_degrees, bounce_wiggle_limit_degrees)
		direction = direction.rotated(deg_to_rad(bounce_wiggle))
		
		# Reset the balls linear velocity
		linear_velocity = direction * velocity_baseline
	linear_velocity = direction * velocity_baseline

func _draw() -> void:
	var c : Color = Color.WHITE
	draw_polygon(ball_coords, [c])
	draw_polygon(ball_interior_coords, [Game_Manager.color_background])
	pass

## Register wall bounces.
func _on_body_entered(body: Node) -> void:
	#print(body.name)
	match body.name:
		"Top":
			flip_flag_vertical = true
		"Bottom":
			flip_flag_vertical = true
		"Left":
			flip_flag_horizontal = true
		"Right":
			flip_flag_horizontal = true


func _on_magnet_pull(pos_x, pos_y) -> void:
	magnet_pull_flag = Vector2(pos_x, pos_y)
	flip_flag_horizontal = false
	flip_flag_vertical = false
