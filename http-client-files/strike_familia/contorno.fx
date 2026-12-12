// Contorno amarelo no personagem da família.
// Passo 1: desenha o personagem "inchado" pela normal, todo amarelo, sem gravar profundidade.
// Passo 2: desenha o personagem normal por cima -> só a borda amarela sobra.
float4 gColor = float4(1.0, 0.82, 0.15, 0.95);
float gThickness = 0.028;

float4x4 gWorld : WORLD;
float4x4 gView : VIEW;
float4x4 gProjection : PROJECTION;

struct VSIn  { float3 Position : POSITION0; float3 Normal : NORMAL0; };
struct VSOut { float4 Position : POSITION0; };

VSOut VSOutline(VSIn i)
{
    VSOut o;
    float4 wp = mul(float4(i.Position, 1), gWorld);
    float3 n = mul(i.Normal, (float3x3)gWorld);
    float len = length(n);
    // sem normal (alguns modelos): incha a partir do centro do modelo
    float3 dir = len > 0.001 ? n / len : normalize(wp.xyz - mul(float4(0, 0, 0, 1), gWorld).xyz + float3(0, 0, 0.0001));
    wp.xyz += dir * gThickness;
    o.Position = mul(mul(wp, gView), gProjection);
    return o;
}
float4 PSOutline() : COLOR0 { return gColor; }

technique contorno
{
    pass P0
    {
        CullMode = NONE;
        ZWriteEnable = false;
        AlphaBlendEnable = true;
        SrcBlend = SRCALPHA;
        DestBlend = INVSRCALPHA;
        VertexShader = compile vs_2_0 VSOutline();
        PixelShader = compile ps_2_0 PSOutline();
    }
    pass P1
    {
        ZWriteEnable = true;
        VertexShader = null;
        PixelShader = null;
    }
}

technique fallback { pass P0 { } }
