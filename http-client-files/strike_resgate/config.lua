-- STRIKE — RESGATE: pegar no colo, farmácia (seringa) e reanimar
RESGATE = {
    -- seringa
    precoSeringa = 500,      -- R$ (dinheiro do jogo)
    precoRadio = 2500,       -- rádio comunicador (compra uma vez só; usa o strike_radio)
    precoCelular = 1500,     -- celular (compra uma vez só, fica na conta; usa o strike_celular, tecla K)
    precoColete = 1000,      -- colete (enche a blindagem até 100)
    maxSeringas = 10,        -- máximo que cada um pode carregar
    -- pegar no colo
    distPegar = 2.5,         -- metros até a pessoa pra /pegar
    distCarro = 5,           -- ao /soltar perto de um carro a até essa distância, a pessoa vai pro banco de trás/carona
    bancos = {2, 3, 1},      -- ordem dos bancos: P3 (trás esq.), P4 (trás dir.), P2 (carona)
    pedidoSeg = 10,          -- segundos pra pessoa aceitar ser carregada (/aceitar)
    -- reanimar
    distReanimar = 1.5,      -- metros até o corpo (medido no chão; tem que estar colado)
    tempoReanimar = 5,       -- segundos da massagem até levantar
    vidaReanimar = 40,       -- vida que a pessoa volta
    -- farmácia
    skinFarmaceutico = 276,  -- skin do vendedor (médico)
    distLoja = 2.5,          -- distância pra aparecer o "E" e poder comprar
    -- lojas iniciais (staff troca com /lojinhaaqui e remove com /lojinhatirar). x, y, z, rotação
    lojasPadrao = {
        {209.6, -189.6, 1.578, 270},    -- mercado negro de Blueberry, atrás do balcão do caixa (antes ficava no galpão: 1181.6, -1323.5, 14.1, 90)
        {2028.6, -1425.3, 16.99, 134},   -- hospital County General
    },
}
