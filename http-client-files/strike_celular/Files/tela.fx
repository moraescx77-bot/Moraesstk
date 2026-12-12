// Tela do celular: desenha a textura (render target com a tela) com os cantos arredondados sem serrilhado.
// Também usado pras fotos redondas (avatar) em cima de fundo que não é sólido.
texture Tex;
float2 Tam = float2(350, 750);   // tamanho na tela (px)
float Raio = 46;                 // raio dos cantos (px)

sampler Amostra = sampler_state
{
    Texture = <Tex>;
    MinFilter = Linear;
    MagFilter = Linear;
    MipFilter = Linear;
    AddressU = Clamp;
    AddressV = Clamp;
};

float4 PS(float2 uv : TEXCOORD0, float4 cor : COLOR0) : COLOR0
{
    float4 c = tex2D(Amostra, uv);
    float2 p = uv * Tam;
    float2 q = abs(p - Tam * 0.5) - (Tam * 0.5 - Raio);
    float d = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - Raio;
    c.a *= saturate(0.5 - d);
    return c * cor;
}

technique Tela
{
    pass P0
    {
        PixelShader = compile ps_2_0 PS();
    }
}
