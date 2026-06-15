extends Node2D

@export var top_wall_thickness := 10.0
@export var bottom_wall_thickness := 10.0
@export var left_wall_thickness := 10.0
@export var right_wall_thickness := 10.0

@export var wall_outline_thickness := 1.0

@onready var top :StaticBody2D = find_child("Top")
@onready var top_shape :CollisionShape2D = top.find_child("CollisionShape2D")
@onready var bottom :StaticBody2D = find_child("Bottom")
@onready var bottom_shape :CollisionShape2D = bottom.find_child("CollisionShape2D")
@onready var left :StaticBody2D = find_child("Left")
@onready var left_shape :CollisionShape2D = left.find_child("CollisionShape2D")
@onready var right :StaticBody2D = find_child("Right")
@onready var right_shape :CollisionShape2D = right.find_child("CollisionShape2D")

var walls_shape_outer :PackedVector2Array = []
var walls_shape_inner :PackedVector2Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_walls_shape()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _draw() -> void:
	var c : Color = Color.DARK_GREEN
	var b = Game_Manager.color_background
	draw_polygon(walls_shape_outer, [c])
	draw_polygon(walls_shape_inner, [b])
	pass
	
func update_walls_shape() -> void:
	walls_shape_inner = []
	walls_shape_outer = []
	var vp = get_viewport_rect().size
	var l = vp.x/-2 + left_wall_thickness
	var r = vp.x/2 - right_wall_thickness
	var t = vp.y/-2 + top_wall_thickness
	var b = vp.y/2 - bottom_wall_thickness
	walls_shape_inner.append(Vector2(l,t))
	walls_shape_inner.append(Vector2(r,t))
	walls_shape_inner.append(Vector2(r,b))
	walls_shape_inner.append(Vector2(l,b))
	
	walls_shape_outer.append(Vector2(l-wall_outline_thickness,t-wall_outline_thickness))
	walls_shape_outer.append(Vector2(r+wall_outline_thickness,t-wall_outline_thickness))
	walls_shape_outer.append(Vector2(r+wall_outline_thickness,b+wall_outline_thickness))
	walls_shape_outer.append(Vector2(l-wall_outline_thickness,b+wall_outline_thickness))
