shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 scrolling_uv = UV;
	scrolling_uv.y += TIME * 0.5;
	vec4 pixel_color = texture(TEXTURE, scrolling_uv);
	COLOR = pixel_color;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
