// STRIKE — troca a textura da placa do GTA por uma imagem nossa
texture gTexture;

technique placa
{
    pass P0
    {
        Texture[0] = gTexture;
    }
}
