// Interior com cara de loja: troca a textura (ou mantém a original), clareia a luz pré-calculada
// (a casca da lanchonete vem muito escura) e continua cortando o vão da porta, igual ao esconder.fx.
#include "mta-helper.fx"

texture gTex;                       // textura nova
bool gTrocar = false;               // false = usa a textura original e só clareia
float2 gEscala = float2(1, 1);      // repetição da textura nova
float gBrilho = 1;                  // multiplica a luz
float3 gMin = float3(1, 1, 1);      // caixa do vão (min > max = não corta nada)
float3 gMax = float3(0, 0, 0);

sampler Orig = sampler_state { Texture = (gTexture0); };
sampler Nova = sampler_state
{
    Texture = (gTex);
    MinFilter = Linear; MagFilter = Linear; MipFilter = Linear;
    AddressU = Wrap; AddressV = Wrap;
};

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
    float4 c = gTrocar ? tex2D(Nova, i.TexCoord * gEscala) : tex2D(Orig, i.TexCoord);
    c *= i.Diffuse;
    c.rgb = saturate(c.rgb * gBrilho);
    return c;
}

technique loja
{
    pass P0
    {
        VertexShader = compile vs_2_0 VS();
        PixelShader = compile ps_2_0 PS();
    }
}
