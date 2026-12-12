// recorta a textura num círculo (borda suave)
texture Tex;
sampler S = sampler_state
{
    Texture = <Tex>;
    MinFilter = Linear; MagFilter = Linear; MipFilter = Linear;
    AddressU = Clamp; AddressV = Clamp;
};

float4 PS(float2 uv : TEXCOORD0, float4 cor : COLOR0) : COLOR0
{
    float4 c = tex2D(S, uv);
    float d = distance(uv, float2(0.5, 0.5));
    c.a *= saturate((0.5 - d) * 60);
    return c * cor;
}

technique circulo
{
    pass P0 { PixelShader = compile ps_2_0 PS(); }
}
