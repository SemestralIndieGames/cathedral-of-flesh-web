import bevy_sprite_render::mesh2d::vertex_output::VertexOutput;

struct GpuPointLight {
    // xy = world pos, z = inv_radius, w = tight (0.0 soft, 1.0 tight)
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

@fragment
fn fragment(in: VertexOutput) -> @location(0) vec4<f32> {
    var accum = lighting.ambient.rgb;
    let world_pos = in.world_position.xy;
    let count = lighting.counts.x;

    for (var i: u32 = 0u; i < count; i = i + 1u) {
        let light = lighting.lights[i];
        let delta = (world_pos - light.pos_radius_tight.xy) * light.pos_radius_tight.z;
        let d2 = dot(delta, delta);
        if d2 >= 1.0 {
            continue;
        }
        let t = 1.0 - sqrt(d2);
        let t2 = t * t;
        let soft = t2 * (1.2 - 0.2 * t);
        let tight = t2 * t;
        let f = select(soft, tight, light.pos_radius_tight.w > 0.5);
        accum = accum + light.color_energy.rgb * (light.color_energy.w * f);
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
