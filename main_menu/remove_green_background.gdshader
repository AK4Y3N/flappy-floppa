shader_type canvas_item;

uniform float tolerance = 0.25;
uniform vec3 key_color = vec3(0.0, 1.0, 0.0);

void fragment() 
{
	vec4 pixel = texture(TEXTURE, UV);
	float difference = distance(pixel.rgb, key_color);
	
	if (difference < tolerance)
	{
		pixel.a = smoothstep(tolerance, tolerance + 0.1, difference);
	}
	else if (pixel.g > pixel.r)
	{
		pixel.g = min(pixel.g, pixel.r);
	}
	
	COLOR = pixel;
}
