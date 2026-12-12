// Arco com ponta redonda (o mesmo desenho do SVG com stroke-dasharray), feito direto na GPU.
// Começa nas 3h e vai no sentido horário; a rotação vem do dxDrawImage. A cor vem do tocolor do dxDrawImage.
float gTam = 60;              // lado da imagem em pixels
float gEsp = 3;               // espessura do traço em pixels
float gFrac = 1;              // quanto do círculo o arco cobre (0..1)
float2 gFim = float2(1, 0);   // direção do fim do arco (cos, sin)

float4 PS(float2 uv : TEXCOORD0, float4 cor : COLOR0) : COLOR0
{
    float2 p = (uv - 0.5) * gTam;
    float rc = gTam * 0.5 - gEsp * 0.5 - 1;
    float dAnel = abs(length(p) - rc);
    float dPonta = min(length(p - float2(rc, 0)), length(p - gFim * rc));
    // dentro do ângulo do arco?
    float cr = p.x * gFim.y - p.y * gFim.x;
    float ate180 = step(0, p.y) * step(0, cr);
    float mais180 = 1 - (1 - step(0, cr)) * (1 - step(0, p.y));
    float dentro = lerp(mais180, ate180, step(gFrac, 0.5));
    dentro = max(dentro, step(0.9999, gFrac));
    float d = lerp(dPonta, dAnel, dentro);
    float a = saturate(gEsp * 0.5 - d + 0.5);
    return float4(cor.rgb, cor.a * a);
}

technique arco
{
    pass P0
    {
        PixelShader = compile ps_2_0 PS();
    }
}
