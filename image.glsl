
void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord / iResolution.xy;
    float t = iTime * 2.0;

    vec3 bg = vec3(0.005, 0.01, 0.04);
    vec3 cyan = vec3(0.0, 0.9, 1.0);
    vec3 purple = vec3(0.6, 0.0, 1.0);

    float glitch = step(0.97, sin(uv.y * 80.0 + t * 5.0));

    float bend = sin(uv.x * 10.0 + t) * 0.1;
    bend += cos(uv.x * 18.0 - t * 0.5) * 0.04;

    float h = uv.y + bend + glitch * 0.03;

    float wave = sin(h * 90.0 - t * 8.0);
    float glow = exp(-abs(h - 0.5) * 10.0);

    vec3 col = bg;
    col += cyan * glow * 0.4;
    col += purple * smoothstep(0.8, 1.0, wave) * 0.3;

    float scan = 0.9 + 0.1 * sin(fragCoord.y * 1.2);
    col *= scan;

    fragColor = vec4(col, 1.0);
}
