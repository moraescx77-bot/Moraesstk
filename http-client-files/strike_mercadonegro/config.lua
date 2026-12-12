-- STRIKE — MERCADO NEGRO (loja do bloco sw_block06 em Blueberry, porta embaixo do toldo)
-- Sem teleporte: o prédio ganhou colisão oca (sw_block06.col) e um interior de verdade dentro dele.
MN = {}

-- origem do prédio (sw_block06) no mapa: os modelos novos usam as coordenadas dele
MN.predio = {x = 207.805, y = -191.844, z = 0.578}
MN.predioModelo = 12924
MN.predioCol = 'sw_block06.col'

-- interior (casca de lanchonete do GTA, a mesma de Palomino Creek) montado dentro do prédio
MN.interior = {modelo = 12841, x = 215.905, y = -188.474, z = 2.85, rot = 90}   -- frente encostada na parede da rua
MN.bancos   = {modelo = 12842, x = 216.694, y = -186.81,  z = 1.045, rot = 270}

-- modelos feitos pro mercado negro: mesmas texturas do interior (cos_pizzaplace), mas com nomes próprios
-- (mn_reboco, mn_azulejo, mn_metal) pra o corte do vão na parede do prédio não apagar as peças novas
MN.txd = 'mn_texturas.txd'
MN.paredes = {pai = 12841, dff = 'mn_parede.dff', col = 'mn_parede.col'}   -- fecha as aberturas da frente e do fundo + batente
MN.folha   = {pai = 12841, dff = 'mn_folha.dff',  col = 'mn_folha.col'}    -- folha de vidro com moldura de alumínio

-- porta automática de vidro de correr (tipo shopping): duas folhas de 1,5 m num vão de 3 m
MN.porta = {x = 213.2, y = -183.84, z = 0.578}          -- meio do vão, na parede da rua
MN.folhaY = -183.874                                    -- trilho das folhas: dentro da espessura da parede
MN.folhas = {
    {x = 212.430, abre = -1.50},                        -- folha da esquerda entra na parede da esquerda
    {x = 213.980, abre =  1.50},                        -- folha da direita entra na parede da direita
}
MN.portaRaio = 2.6               -- chegou perto (de fora ou de dentro), abre
MN.portaTempoAbrir = 650         -- ms
MN.portaTempoFechar = 900

-- placa da pizzaria no telhado: textura do próprio prédio, escondida só nesse bloco
MN.placaTextura = 'pizzasign_LAe'
MN.placaCaixa = {180, -215, -5, 240, -165, 40}               -- xmin, ymin, zmin, xmax, ymax, zmax

-- vão da porta (3 m): some a parede do prédio e do interior só nesse pedaço
-- (o chão xadrez do interior, b_wtilesreflect, e o chão da rua ficam fora da lista: o corte vai até o chão)
MN.vaoCaixa = {211.7, -185.3, 0.3, 214.7, -183.45, 3.15}
MN.vaoTexturas = {'washapartwall1_256', 'forumstand1_LAe', 'acrooftop1256', 'sw_shutters1', 'alleydoor4',
                  'corporate3', 'sw_storewin01', 'sw_wallbrick_07',
                  'roughmotwall1', 'swimpoolside1_128', 'gnhotelwall02_128',
                  'bluapartwall1_256', 'shutter_64', 'ws_greymetal'}

-- chão do recuo da porta antiga do prédio (ws_carparknew2, 1 m de largura) ficava 1 mm acima do piso xadrez
-- e aparecia como risco escuro na soleira: some só ali, sem encostar no chão da rua (que começa no lado de fora da parede)
MN.recuoCaixa = {212.6, -184.1, 0.3, 213.8, -183.85, 0.9}
MN.recuoTexturas = {'ws_carparknew2'}

-- ===================== CARA DE LOJA =====================
-- Sala: x 209.07..222.75, y -191.86 (fundo) .. -183.91 (frente), chão z 0.578, teto z 4.65.
-- Pilares no meio em y -188.36 (x 212.98 / 216.71 / 220.41). Balcão do caixa no lado esquerdo (x 210.2..210.9).
-- {modelo, x, y, z, rotação}  — objetos do GTA (lojas 24/7), criados no servidor (todo mundo vê e colide)
MN.moveis = {
    {2542, 214.820, -191.34, 0.578, 180},   -- prateleira de supermercado no fundo (5 módulos de 1 m)
    {2541, 215.820, -191.34, 0.578, 180},
    {2541, 216.820, -191.34, 0.578, 180},
    {2541, 217.820, -191.34, 0.578, 180},
    {2871, 218.820, -191.34, 0.578, 180},
    {1990, 222.230, -190.85, 0.578, 270},   -- geladeiras de bebida cheias (cooler de bar do GTA) na parede da direita
    {1989, 222.230, -189.85, 0.578, 270},
    {1990, 222.230, -188.85, 0.578, 270},
    {1989, 222.230, -187.85, 0.578, 270},
    {2361, 218.150, -184.44, 0.578,   0},   -- freezer de sorvete encostado na frente
    {2369, 210.320, -189.44, 1.480,  90},   -- caixa registradora em cima do balcão (teclado e gaveta pro vendedor)
    {1885, 215.600, -184.50, 0.578,   0},   -- cestinhas na entrada
    {1886, 222.500, -184.20, 4.640, 225},   -- câmera de segurança no canto
    {1893, 213.000, -185.40, 4.640,   0},   -- luminárias penduradas no teto
    {1893, 218.200, -185.40, 4.640,   0},
    {1893, 213.600, -190.30, 4.640,   0},
    {1893, 218.200, -190.30, 4.640,   0},
}

-- gôndola de bebidas (garrafas dos dois lados e caixas "GABA LARGE" em cima): 1 módulo de 2 m recortado
-- da loja de bebidas do GTA (cos_liqinsidebits), com as texturas dela. Uma no meio de cada vão entre os pilares.
MN.bebidas = {pai = 12845, dff = 'mn_bebidas.dff', col = 'mn_bebidas.col', txd = 'mn_bebidas.txd'}
MN.bebidasPos = {
    {214.845, -188.36, 0.578, 0},
    {218.560, -188.36, 0.578, 0},
}

-- texturas do interior (só na casca da loja e nas paredes novas; o resto do mapa não muda)
-- casca = nomes na casca da lanchonete | meus = nomes nas paredes novas (mn_parede)
-- arquivo = textura nova (nil = mantém a original e só clareia) | corta = respeita o vão da porta
MN.loja = {
    brilho = 2.8,   -- a luz pré-calculada da casca é bem escura; isso deixa a loja iluminada (3.5 ficava claro demais)
    texturas = {
        {casca = {'b_wtilesreflect'},    meus = {},             arquivo = 'tex/piso.png',   escala = 1, corta = false},
        {casca = {'washapartwall1_256'}, meus = {'mn_reboco'},  arquivo = 'tex/parede.png', escala = 1, corta = true},
        {casca = {'swimpoolside1_128'},  meus = {'mn_azulejo'}, arquivo = 'tex/rodape.png', escala = 1, corta = true, brilho = 0.8},
        {casca = {'gnhotelwall02_128'},  meus = {},             arquivo = 'tex/teto.png',   escala = 1, corta = true},
        {casca = {'roughmotwall1'},      meus = {},             corta = true},
    },
}
