// Troca a textura de uma parte do prédio pela textura nova (mantém a luz do jogo).
texture gTexture;

technique Troca
{
    pass P0
    {
        Texture[0] = gTexture;
    }
}
