-- STRIKE PAUSE MENU (ESC) — configuração

PauseConfig = {}

-- Grupos de ACL de VIP, do maior para o menor (o primeiro encontrado é exibido)
PauseConfig.vips = {'Patrocinador', 'Goiabão', 'Strike', 'Banana', 'Maça', 'Natal', 'estafe'}
-- Grupos de staff que também têm os benefícios VIP (aparece como "VIP STAFF")
PauseConfig.staffVip = {'Console', 'Admin', 'SuperModerator', 'Moderator'}

-- ACL das corporações (contam como polícia) e facções (contam como bandidos) — vêm do strike_groups (elementData 'grupo.tag')
PauseConfig.policeTags  = {pc = true, gate = true, bope = true, pf = true, corregedoria = true, prf = true, pm = true}
PauseConfig.criminalTags = {favela1 = true, favela2 = true, favela3 = true, favela4 = true, favela5 = true, favela6 = true,
                            favela7 = true, favela8 = true, favela9 = true, favela11 = true, mansaopraia = true}

PauseConfig.xpPerLevel = 150   -- igual ao strike_levelsystemxp
PauseConfig.kickText = 'Volte sempre para o Strike.'

-- Armas que contam para a taxa de acerto
PauseConfig.isGun = function(w) return w and w >= 22 and w <= 34 end

-- Conquistas: stat usada, meta, nome e descrição
-- stats disponíveis: kills, deaths, headshots, damage, kd, accuracy, shots, level, bank, playtimeH
PauseConfig.trophies = {
    {stat = 'kills',     goal = 1,       name = 'Primeiro sangue', desc = 'Faça sua primeira kill'},
    {stat = 'kills',     goal = 50,      name = 'Atirador',        desc = 'Alcance 50 kills'},
    {stat = 'kills',     goal = 250,     name = 'Exterminador',    desc = 'Alcance 250 kills'},
    {stat = 'kills',     goal = 1000,    name = 'Lenda do Strike', desc = 'Alcance 1.000 kills'},
    {stat = 'headshots', goal = 25,      name = 'Cabeça fria',     desc = '25 tiros na cabeça'},
    {stat = 'accuracy',  goal = 40,      name = 'Mira laser',      desc = '40% de acerto (500+ tiros)', minShots = 500},
    {stat = 'kd',        goal = 2,       name = 'Intocável',       desc = 'K/D 2.0 com 20+ kills', minKills = 20},
    {stat = 'level',     goal = 10,      name = 'Veterano',        desc = 'Chegue ao level 10'},
    {stat = 'bank',      goal = 1000000, name = 'Milionário',      desc = 'R$ 1.000.000 no banco'},
    {stat = 'playtimeH', goal = 100,     name = 'Viciado',         desc = '100 horas jogadas'},
}
