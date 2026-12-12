// Desfoque gaussiano (uma direção por vez). Usado na tela de morte: horizontal e depois vertical.
texture Tex;
float2 Dir = float2(1, 0);   // (1,0) horizontal | (0,1) vertical
float2 Px = float2(0.001, 0.001);   // 1 / tamanho da textura
float Forca = 2.0;

sampler Amostra = sampler_state
{
    Texture = <Tex>;
    MinFilter = Linear;
    MagFilter = Linear;
    AddressU = Clamp;
    AddressV = Clamp;
};

float4 PS(float2 uv : TEXCOORD0) : COLOR0
{
    float2 d = Dir * Px * Forca;
    float4 c = tex2D(Amostra, uv) * 0.2270270270;
    c += tex2D(Amostra, uv + d * 1.3846153846) * 0.3162162162;
    c += tex2D(Amostra, uv - d * 1.3846153846) * 0.3162162162;
    c += tex2D(Amostra, uv + d * 3.2307692308) * 0.0702702703;
    c += tex2D(Amostra, uv - d * 3.2307692308) * 0.0702702703;
    c.a = 1;
    return c;
}

technique Desfoque
{
    pass P0
    {
        PixelShader = compile ps_2_0 PS();
    }
}
