shader_type canvas_item;
// Quien se dibuja con color negro sale como una sombra: solo la silueta.
varying float sombra;
void vertex() { sombra = COLOR.r + COLOR.g + COLOR.b < .01 ? 1.0 : 0.0; }
void fragment() { if (sombra > .5) COLOR = vec4(.047, .055, .118, step(.9, COLOR.a)); }
