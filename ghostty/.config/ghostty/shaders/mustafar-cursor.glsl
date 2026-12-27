// Project Mustafar — Sith Crimson / Lava Ember lightsaber cursor smear for Ghostty
const vec3 COLOR_CRIMSON = vec3(0.863, 0.149, 0.149); // #DC2626
const vec3 COLOR_EMBER   = vec3(0.918, 0.345, 0.047); // #EA580C
const float DURATION     = 0.25; // Fade duration in seconds (higher = longer trail)
const float OPACITY      = 0.85; // Trail brightness (0.0 - 1.0)

float sdBox(in vec2 p, in vec2 b) {
    vec2 d = abs(p) - b;
    return length(max(d, 0.0)) + min(max(d.x, d.y), 0.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 terminal = texture(iChannel0, uv);

    float elapsed = iTime - iTimeCursorChange;
    if (elapsed < 0.0 || elapsed > DURATION) {
        fragColor = terminal;
        return;
    }

    float progress = clamp(elapsed / DURATION, 0.0, 1.0);
    float fade = pow(1.0 - progress, 1.6);

    vec2 curCenter  = iCurrentCursor.xy  + vec2(iCurrentCursor.z  * 0.5, -iCurrentCursor.w  * 0.5);
    vec2 prevCenter = iPreviousCursor.xy + vec2(iPreviousCursor.z * 0.5, -iPreviousCursor.w * 0.5);
    vec2 halfSize   = iCurrentCursor.zw  * 0.5;

    // Sample a smooth streak between previous and current cursor position
    float trailMask = 0.0;
    float colorMix = 0.0;
    const int STEPS = 12;
    for (int i = 0; i <= STEPS; i++) {
        float t = float(i) / float(STEPS);
        if (t < progress) continue;
        vec2 pos = mix(prevCenter, curCenter, t);
        float d = sdBox(fragCoord - pos, halfSize * mix(0.65, 1.0, t));
        float m = smoothstep(2.5, -0.5, d) * t;
        if (m > trailMask) {
            trailMask = m;
            colorMix = t;
        }
    }

    vec3 streakColor = mix(COLOR_CRIMSON, COLOR_EMBER, colorMix);
    fragColor = mix(terminal, vec4(streakColor, 1.0), trailMask * fade * OPACITY);
}