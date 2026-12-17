#version 330 core

in      vec2      TexCoord;
out     vec4      FragColor;
uniform sampler2D ourTexture;

vec3 world(vec2 p) {
    ivec2 last = textureSize(ourTexture, 0) - 1;
    return texelFetch(ourTexture, clamp(ivec2(floor(p)), ivec2(0), last), 0).rgb;
}
float bayer2(vec2 p) { p = floor(p); return fract(p.x / 2.0 + p.y * p.y * 0.75); }
float bayer4(vec2 p) { return bayer2(p * 0.5) * 0.25 + bayer2(p); }

void main()
{
    vec2 size = vec2(textureSize(ourTexture, 0));
    vec2 px   = floor(TexCoord * size) + 0.5;    // snap to 320x240 game pixels
    vec2 cell = floor(px);
    const float STEPS = 13.0;

    vec3  c = world(px);
    float t = bayer4(cell) + 1.0 / 32.0;
    FragColor = vec4(floor(c * STEPS + t) / STEPS, 1.0);
}
