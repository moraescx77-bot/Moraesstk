-- STRIKE ANTICHEAT — configuração
-- Ações possíveis pra cada detecção:
--   'avisar' = só avisa o staff (chat + print da tela) e grava no log
--   'kick'   = avisa e expulsa
--   'ban'    = avisa e bane pelo serial (tempo em AC.banTempo)
AC = {}

AC.acoes = {
    arma      = 'kick',    -- arma proibida (RPG, minigun...)
    armaSerial= 'kick',    -- arma que não foi pega no menu de armas (sem serial válido)
    carro     = 'kick',    -- veículo proibido (Rhino, Hydra...)
    carroFalso= 'kick',    -- dentro de veículo criado por cheat (só existe no PC dele)
    jetpack   = 'kick',
    aimbot    = 'kick',    -- pontuação de aimbot passou do limite (AC.aimbot.punir)
    vida      = 'kick',   -- vida ou colete subiu sem nenhum script do servidor dar
    invisivel = 'kick',    -- ficou invisível / trocou de interior sozinho
    speed     = 'kick',    -- correndo rápido demais a pé
    speedCarro= 'kick',    -- veículo rápido demais
    fly       = 'kick',    -- voando a pé, de moto/carro ou em cima de veículo/objeto
    explosao  = 'kick',    -- spam de explosões
    dados     = 'ban',     -- tentou mudar dados protegidos (staff, god, VIP...)
    resource  = 'avisar',  -- parou um resource do servidor no PC dele
    semAC     = 'kick',    -- o anticheat do PC dele parou de responder
}
AC.banTempo = 0            -- segundos (0 = permanente)

-- quem nunca é verificado (além do staff)
AC.isentarDados = {'emEvento', 'strike:br', 'strike:arena', 'strike:portamalas', 'strike:carregado', 'strike:criando'}   -- carregado = no colo de alguém (strike_resgate); criando = tela de criação de personagem (strike_custom_shops)

AC.armas = {               -- id = nome
    [16] = 'Granada', [17] = 'Gás', [18] = 'Molotov',
    [35] = 'RPG', [36] = 'Lança-míssil', [37] = 'Lança-chamas', [38] = 'Minigun',
    [39] = 'Bomba remota', [40] = 'Detonador',
}
AC.carros = {              -- modelo = nome
    [432] = 'Rhino', [520] = 'Hydra', [425] = 'Hunter', [447] = 'Seasparrow',
    [476] = 'Rustler', [592] = 'Andromada', [577] = 'AT-400',
}

AC.speedPe = 24            -- m/s a pé em qualquer situação (pulo, queda...)
AC.speedChao = 11          -- m/s correndo no chão (correr normal do personagem ~7 a 9)
AC.speedChaoSeg = 2        -- segundos seguidos correndo no chão acima do limite pra dar kick
AC.speedPeSeg = 2          -- segundos seguidos acima de AC.speedPe pra dar kick
AC.speedCarro = 500        -- km/h
AC.flySegundos = 1.5       -- segundos no ar sem cair (pulo normal dura menos de 1s)
AC.flyAltura = 2.5         -- metros acima do chão
AC.flySegundosVeiculo = 2  -- voando de moto/carro ou em cima de veículo/objeto voando (pulo de rampa dura menos)

-- ANTI-TELEPORT: pulou de lugar de uma vez sem nenhum script do servidor ter mandado
AC.acoes.teleporte = 'kick'
AC.acoes.carroTrancado = 'kick'   -- apareceu dentro de veículo trancado sem passar pela porta
AC.acoes.objetos = 'kick'         -- objetos do servidor sumiram só no PC dele (atravessa/atira por parede)
-- ANTI BURNING CAR: carro quebrado/pegando fogo na hora por cheat
AC.acoes.quebrarCarro = 'kick'
AC.carroPerdaMax = 300     -- vida perdida de uma vez (o servidor devolve se não teve batida/explosão)
AC.carroBatidaKmh = 60     -- acima disso uma batida pode tirar muita vida de uma vez (abaixo, 300 de uma vez não acontece)
AC.acoes.consertarCarro = 'kick' -- vida do carro subiu sem nenhum script do servidor mandar
AC.acoes.motorForcado = 'kick'   -- carro quebrado (motor cortado) acelerando sozinho
AC.motorSegundos = 2             -- segundos seguidos acelerando quebrado pra dar kick
AC.carroPerdaCliente = 150-- no PC: vida que cai sem nenhum dano de verdade (tiro, batida, fogo)
AC.objetosMinimo = 3             -- quantos objetos sumidos de uma vez (2 checagens seguidas) pra dar kick
AC.teleporteDist = 25      -- metros além do que a velocidade explica, num quadro só
AC.explosoes = 10          -- explosões em 5s

