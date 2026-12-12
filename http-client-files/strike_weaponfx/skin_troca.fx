// STRIKE — skin de arma (Goiaba): troca a textura da arma pela da skin escolhida
texture gTexture;

technique TrocaTextura
{
    pass P0
    {
        Texture[0] = gTexture;
    }
}
