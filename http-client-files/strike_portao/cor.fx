// Portão todo preto e sólido (sem transparência na grade). Só a luz do jogo dá um leve relevo.
float3 gPreto = float3(0.045, 0.045, 0.05);

float4 PS(float4 diffuse : COLOR0) : COLOR0
{
    return float4(gPreto * saturate(diffuse.rgb * 1.4 + 0.4), 1);
}

technique cor
{
    pass P0
    {
        AlphaBlendEnable = false;
        AlphaTestEnable = false;
        PixelShader = compile ps_2_0 PS();
    }
}
technique fallback { pass P0 { } }
