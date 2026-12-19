// Minimal White on Obsidian — Subtle White Cursor Trail Shader for Ghostty
const float DURATION = 0.18;
const vec3 TRAIL_COLOR = vec3(0.95, 0.96, 0.98); // Crisp minimal white

float sdSegment(vec2 p, vec2 a, vec2 b) {
    vec2 pa = p - a;
    vec2 ba = b - a;
    float h = clamp(dot(pa, ba) / max(dot(ba, ba), 0.0001), 0.0, 1.0);
    return length(pa - ba * h);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 base = texture(iChannel0, uv);

    float progress = clamp((iTime - iTimeCursorChange) / DURATION, 0.0, 1.0);
    if (progress >= 1.0) {
        fragColor = base;
        return;
    }

    vec2 c1 = vec2(
        iCurrentCursor.x + iCurrentCursor.z * 0.5,
        iCurrentCursor.y - iCurrentCursor.w * 0.5
    );
    vec2 c0 = vec2(
        iPreviousCursor.x + iPreviousCursor.z * 0.5,
        iPreviousCursor.y - iPreviousCursor.w * 0.5
    );

    float travel = distance(c0, c1);
    if (travel < 2.0) {
        fragColor = base;
        return;
    }

    float ease = 1.0 - pow(1.0 - progress, 3.0);
    vec2 tail = mix(c0, c1, ease);

    float d = sdSegment(fragCoord, tail, c1);
    float radius = max(iCurrentCursor.w * 0.28, 3.5);

    float core = smoothstep(radius, 0.0, d);
    float halo = smoothstep(radius * 2.2, 0.0, d) * 0.28;
    float alpha = (core * 0.50 + halo) * (1.0 - progress);

    vec3 outRgb = mix(base.rgb, TRAIL_COLOR, clamp(alpha, 0.0, 0.65));
    fragColor = vec4(outRgb, max(base.a, alpha * 0.80));
}
