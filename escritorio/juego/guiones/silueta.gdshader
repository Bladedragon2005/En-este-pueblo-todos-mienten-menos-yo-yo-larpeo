shader_type canvas_item;
uniform bool activa = false;
void fragment() { if (activa) COLOR.rgb = vec3(.047, .055, .118); }
