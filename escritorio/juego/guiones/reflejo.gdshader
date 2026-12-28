shader_type canvas_item;
// Reflejo de la calle en los adoquines mojados: copia lo de arriba, estirado y ondulado.
uniform sampler2D pantalla : hint_screen_texture, repeat_disable, filter_nearest;
uniform float t;
uniform float suave; // 1 = luces mejoradas: el reflejo se deshace con la distancia
const float SUE = 214.0;
void fragment() {
	vec2 tam = 1.0 / SCREEN_PIXEL_SIZE;
	vec2 p = floor(SCREEN_UV * tam);
	float j = p.y - SUE;
	float d = floor(sin(j * .7 + t * 2.4) * (.6 + j * .05) + .5);
	float y = floor(SUE - 1.0 - j * 1.7);
	vec3 c = texture(pantalla, (vec2(p.x - d, y) + .5) / tam).rgb;
	if (suave > .5) {
		vec3 s = vec3(0.0);
		for (int i = -3; i <= 3; i++) s += texture(pantalla, (vec2(p.x - d + float(i) * (1.0 + j * .05), y) + .5) / tam).rgb;
		c = mix(c, s / 7.0, .65) * 1.15;
	}
	COLOR = vec4(c, .5 - j * .006);
}
