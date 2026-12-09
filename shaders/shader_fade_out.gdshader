shader_type canvas_item;
uniform float progress: hint_range(0.0, 1.0, 0.01) = 1.0;
uniform vec4 outside_color: source_color;
uniform vec4 inside_color: source_color = vec4(1.0, 1.0, 1.0, 0.0);

void fragment() {
	if (distance(UV, vec2(.5, .5)) < progress - .25)
		COLOR = inside_color;
	else
		COLOR = outside_color;
}