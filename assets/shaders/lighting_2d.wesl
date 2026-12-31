import bevy_sprite_render::mesh2d::vertex_output::VertexOutput;

struct GpuPointLight {
    // xy = world pos, z = radius, w = tight (0.0 soft, 1.0 tight)
    pos_radius_tight: vec4<f32>,
    // rgb = linear color, w = energy
    color_energy: vec4<f32>,
}

struct LightingUniforms {
    // rgb = ambient linear color, w = unused
    ambient: vec4<f32>,
    // x = light count
    counts: vec4<u32>,
    lights: array<GpuPointLight, 64>,
}

@group(constants::MATERIAL_BIND_GROUP) @binding(0)
var<uniform> lighting: LightingUniforms;

fn falloff_soft(d: f32) -> f32 {
    if d >= 1.0 {
        return 0.0;
    }
    if d <= 0.35 {
        return mix(1.0, 0.65, d / 0.35);
    }
    if d <= 0.72 {
        return mix(0.65, 0.20, (d - 0.35) / 0.37);
    }
    return mix(0.20, 0.0, (d - 0.72) / 0.28);
}

fn falloff_tight(d: f32) -> f32 {
    if d >= 1.0 {
        return 0.0;
    }
    if d <= 0.45 {
        return mix(1.0, 0.45, d / 0.45);
    }
    return mix(0.45, 0.0, (d - 0.45) / 0.55);
}

@fragment
fn fragment(in: VertexOutput) -> @location(0) vec4<f32> {
    var accum = lighting.ambient.rgb;
    let world_pos = in.world_position.xy;
    let count = lighting.counts.x;

    for (var i: u32 = 0u; i < count; i = i + 1u) {
        let light = lighting.lights[i];
        let radius = max(light.pos_radius_tight.z, 1.0);
        let d = length(world_pos - light.pos_radius_tight.xy) / radius;
        if d < 1.0 {
            let f = select(falloff_soft(d), falloff_tight(d), light.pos_radius_tight.w > 0.5);
            accum = accum + light.color_energy.rgb * (light.color_energy.w * f);
        }
    }

    // Clamp accumulated radiance non-negative before tone curve to guard against NaN/underflow.
    accum = max(accum, vec3<f32>(0.0));
    // Smooth soft-shoulder Reinhard tone curve so overlapping braziers stay warm without clipping flat.
    accum = (accum * 1.18) / (vec3<f32>(1.0) + accum * 0.28);
    // Subtle cool midnight-indigo tint in deep low-luminance gothic shadows.
    let lum = dot(accum, vec3<f32>(0.299, 0.587, 0.114));
    accum = mix(accum + vec3<f32>(0.01, 0.012, 0.03), accum, smoothstep(0.05, 0.35, lum));
    // Subtle gothic radial vignette across the screen overlay.
    let v = length((in.uv - vec2<f32>(0.5, 0.5)) * vec2<f32>(1.65, 1.65));
    let vig = 1.0 - smoothstep(0.45, 1.15, v) * 0.24;
    accum = accum * vig;
    return vec4<f32>(accum, 1.0);
}