-- ANTI-SILENT AIM: o tiro acerta alguém que não estava na mira
AC.acoes.silent = 'kick'
AC.acoes.silentMira = 'ban'   -- bala fora da mira indo no osso (silent2): 4 de 4 = ban
AC.silent = {
    grausDano = 20,        -- deu dano em alguém a mais de 20° de onde a mira apontava
    grausForte = 35,       -- acima disso já pune no 1º sinal
    costas = 110,          -- (servidor) acertou alguém que estava atrás de você (mais de 110° do lado que você olha)
    direcao = 40,          -- (servidor) a bala que acertou foi mais de 40° pro lado de onde você está virado
    saidaMax = 4,          -- (servidor) a bala saiu a mais de 4 m da sua arma (bala mágica)
    -- puxão da mira (silent que leva a mira até o alvo só na hora do tiro)
    puxaoErro = 1.2,       -- no tiro a mira estava a menos disso do alvo (em cima)
    puxaoAntes = 8,        -- ...e 120 ms antes estava a mais disso (longe)
    puxaoGiro = 8,         -- ...e girou mais que isso nesse tempo            -> vale 0,7 sinal (3 = kick)
    voltaMs = 180,         -- depois do tiro a mira voltou sozinha pra onde estava -> vale 2 sinais (kick)
    giroMax = 4000,        -- girou mais rápido que isso (°/s) e parou em cima    -> vale 2 sinais (kick)
    -- alcance e acertos de longe
    alcanceFolga = 1.15,   -- acertou além do alcance da arma (+15% de folga)    -> vale 2 sinais (kick)
    longeDist = 50,        -- acertos na cabeça/peito a mais de 50 m...
    longeAcertos = 6,      -- ...6 deles...
    longeJanela = 10000,   -- ...em 10 s                                         -> vale 2 sinais (kick)
    sinais = 2,            -- sinais pra punir...
    janela = 15000,        -- ...dentro desse tempo (ms)
}

-- ANTI-SILENT v2 (silent_c.lua / silent_s.lua): confere cada acerto no PC do atirador, da vítima e de quem está vendo
AC.silent2 = {
    armas = {22, 23, 24, 28, 29, 30, 31, 32},   -- pistolas, SMGs, AK e M4 (escopeta e rifle de mira ficam de fora)
    -- medido no teste com o SobFoX (02/12): o silent manda a bala no centro dos ossos 3 (tórax), 6 e 7 (cabeça),
    -- a 0 a 1,9 cm do centro. Tiro normal passa longe do centro desses ossos (6 a 30 cm).
    ossos = {8, 7, 6, 5, 4, 3},   -- cabeça (3 pontos), pescoço, peito, tórax: onde o silent mira
    linha = 0.015,         -- a linha da bala passou a menos de 1,5 cm do centro do osso = acerto "perfeito"
    janelaAcertos = 12,    -- olha os últimos 12 acertos...
    janelaTempo = 120000,  -- ...dos últimos 2 minutos
    minAcertos = 10,       -- a partir de 10 acertos medidos
    precisos = 8,          -- 8 "perfeitos" de até 12 = silent (jogador de verdade: ~1 em 15; chance de errar < 1 em 10 milhões)
    distMin = 6,           -- acertos a menos de 6 m não contam
    alvoVelMin = 2.0,      -- só conta acerto em alvo se movendo a 2 m/s ou mais (andando já passa disso).
                           -- Alvo parado + mira firme faz qualquer um acertar "perfeito" (teste de 02/12 sem cheat).
    -- BALA FORA DA MIRA (teste de 02/12): sem cheat a bala cai exatamente na mira da tela (0,0°).
    -- Com o silent do SobFoX ela vai pro centro de um osso a 0,2° até 8° da mira. Funciona até com alvo parado.
    mira = 0.3,            -- acertou a 0,3° ou mais da mira...
    miraOsso = 0.025,      -- ...e a menos de 2,5 cm do centro de qualquer osso = tiro suspeito
    miraForte = 3,         -- ou acertou a 3° ou mais da mira (em qualquer ponto) = tiro suspeito
    miraPrecisa = 4,       -- 4 tiros suspeitos...
    miraTempo = 120000,    -- ...dentro de 2 minutos = BAN (AC.acoes.silentMira). A contagem só cai quando um tiro passa de 2 min.
    paredes = 3,           -- 3 acertos através de parede...
    janelaParede = 20000,  -- ...em 20 s (no PC do próprio atirador) = silent
    saidaMax = 3.5,        -- testemunha: a bala saiu a mais de 3,5 m da arma
    desvio = 30,           -- testemunha: a bala foi mais de 30° pro lado de onde a arma aponta...
    desvioDist = 10,       -- ...num alvo a 10 m ou mais
    janelaProvas = 60000,  -- provas de testemunhas valem por 60 s
    raioTestemunha = 120,  -- testemunha precisa estar a até 120 m do atirador
    maxPorSegundo = 12,    -- limite de relatos por PC
    medir = true,          -- grava cada acerto no log ([SILENT2]) pra conferir os números
    punirStaff = true,     -- true durante os testes (staff também é verificado por este módulo)
}

