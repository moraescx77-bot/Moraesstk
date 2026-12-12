-- STRIKE BATTLE ROYALE — configuração

BR = {}

BR.minPlayers  = 2        -- mínimo na fila para começar sozinho (admin pode forçar com /brstart)
BR.maxPlayers  = 40
BR.countdown   = 30       -- segundos de contagem depois que atinge o mínimo
BR.dimension   = 777      -- dimensão da partida (não se mistura com o resto do servidor)
BR.dropHeight  = 420      -- altura do salto de paraquedas
BR.reward      = 25000    -- dinheiro pro vencedor
BR.winXP       = 75       -- XP pro vencedor (as kills dentro da partida dão XP normal também)
BR.lootCount   = 220
BR.adminGroups = {'Console', 'Admin'}

-- região do mapa (Red County: Blueberry, Montgomery, Dillimore, fazendas)
BR.region = {x = 650, y = -50, radius = 650}

-- fases da zona: espera (s), tempo fechando (s), raio final, dano/s fora da zona
BR.phases = {
    {wait = 75, shrink = 45, radius = 430, dps = 1},
    {wait = 50, shrink = 40, radius = 260, dps = 2},
    {wait = 45, shrink = 35, radius = 140, dps = 4},
    {wait = 35, shrink = 30, radius = 70,  dps = 6},
    {wait = 30, shrink = 25, radius = 25,  dps = 9},
    {wait = 20, shrink = 30, radius = 0,   dps = 15},
}

-- loot: peso = chance relativa. model = objeto mostrado no chão
BR.loot = {
    {kind = 'weapon', id = 22, ammo = 85,  weight = 14, name = 'Pistola',      model = 346},
    {kind = 'weapon', id = 24, ammo = 35,  weight = 7,  name = 'Desert Eagle', model = 348},
    {kind = 'weapon', id = 25, ammo = 30,  weight = 8,  name = 'Escopeta',     model = 349},
    {kind = 'weapon', id = 28, ammo = 150, weight = 6,  name = 'Uzi',          model = 352},
    {kind = 'weapon', id = 29, ammo = 150, weight = 8,  name = 'MP5',          model = 353},
    {kind = 'weapon', id = 32, ammo = 150, weight = 5,  name = 'Tec-9',        model = 372},
    {kind = 'weapon', id = 30, ammo = 120, weight = 6,  name = 'AK-47',        model = 355},
    {kind = 'weapon', id = 31, ammo = 120, weight = 5,  name = 'M4',           model = 356},
    {kind = 'weapon', id = 33, ammo = 25,  weight = 4,  name = 'Rifle',        model = 357},
    {kind = 'weapon', id = 34, ammo = 15,  weight = 2,  name = 'Sniper',       model = 358},
    {kind = 'armor',  amount = 50,         weight = 10, name = 'Colete',       model = 1242},
    {kind = 'health', amount = 50,         weight = 10, name = 'Kit médico',   model = 1240},
}
