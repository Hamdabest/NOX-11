shader_type canvas_item;

void vertex() {
    VERTEX.x += VERTEX.y * 0.7;
}

void fragment() {
	if (COLOR.a > 0.001) {
		COLOR = vec4(0,0,0,COLOR.a - 0.7);
	}
}
