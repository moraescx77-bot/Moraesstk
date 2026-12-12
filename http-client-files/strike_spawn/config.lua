config = {

    keyID = 'ID', -- Elementdata de seu sistema de ID

    serverInfo = {
        color = '#E82634', -- cor do Strike
    },

    -- 4 opções na tela de renascer (a tela foi feita pra 4 cartões)
    positions = {
        {
            loc = 'Galpão',
            name = 'Desce e Quebra',
            description = 'Para renascer no local clique no \nbotão acima.',
            pos = {1155.0, -1334.5, 13.3, 270}, -- X, Y, Z, ROT
        },
        {
            loc = 'Hospital',
            name = 'Los Santos',
            description = 'Para renascer no local clique no \nbotão acima.',
            pos = {2025.87, -1422.56, 16.99, 134.88}, -- X, Y, Z, ROT
        },
        {
            loc = 'Hospital',
            name = 'Las Vegas',
            description = 'Para renascer no local clique no \nbotão acima.',
            pos = {1607.29, 1823.084, 10.82, 1.625}, -- X, Y, Z, ROT
        },
        {
            loc = "Personalizado",
            name = 'Posição personalizada para renascer',
            description = 'Exclusivo VIP\nuse /spawnperso pra marcar o local',
        },
    },

    -- TELA DE MORTE: 15 s "sangrando" e depois o jogador escolhe onde renascer.
    -- Se não escolher em 'escolher' segundos, renasce sozinho no local mais perto de onde morreu.
    renascer = {
        segundos = 20,  -- tempo da tela "VOCÊ FOI MORTO"; acabou = renasce sozinho no hospital mais perto
        escolher = 30,  -- tempo pra escolher; depois renasce sozinho no mais perto
        locais = {      -- as 3 opções da tela (icone: hospital | base | clinica; foto: imagem do topo do cartão)
            {categoria = 'HOSPITAL', nome = 'ALL SAINTS', area = 'Market', icone = 'hospital', foto = 'assets/images/local1.jpg',
             desc = 'Hospital central, perto do centro e das lojas.',
             camera = {1215, -1290, 40, 1178, -1323, 18}, pos = {1178.6, -1323.5, 14.1, 270}},
            {categoria = 'BASE', nome = 'HQ STRIKE', area = 'Temple', icone = 'base', foto = 'assets/images/local2.jpg',
             desc = 'A base da Strike no alto do Temple.',
             camera = {1245, -1060, 45, 1215, -1092, 28}, pos = {1215.126, -1092.699, 25.682, 180}},
            {categoria = 'HOSPITAL', nome = 'COUNTY GENERAL', area = 'Jefferson', icone = 'clinica', foto = 'assets/images/local3.jpg',
             desc = 'Lado leste da cidade, longe da confusão.',
             camera = {2065, -1385, 42, 2025, -1422, 20}, pos = {2025.87, -1422.56, 16.99, 134.88}},
        },
        -- (antigo) pontos sorteados do renascer automático — não usados mais
        pontos = {
            {1215.126, -1092.699, 25.682},   -- Temple
            {892.204, -1080.882, 24.297},    -- Vinewood
            {992.447, -1267.624, 15.031},    -- Market
            {1135.113, -1618.048, 13.855},   -- Verona Beach
        },
    },

    bases = {}, -- facções/bases removidas (servidor PvP)

    execute = function (element) -- Função executada após o player nascer
        setElementData(element, 'hunger', 100)
        setElementData(element, 'sede', 100)
        takeAllWeapons(element)
    end,

}
