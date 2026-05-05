shader_type canvas_item;

uniform bool color_blind_mode = false;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    if (color_blind_mode) {
        // Simple red-green color adjustment
        float gray = tex_color.r * 0.5 + tex_color.g * 0.5;
        COLOR = vec4(gray, tex_color.b, tex_color.b, tex_color.a);
    } else {
        COLOR = tex_color;
    }
}
