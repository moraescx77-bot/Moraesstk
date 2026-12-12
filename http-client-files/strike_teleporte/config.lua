-- STRIKE TELEPORTE (F3) — lugares do menu. x, y, z, rotação
TELEPORTE = {
    tecla = 'F3',
    espera = 15,        -- segundos entre um teleporte e outro
    semDano = 10,       -- não deixa teleportar se tomou dano nos últimos X segundos
    lugares = {
        {nome = 'Praça de LS',      desc = 'Teletransportar para a Praça (Pershing Square).', pos = {1479.6, -1666.5, 14.05, 180}},
        {nome = 'Ammu LS',          desc = 'Teletransportar para a Ammu-Nation de Market.',   pos = {1365.3, -1281.4, 13.55, 90}},
        {nome = 'Praia de LS',      desc = 'Teletransportar para a praia de Santa Maria.',    pos = {370.0, -1815.0, 7.84, 0}},
        {nome = 'Aeroporto LS',     desc = 'Teletransportar para o aeroporto de LS.',         pos = {1685.0, -2240.0, 13.55, 180}},
        {nome = 'Centro de SF',     desc = 'Teletransportar para o centro de San Fierro.',    pos = {-1981.0, 137.0, 27.69, 90}},
        {nome = 'Strip de LV',      desc = 'Teletransportar para a Strip de Las Venturas.',   pos = {2032.0, 1340.0, 10.82, 270}},
        {nome = 'Aeroporto LV',     desc = 'Teletransportar para o aeroporto de LV.',         pos = {1677.0, 1447.0, 10.78, 270}},
    },
}
