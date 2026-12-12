class_name ScopeOverlay
extends Control

var active := false
var zoom_label := ""

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false

func set_scope(on: bool, label := "") -> void:
	active = on
	zoom_label = label
	visible = on
	queue_redraw()

func _draw() -> void:
	if not active:
		return
	var center := size * 0.5
	var radius := minf(size.x, size.y) * 0.34
	var black := Color(0.005, 0.008, 0.012, 0.92)
	draw_rect(Rect2(0, 0, size.x, maxf(center.y - radius, 0.0)), black)
	draw_rect(Rect2(0, center.y + radius, size.x, maxf(size.y - center.y - radius, 0.0)), black)
	draw_rect(Rect2(0, center.y - radius, maxf(center.x - radius, 0.0), radius * 2.0), black)
	draw_rect(Rect2(center.x + radius, center.y - radius, maxf(size.x - center.x - radius, 0.0), radius * 2.0), black)
	draw_arc(center, radius, 0, TAU, 128, Color(0.08, 0.12, 0.14, 1.0), 6.0, true)
	draw_arc(center, radius - 10.0, 0, TAU, 128, Color(0.45, 0.9, 0.82, 0.42), 1.5, true)
	var line := Color(0.75, 1.0, 0.92, 0.8)
	draw_line(center + Vector2(-radius * 0.75, 0), center + Vector2(radius * 0.75, 0), line, 1.5)
	draw_line(center + Vector2(0, -radius * 0.75), center + Vector2(0, radius * 0.75), line, 1.5)
	draw_circle(center, 3.0, Color(1.0, 0.35, 0.25, 0.95))
	draw_string(ThemeDB.fallback_font, center + Vector2(radius - 62, radius - 12), zoom_label, HORIZONTAL_ALIGNMENT_RIGHT, 56, 16, Color(0.75, 1.0, 0.92, 0.85))
