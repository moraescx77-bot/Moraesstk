// STRIKE — skin de arma "Neon Rosa"
// Usa a textura original como base de luz/sombra e pinta em rosa→violeta com brilho animado.

texture gTexture0 < string textureState = "0,Texture"; >;

float  gTime = 0;
float3 gColorA = float3(1.00, 0.30, 0.85);   // rosa
float3 gColorB = float3(0.55, 0.18, 1.00);   // violeta
float  gGlow = 0.55;

sampler Sampler0 = sampler_state
{
    Texture   = (gTexture0);
    MinFilter = Linear;
    MagFilter = Linear;
    MipFilter = Linear;
};

struct PSInput
{
    float4 Position : POSITION0;
    float4 Diffuse  : COLOR0;
    float2 TexCoord : TEXCOORD0;
};

float4 PixelShaderFunction(PSInput PS) : COLOR0
{
    float4 tex = tex2D(Sampler0, PS.TexCoord);
    float lum = dot(tex.rgb, float3(0.299, 0.587, 0.114));

    // base rosa/violeta mantendo os detalhes do modelo
    float3 base = lerp(gColorB, gColorA, saturate(lum * 1.8 + 0.15));
    float3 col = base * (0.45 + lum * 1.15);

    // faixa de brilho que corre pela arma (potência 16 por multiplicações)
    float band = saturate(sin((PS.TexCoord.x * 2.0 + PS.TexCoord.y) * 6.2831 - gTime * 2.2) * 0.5 + 0.5);
    band *= band; band *= band; band *= band; band *= band;
    col += band * float3(1.0, 0.75, 1.0) * 0.9;

    // brilhos/estrelinhas piscando
    float sp = saturate(sin(PS.TexCoord.x * 157.0 + PS.TexCoord.y * 113.0 + gTime * 4.0));
    sp *= sp; sp *= sp; sp *= sp; sp *= sp; sp *= sp;
    col += sp * float3(1.0, 0.85, 1.0) * 1.3;

    // emissivo leve: não fica escuro de noite
    float3 lit = max(PS.Diffuse.rgb, float3(gGlow, gGlow, gGlow));
    return float4(col * lit, tex.a * PS.Diffuse.a);
}

technique NeonRosa
{
    pass P0
    {
        PixelShader = compile ps_2_0 PixelShaderFunction();
    }
}

technique fallback
{
    pass P0 { }
}
