shader_type canvas_item;

uniform bool flash = false;

void vertex() {
	
}

void fragment() {
	if (flash) {
		COLOR = vec4(0,1,1,COLOR.a);
	}
}
