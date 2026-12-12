// Texto inclinado (itálico) liso: desenha a textura do texto num retângulo mais largo,
// empurrando cada linha pra direita quanto mais alta ela for.
// Modo 0 = cor normal, 1 = metal (branco em cima, cinza embaixo), 2 = sombra (preto)
texture Tex;
float A = 1;      // largura do retângulo / largura do texto
float B = 0;      // deslocamento do topo / largura do texto
float Modo = 0;

sampler Amostra = sampler_state
{
    Texture = <Tex>;
    MinFilter = Linear;
    MagFilter = Linear;
    MipFilter = None;
    AddressU = Clamp;
    AddressV = Clamp;
};

float4 PS(float2 uv : TEXCOORD0, float4 cor : COLOR0) : COLOR0
{
    float u = uv.x * A - (1 - uv.y) * B;
    float4 c = tex2D(Amostra, float2(u, uv.y));
    float dentro = step(0, u) * step(u, 1);
    c *= dentro;

    // metal: branco no topo das letras, cinza claro embaixo
    float t = saturate((uv.y - 0.2) / 0.6);
    float metal = t < 0.42 ? 1 : (t < 0.8 ? 1 - (t - 0.42) / 0.38 * 0.34 : 0.66 + (t - 0.8) / 0.2 * 0.12);
    float g = Modo > 0.5 && Modo < 1.5 ? metal : 1;
    c.rgb *= g;
    c.rgb = Modo > 1.5 ? float3(0, 0, 0) : c.rgb;

    c.rgb *= cor.rgb;
    c *= cor.a;
    return c;
}

technique inclinado
{
    pass P0
    {
        PixelShader = compile ps_2_0 PS();
    }
}
