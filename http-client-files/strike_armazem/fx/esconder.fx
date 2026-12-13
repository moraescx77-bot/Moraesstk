// Some com uma textura do mapa, mas SÓ dentro de uma caixa no mundo (o resto do mapa continua normal).
// Usado pra placa da pizzaria e pro vão da porta na parede do prédio.
#include "mta-helper.fx"

float3 gMin = float3(1, 1, 1);
float3 gMax = float3(0, 0, 0);

sampler Sampler0 = sampler_state { Texture = (gTexture0); };

struct VSInput  { float3 Position : POSITION0; float4 Diffuse : COLOR0; float2 TexCoord : TEXCOORD0; };
struct PSInput  { float4 Position : POSITION0; float4 Diffuse : COLOR0; float2 TexCoord : TEXCOORD0; float3 WorldPos : TEXCOORD1; };

PSInput VS(VSInput v)
{
    PSInput o = (PSInput)0;
    o.Position = MTACalcScreenPosition(v.Position);
    o.WorldPos = MTACalcWorldPosition(v.Position);
    o.TexCoord = v.TexCoord;
    o.Diffuse = MTACalcGTABuildingDiffuse(v.Diffuse);
    return o;
}

float4 PS(PSInput i) : COLOR0
{
    bool some = all(i.WorldPos >= gMin) && all(i.WorldPos <= gMax);
    clip(some ? -1 : 1);
    return tex2D(Sampler0, i.TexCoord) * i.Diffuse;
}

technique esconder
{
    pass P0
    {
        VertexShader = compile vs_2_0 VS();
        PixelShader = compile ps_2_0 PS();
    }
}
