// STRIKE — skins de arma com escamas (Dragão, Cobra...). Tudo desenhado aqui, sem textura extra: peso zero.
// A textura original da arma entra só como luz/sombra pra manter os detalhes do modelo.
// Escrito enxuto pra caber no ps_2_0 (o mesmo da skin Neon Rosa).

texture gTexture0 < string textureState = "0,Texture"; >;

float  gTime = 0;
float  gScale = 18.0;                          // quantas escamas cabem na arma
float3 gScaleCenter = float3(0.80, 0.05, 0.05); // meio da escama
float3 gScaleEdge   = float3(0.25, 0.00, 0.00); // fundo da escama
float3 gLine        = float3(1.00, 0.75, 0.20); // contorno da escama
float  gLineAmt = 0.85;
float3 gBand        = float3(0.95, 0.85, 0.20); // losangos grandes por cima (cobra)
float  gBandAmt = 0.0;
float  gBandSize = 3.0;
float3 gGlow        = float3(1.00, 0.45, 0.10); // brilho que corre pela arma
float  gGlowAmt = 0.7;
float  gLight = 0.55;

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

    // escamas em fileiras desencontradas
    float2 uv = PS.TexCoord * float2(gScale, gScale * 1.6);
    uv.x += step(0.5, frac(uv.y * 0.5)) * 0.5;      // fileira sim, fileira não, meio passo pro lado
    float2 f = (frac(uv) - float2(0.5, 0.15)) * float2(1.0, 1.25);
    float d = length(f);
    float body = saturate(1.0 - d * 1.7);
    float edge = saturate((d - 0.40) * 8.0);

    float3 col = lerp(gScaleEdge, gScaleCenter, body);
    col = lerp(col, gLine, edge * gLineAmt);

    // losangos grandes (padrão de cobra)
    float2 b = abs(frac(PS.TexCoord * float2(gBandSize, gBandSize * 0.6)) - 0.5);
    float diamond = saturate((0.34 - (b.x + b.y)) * 25.0);
    col = lerp(col, gBand * (0.6 + body * 0.6), diamond * gBandAmt);

    // brilho correndo
    float g = saturate(sin((PS.TexCoord.x * 2.0 + PS.TexCoord.y) * 6.2831 - gTime * 1.6) * 0.5 + 0.5);
    g *= g; g *= g; g *= g;
    col += g * gGlow * gGlowAmt;

    col *= 0.50 + lum;
    return float4(col * max(PS.Diffuse.rgb, gLight), tex.a * PS.Diffuse.a);
}

technique Escamas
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
