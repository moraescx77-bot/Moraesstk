-- STRIKE — JOALHERIA (Rodeo): loja de verdade dentro do prédio rodeo02_LAw2, com porta dupla de vidro no meio da fachada.
-- Os modelos foram feitos nas coordenadas do próprio prédio: todos vão na origem dele.
JO = {}

JO.origem = {472.4375, -1509.4453, 30.125}       -- origem do prédio rodeo02_LAw2 (6334)
JO.predioModelo = 6334
JO.predioCol = 'modelos/rodeo02_law2.col'         -- colisão original do prédio com o vão da porta aberto
JO.txd = 'modelos/jo_texturas.txd'

JO.modelos = {
    {pai = 12841, dff = 'modelos/jo_sala.dff',  col = 'modelos/jo_sala.col',  lod = 170},                 -- sala, portal, placa, vitrines, balcões
    {pai = 12841, dff = 'modelos/jo_joias.dff', col = 'modelos/jo_joias.col', lod = 90},                  -- bustos, colares, anéis, relógios, lustre
    {pai = 12841, dff = 'modelos/jo_vidro.dff', col = 'modelos/jo_vidro.col', lod = 120, vidro = true},   -- vidros das vitrines e balcões
}
JO.folha = {pai = 12841, dff = 'modelos/jo_folha.dff', col = 'modelos/jo_folha.col', vidro = true}   -- folha de vidro com moldura dourada

-- porta dupla normal (não é automática): cada folha abre quando alguém empurra (anda contra ela) ou atira nela,
-- sempre pro lado oposto de quem empurrou/atirou, e volta a fechar sozinha depois de um tempo
JO.chao = 19.5
JO.planoX = 474.2375            -- linha da porta fechada (x do mundo)
JO.folhas = {   -- dobradiça (x, y), rotação fechada, quanto gira pra dentro / pra fora, faixa y que a folha cobre fechada
    {x = 474.2375, y = -1499.8953, rz = 0,   dentro = 90,  fora = -84, y0 = -1499.8953, y1 = -1498.7703},
    {x = 474.2375, y = -1497.6453, rz = 180, dentro = -90, fora = 84,  y0 = -1498.7703, y1 = -1497.6453},
}
JO.porta = {474.2375, -1498.7703, 20.5}
JO.portaArea = 1.8              -- alguém nessa distância da porta: ela espera pra fechar (não fecha em cima de ninguém)
JO.portaFechar = 4000           -- ms aberta depois do último empurrão/tiro
JO.portaTempoAbrir = 450        -- ms
JO.portaTempoFechar = 1300

-- brilho/tom fixo das peças da loja (r, g, b): multiplica a cor dos vértices; o GTA não mexe mais nisso
JO.cor = {1.10, 1.05, 1.11}

-- vão na fachada: some só a textura da fachada e só dentro dessa caixa
JO.vaoTexturas = {'rodwall08_LAw2'}
JO.vaoCaixa = {474.9, -1499.8953, 19.0, 475.8, -1497.6453, 22.56}

-- móveis do GTA (criados no servidor): {modelo, x, y, z, rotZ}
JO.moveis = {
    {2010, 473.6375, -1504.6953, 19.95, 0},     -- planta alta, canto da frente (sul)
    {2010, 473.6375, -1492.7953, 19.95, 0},     -- planta alta, canto da frente (norte)
    {2010, 464.5875, -1492.8453, 19.95, 0},     -- planta alta, fundo (norte)
    {1886, 473.9875, -1492.2953, 24.395, 225},  -- câmera de segurança, canto da frente
    {1886, 464.2375, -1505.1953, 24.395, 45},   -- câmera de segurança, fundo
}
