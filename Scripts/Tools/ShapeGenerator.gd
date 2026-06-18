class_name ShapeGenerator
extends Resource

static func get_circle(radius: float, vertices: int, thickness: float = -1.0) -> PackedVector2Array:
	var coords : PackedVector2Array = []
	for i in range(0, vertices):
		var v2 = Vector2.from_angle(2.0 * PI/vertices * i).normalized()
		var point = v2 * radius
		coords.append(point)
	if thickness <= 0.0:
		return coords
	else:
		coords.append(Vector2.from_angle(0) * radius)
		for i in range(0, vertices):
			var v2 = Vector2.from_angle((2.0* PI)-(2.0 * PI/vertices * i)).normalized()
			var point = v2 * (radius - thickness)
			coords.append(point)
		coords.append(Vector2.from_angle(0) * (radius-thickness))
	return coords
