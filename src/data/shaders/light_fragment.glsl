#version 330 core

out     vec4      FragColor;
uniform vec2      aScale;
uniform vec4      aColor;
uniform vec2      emit;
uniform float     diffuse;
uniform sampler2D ourTexture;


// this can make light effect pretty - play with it
float lenn (vec2 v) {
    return sqrt(v.x*v.x + v.y*v.y);
}

void main() {
    float dist       = lenn(gl_FragCoord.xy - emit.xy);

    vec2 TexCoord = gl_FragCoord.xy / aScale - 1;
    // NOTE: this samples the buffer being drawn into (undefined in OpenGL, works on macOS).
    // If light breaks on another GPU, sample a copy of the buffer made before each polygon.
    vec4 TexColor = texture(ourTexture, TexCoord);

    FragColor           = mix(vec4(TexColor.rgb, 0.5), aColor, dist/diffuse);
}
