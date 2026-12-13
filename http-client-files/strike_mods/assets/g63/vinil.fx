// STRIKE — vinil do G63: desenha o adesivo (pinceladas) por cima da COR do carro.
// A lataria usa a textura white01 com um UV de lado (feito no 438.dff); aqui a cor da pintura continua vindo do
// material (a que o jogador escolheu) e o adesivo entra por cima, então pintar o carro não tira o desenho.
#include "mta-helper.fx"

texture gVinil;
float gBrilho = 0.45;      // brilho do sol na lataria
float gReflexo = 0.16;     // reflexo do céu (o shader tira o reflexo original do GTA, isso devolve um pouco)

sampler SampVinil = sampler_state
{
    Texture = (gVinil);
    MinFilter = Anisotropic; MagFilter = Linear; MipFilter = Linear; MaxAnisotropy = 8;
    AddressU = Clamp; AddressV = Clamp;
};

struct VSIn
{
    float3 Position : POSITION0;
    float3 Normal   : NORMAL0;
    float4 Diffuse  : COLOR0;
    float2 TexCoord : TEXCOORD0;
};

struct PSIn
{
    float4 Position : POSITION0;
    float4 Pintura  : COLOR0;      // cor do carro já com a luz do GTA
    float4 Luz      : COLOR1;      // só a luz (pro adesivo)
    float2 TexCoord : TEXCOORD0;
    float  Lado     : TEXCOORD1;   // 1 = lateral do carro, 0 = capô/teto/frente/trás
    float3 NMundo   : TEXCOORD2;
    float3 PMundo   : TEXCOORD3;
};

PSIn VS(VSIn In)
{
    PSIn o;
    o.Position = MTACalcScreenPosition(In.Position);
    float3 wn = MTACalcWorldNormal(In.Normal);
    o.Pintura = MTACalcGTAVehicleDiffuse(wn, In.Diffuse);
    float dirf = max(0, dot(wn, -gLightDirection));
    o.Luz = saturate(gLightDiffuse * dirf + gGlobalAmbient + gLightAmbient);
    o.Luz.a = 1;
    o.TexCoord = In.TexCoord;
    o.Lado = abs(normalize(In.Normal).x);
    o.NMundo = wn;
    o.PMundo = MTACalcWorldPosition(In.Position);
    return o;
}

float4 PS(PSIn i) : COLOR0
{
    float4 v = tex2D(SampVinil, i.TexCoord);
    float m = v.a * smoothstep(0.5, 0.7, i.Lado);
    float3 c = lerp(i.Pintura.rgb, v.rgb * i.Luz.rgb, m);

    float3 n = normalize(i.NMundo);
    float3 cam = normalize(i.PMundo - gCameraPosition);
    float s = MTACalculateSpecular(cam, gLightDirection, n, 28);
    c += s * gBrilho * gLightDiffuse.rgb;
    float3 r = reflect(cam, n);
    float ceu = saturate(r.z * 0.6 + 0.4);
    float fres = pow(1 - saturate(dot(-cam, n)), 3);
    c += (0.25 + 0.75 * ceu) * gReflexo * (0.35 + fres) * i.Luz.rgb;

    return float4(saturate(c), i.Pintura.a);
}

technique VinilG63
{
    pass P0
    {
        VertexShader = compile vs_3_0 VS();
        PixelShader  = compile ps_3_0 PS();
    }
}

// sem suporte a shader: fica como era (só a cor)
technique fallback
{
    pass P0 { }
}
