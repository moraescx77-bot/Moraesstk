// Cor fixa da joalheria: textura x cor do vértice x brilho constante.
// O GTA às vezes desenha esses objetos com a luz ligada (cor do vértice dobrada) e às vezes desligada (cor normal),
// e aí as cores ficavam sumindo e voltando. Aqui a luz do GTA é ignorada: a loja tem sempre a mesma cor.
#include "mta-helper.fx"

float3 gCor = float3(1.10, 1.05, 1.11);   // brilho e tom da loja; o Lua ajusta pelo JO.cor

sampler Sampler0 = sampler_state { Texture = (gTexture0); };

struct VSInput  { float3 Position : POSITION0; float4 Diffuse : COLOR0; float2 TexCoord : TEXCOORD0; };
struct PSInput  { float4 Position : POSITION0; float4 Diffuse : COLOR0; float2 TexCoord : TEXCOORD0; };

PSInput VS(VSInput v)
{
    PSInput o = (PSInput)0;
    o.Position = MTACalcScreenPosition(v.Position);
    o.TexCoord = v.TexCoord;
    o.Diffuse = float4(saturate(v.Diffuse.rgb * gCor), v.Diffuse.a * gMaterialDiffuse.a);   // alfa do material = vidro
    return o;
}

float4 PS(PSInput i) : COLOR0
{
    return tex2D(Sampler0, i.TexCoord) * i.Diffuse;
}

technique cor_fixa
{
    pass P0
    {
        VertexShader = compile vs_2_0 VS();
        PixelShader = compile ps_2_0 PS();
    }
}
