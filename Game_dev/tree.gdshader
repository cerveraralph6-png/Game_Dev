shader_type spatial;

uniform float sway_strength = 0.1;
uniform float sway_speed = 1.5;

void vertex() {
	float time = TIME * sway_speed;
	float height_factor = clamp(VERTEX.y, 0.0, 1.0);
	VERTEX.x += sin(time + VERTEX.y) * sway_strength * height_factor;
}
