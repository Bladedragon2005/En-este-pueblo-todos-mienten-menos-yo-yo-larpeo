shader_type canvas_item;
// Amplía el dibujo a la ventana con píxeles nítidos y del mismo tamaño a cualquier resolución.
uniform vec2 tam = vec2(480.0, 270.0);
uniform vec4 recorte = vec4(0.0, 0.0, 480.0, 270.0); // trozo del dibujo que se ve
uniform float brillo = 0.0; // luces mejoradas: resplandor suave
uniform sampler2D dibujo : filter_linear, repeat_disable;
void fragment() {
	vec2 p = recorte.xy + UV * recorte.zw, f = fwidth(p), e = fract(p);
	vec2 q = floor(p) + clamp(e / f, 0.0, .5) + clamp((e - 1.0) / f + .5, 0.0, .5);
	vec3 o = texture(dibujo, q / tam).rgb;
	if (brillo > 0.0) {
		vec3 s = vec3(0.0);
		for (int i = 0; i < 24; i++) {
			float a = float(i) * 2.39996, r = sqrt(float(i) + .5) * 2.6;
			vec3 m = texture(dibujo, (p + vec2(cos(a), sin(a)) * r) / tam).rgb;
			s += m * smoothstep(.72, 1.0, max(m.r, max(m.g, m.b))) * (1.0 - r / 14.0);
		}
		o = 1.0 - (1.0 - o) * (1.0 - clamp(s / 24.0 * brillo, 0.0, 1.0));
	}
	COLOR = vec4(o, 1.0);
}
