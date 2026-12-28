class_name MetallicMuddyTheme
extends RefCounted
static func make_theme(accent: Color = Color(0.85, 0.65, 0.15)) -> Theme:
	var theme := Theme.new()
	var panel := StyleBoxFlat.new()
	panel.bg_color = Color(0.08, 0.08, 0.09)
	panel.border_color = Color(0.35, 0.25, 0.15)
	panel.set_border_width_all(3)
	panel.set_corner_radius_all(4)
	theme.set_stylebox("panel", "Panel", panel)
	var button := StyleBoxFlat.new()
	button.bg_color = Color(0.16, 0.16, 0.18)
	button.border_color = accent
	button.set_border_width_all(2)
	button.set_corner_radius_all(4)
	theme.set_stylebox("normal", "Button", button)
	theme.set_color("font_color", "Button", Color(0.95, 0.93, 0.88))
	return theme
