shader_type canvas_item;

// -------------------- PARAMETERS --------------------
// Primary wave amplitude in pixels
uniform float amplitude_pixels : hint_range(0.0, 40.0) = 8.0;
// Secondary wave amplitude (for smaller ripples)
uniform float secondary_amplitude : hint_range(0.0, 20.0) = 3.0;
// Vertical wave amplitude (makes flag flutter up/down)
uniform float vertical_amplitude : hint_range(0.0, 15.0) = 4.0;
// Primary wave speed
uniform float speed : hint_range(0.0, 8.0) = 2.5;
// Secondary wave speed (usually faster for realistic effect)
uniform float secondary_speed : hint_range(0.0, 12.0) = 4.5;
// Primary wave frequency
uniform float frequency : hint_range(1.0, 50.0) = 8.0;
// Secondary wave frequency (creates smaller ripples)
uniform float secondary_frequency : hint_range(5.0, 80.0) = 25.0;
// Vertical wave frequency
uniform float vertical_frequency : hint_range(1.0, 30.0) = 6.0;
// Phase offset
uniform float phase : hint_range(0.0, 6.28318) = 0.0;
// Controls anchoring at left side
uniform float anchor_power : hint_range(0.1, 5.0) = 2.2;
// Wind strength multiplier
uniform float wind_strength : hint_range(0.1, 3.0) = 1.0;
// Gravity effect (makes bottom of flag sag slightly)
uniform float gravity_effect : hint_range(0.0, 0.5) = 0.1;

// -------------------- SHAPE MOVEMENT (VERTEX) --------------------
void vertex() {
    // Calculate falloff for anchoring effect
    float falloff = pow(UV.x, anchor_power);
    
    // Primary horizontal wave
    float primary_wave = sin(UV.y * frequency + TIME * speed + phase);
    
    // Secondary wave for more complex movement
    float secondary_wave = sin(UV.y * secondary_frequency + TIME * secondary_speed + phase * 1.3);
    
    // Vertical wave for flutter effect
    float vertical_wave = sin(UV.x * vertical_frequency + TIME * speed * 1.2 + phase * 0.7);
    
    // Combine horizontal waves
    float horizontal_displacement = (primary_wave * amplitude_pixels + 
                                   secondary_wave * secondary_amplitude * 0.4) * falloff * wind_strength;
    
    // Vertical displacement with falloff
    float vertical_displacement = vertical_wave * vertical_amplitude * falloff * wind_strength;
    
    // Add gravity effect (makes bottom sag more)
    float gravity_sag = UV.y * UV.y * gravity_effect * falloff * amplitude_pixels;
    
    // Apply displacements
    VERTEX.x += horizontal_displacement;
    VERTEX.y += vertical_displacement + gravity_sag;
}

// -------------------- TEXTURE MOVEMENT (FRAGMENT) --------------------
void fragment() {
    vec2 uv = UV;
    
    // Calculate the same waves as in vertex shader for texture mapping
    float falloff = pow(uv.x, anchor_power);
    
    // Primary wave
    float primary_wave = sin(uv.y * frequency + TIME * speed + phase);
    
    // Secondary wave
    float secondary_wave = sin(uv.y * secondary_frequency + TIME * secondary_speed + phase * 1.3);
    
    // Vertical wave component
    float vertical_wave = sin(uv.x * vertical_frequency + TIME * speed * 1.2 + phase * 0.7);
    
    // Convert to UV units
    float amp_uv = amplitude_pixels * TEXTURE_PIXEL_SIZE.x;
    float secondary_amp_uv = secondary_amplitude * TEXTURE_PIXEL_SIZE.x;
    float vertical_amp_uv = vertical_amplitude * TEXTURE_PIXEL_SIZE.y;
    
    // Calculate displacements
    float horizontal_disp = (primary_wave * amp_uv + secondary_wave * secondary_amp_uv * 0.4) * falloff * wind_strength;
    float vertical_disp = vertical_wave * vertical_amp_uv * falloff * wind_strength * 0.3;
    
    // Gravity effect on texture
    float gravity_disp = uv.y * uv.y * gravity_effect * falloff * amp_uv;
    
    // Create displaced UV coordinates
    vec2 displaced_uv = vec2(
        clamp(uv.x + horizontal_disp, 0.0, 1.0),
        clamp(uv.y + vertical_disp + gravity_disp * TEXTURE_PIXEL_SIZE.y, 0.0, 1.0)
    );
    
    // Sample texture with displaced coordinates
    COLOR = texture(TEXTURE, displaced_uv);
    
    // Optional: Add slight darkening in the "valleys" of waves for depth
    float wave_depth = (primary_wave + secondary_wave * 0.4) * falloff * 0.05;
    COLOR.rgb *= (1.0 - abs(wave_depth));
}