-- ANTI-AIMBOT: cada coisa suspeita soma pontos; os pontos caem com o tempo (1 por minuto)
AC.aimbot = {
    avisar = 3,            -- pontos pra avisar o staff (com print)
    punir = 7,             -- pontos pra aplicar AC.acoes.aimbot
    silentGraus = 12,      -- tiro acertou alguém fora da mira por mais que isso (silent aim)   -> +3
    snapGraus = 55,        -- mira girou mais que isso em 0,1s e acertou a cabeça (snap)       -> +1
    medir = true,          -- grava no log os números da mira 2x por segundo, MAS continua punindo (desligar depois: false)
    calibrar = false,     -- true = só grava os números de cada mirada no log (e NÃO pune), pra recalibrar
    copiaKick = 80,        -- KICK NA HORA se nos últimos 0,5s a mira copiar a cabeça em 80%+ ...
    erroKick = 0.3,        -- ...ou ficar com erro médio abaixo de 0,3° (avaliado a cada quadro, reage em < 1s)
    grausErro = 12,        -- o critério de ERRO baixo só vale com a cabeça cruzando a tela a 12°/s+ (devagar qualquer um acerta)
    copia = 70,          -- janela "robô" se a mira copiar o movimento da cabeça em 70%+ (humano: no máx 60%)
    erroRobo = 0.4,        -- ...ou se o erro médio até a cabeça ficar abaixo de 0,4° (humano: no mín 0,56°)
    -- perseguição perfeita: a mira copia o movimento da cabeça do alvo quadro a quadro (robô).
    -- Avalia em janelas de 0,8s: 1 janela "robô" avisa o staff; 3 seguidas (~2,4s) punem na hora.
    -- Mirar na cabeça normalmente NÃO conta: a mão humana treme, atrasa e corrige.
    headshot = 0.65,       -- mais de 65% dos acertos na cabeça (mín. de acertos abaixo)       -> +2
    minAcertos = 20,
    precisao = 0.9,        -- acertou mais de 90% dos tiros (mín. de tiros abaixo)              -> +2
    minTiros = 40,
}

-- dados que só o servidor pode mudar
AC.dadosProtegidos = {
    'strike:staff', 'strike:god', 'strike:mute', 'strike:protegido', 'strike:fxOwned', 'ac:trancado',
    'strike:sequencia', 'strike:som', 'strike:portamalas', 'strike:horas', 'strike:pedh',
    'emEvento', 'strike:br', 'strike:arena', 'arena:lado', 'ac:armas', 'strike:seringas', 'strike:carregado', 'strike:carregando',
    'strike:temRadio', 'radio_frequence', 'radio_off', 'strike:criando',
}

-- dados que o cliente também não pode mudar, mas aqui só DESFAZ e avisa o Dono (sem ban):
-- dinheiro, ID, nível, VIP, família e as marcas de staff que outros sistemas usam pra liberar coisas
AC.dadosTravados = {
    'Cash', 'ID', 'Exp', 'Level', 'VIP', 'strike:vip', 'strike:vipOverride', 'Mbs',
    'familia.id', 'familia.nome', 'familia.tag', 'familia.cargo',
    'onProt', 'MeloSCR:Fly', 'enegery.byPass', 'caio.wallHack', 'GB>>FakeID', 'GB>>FakeNAME',
    'strike:logged', 'AC >> isLogged', 'mainUser', 'Owner', 'responsableDeath', 'joinTime',
    'strike:refcode', 'strike:refcount', 'strike:refUsed', 'strike:ovniLiberado',
}

-- armas que não precisam de serial (soco e paraquedas)
AC.armasLivres = {[0] = true, [46] = true}

-- (a trava de serial das contas de staff fica no topo do server.lua, pra não ir pro PC dos jogadores)

-- resources que NÃO liberam vida/colete/invisível quando usados em quem não é staff
-- (o F7 funciona como um menu de cheat pra quem é jogador normal)
AC.naoConfiar = {strike_admin = true}

AC.prints = true          -- tirar print da tela do suspeito e mostrar pro staff
