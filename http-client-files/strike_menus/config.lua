-- STRIKE MENUS — configuração (compartilhada client/server)
-- Para adicionar/remover itens, edite as listas abaixo. Imagens: assets/veh/<modelo>.png e assets/weap/<id>.png

MenusConfig = {}

-- Grupos de ACL que liberam as abas VIP e NEON (além de quem tem VIP ativo no strike_vipadmin)
MenusConfig.vipGroups = {'Console', 'Admin', 'SuperModerator', 'Moderator', 'Maça', 'Banana', 'Strike', 'Goiabão', 'Patrocinador', 'estafe', 'Natal'}

MenusConfig.vehicleCooldown = 3000   -- ms entre spawns
MenusConfig.fantasmaMs = 2000        -- ms que o carro recém-puxado fica meio transparente e sem colisão com outros carros
MenusConfig.weaponCooldown  = 800    -- ms entre armas

MenusConfig.tabs = {
    {id = 'gratis', label = 'Grátis',       vip = false},
    {id = 'vip',    label = 'VIP',          vip = true},
    {id = 'heli',   label = 'Helicópteros', vip = true},
}

MenusConfig.vehicles = {
    gratis = {
        {405, 'Golf GTI'}, {521, 'Tiger 800'}, {462, 'XMAX'},
        {566, 'Jetta'}, {458, 'Nivus'}, {567, 'Cruze Sedan'}, {479, 'S10'},
        {426, 'Classe C'}, {559, 'GTR R34'},
        {402, 'Supra MK4'},
        {561, 'Urus'}, {536, 'Supra A90'}, {579, 'Volvo XC90'},   -- vieram do VIP
        {594, 'OVNI', 'ovni'},   -- trancado: libera convidando 5 pessoas (F6 > Convites)
    },
    vip = {
        {411, '911'}, {415, 'GTR R35'}, {565, 'Agera'}, {603, 'LaFerrari'},
        {400, 'X7'}, {507, 'X6'}, {438, 'G63'}, {587, 'Camaro'}, {410, 'Huracán'}, {429, 'Porsche GT3'},
    },
    heli = {
        {497, 'Águia'}, {487, 'Maverick'}, {563, 'Raindance'},
    },
}
-- VIP mínimo de cada carro das abas VIP ('strike:vipTier': 1 Plus, 2 Premium, 3 Gold, 4 Black, 5 Diamond).
-- Cada VIP tem os carros dos VIPs de baixo. No Black pra cima todo carro VIP sai blindado.
MenusConfig.nomeTier = {'VIP PLUS', 'VIP PREMIUM', 'VIP GOLD', 'VIP BLACK', 'VIP DIAMOND'}
MenusConfig.vipTier = {
    [507] = 1,                          -- X6
    [400] = 2, [603] = 2,               -- X7, LaFerrari
    [438] = 3,                          -- G63 blindada
    [411] = 4, [415] = 4, [587] = 4,    -- 911, GTR R35, Camaro
    [565] = 5, [410] = 5, [429] = 5,    -- Agera, Huracán, Porsche GT3
    [497] = 4, [487] = 4, [563] = 4,    -- helicópteros
}
MenusConfig.blindadoTier = 4
function MenusConfig.tierDoCarro(tab, model)
    if not MenusConfig.tabIsVip(tab) then return 0 end
    return MenusConfig.vipTier[model] or 1
end
-- Cores do F2 (cor do carro e do LED de baixo): {nome, R, G, B}
MenusConfig.vehColors = {
    {'Branco', 245, 245, 245}, {'Preto', 15, 15, 18}, {'Prata', 150, 152, 158}, {'Vermelho', 232, 38, 52},
    {'Azul', 30, 110, 240}, {'Ciano', 0, 200, 255}, {'Verde', 40, 220, 110}, {'Amarelo', 255, 210, 0},
    {'Laranja', 255, 130, 0}, {'Roxo', 150, 60, 255}, {'Rosa', 255, 60, 190},
}

-- Cores de neon sorteadas na aba NEON
MenusConfig.neonColors = {
    {232, 38, 52}, {0, 200, 255}, {170, 60, 255}, {40, 255, 120}, {255, 140, 0}, {255, 40, 200}, {255, 255, 255},
}

MenusConfig.weapons = {
    {id = 31, name = 'M4',                ammo = 500},
    {id = 30, name = 'AK-47',             ammo = 500},
    {id = 24, name = 'Desert Eagle',      ammo = 200},
    {id = 23, name = 'Pistola Silenciada', ammo = 250},
    {id = 29, name = 'MP5',               ammo = 600},
    {id = 4,  name = 'Faca',              ammo = 1, sub = 'Mata em 2 golpes'},
}

function MenusConfig.findVehicle(tab, model)
    for _, v in ipairs(MenusConfig.vehicles[tab] or {}) do
        if v[1] == model then return v end
    end
end

function MenusConfig.findWeapon(id)
    for _, w in ipairs(MenusConfig.weapons) do
        if w.id == id then return w end
    end
end

function MenusConfig.tabIsVip(tab)
    for _, t in ipairs(MenusConfig.tabs) do
        if t.id == tab then return t.vip end
    end
    return true
end
