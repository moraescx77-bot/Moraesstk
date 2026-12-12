config = {



    key = {

        fome = 'hunger',

        sede = 'sede',

        fuel = 'veh:fuel',

        sono = "AirNew:Sono"

    },



  -- cargos (iguais ao painel F7): Helper < MOD < Admin < Coordenador < Diretor < Console (CEO / Fundador)
  acl = {
    ['noclip'] = {'Helper', 'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['teleport'] = {'Helper', 'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['pull'] = {'Helper', 'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['holdelement'] = {'Helper', 'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['pro'] = {'Helper', 'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['destroy'] = {'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['destroyprox'] = {'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['kick'] = {'MOD', 'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['heart'] = {'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['armor'] = {'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['repair'] = {'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['fixprox'] = {'Admin', 'Coordenador', 'Diretor', 'Console'},
    ['travar'] = {'Coordenador', 'Diretor', 'Console'},
    ['cv'] = {'Coordenador', 'Diretor', 'Console'},
    ['skin'] = {'Coordenador', 'Diretor', 'Console'},
    ['gv'] = {'Coordenador', 'Diretor', 'Console'},
    ['blindar'] = {'Coordenador', 'Diretor', 'Console'},
    ['fuel'] = {'Coordenador', 'Diretor', 'Console'},
    ['setfome'] = {'Diretor', 'Console'},
    ['setsono'] = {'Diretor', 'Console'},
},
    commands = {
        ['teleport'] = 'tp', -- Dar tp (argumentos: ID)
        ['pull'] = 'puxar', -- Puxar jogador (argumentos: ID)
        ['repair'] = 'fix', -- Concertar vehicle (argumentos: ID (caso não insira, repara o seu veículo.))
        ['blindar'] = 'blindar',-- Blinde um veículo
        ['skin'] = 'ss', -- Setar skin (argumentos: ID, Model (caso não insira model, o argumento id virará uma model e será setada em você.))
        ['destroy'] = 'dv', -- Destruir veículo (argumentos: ID (caso não insira, destruirá o seu veículo.))
        ['destroyprox'] = 'dvproximo', -- Destruir veículo proximo
        ['fixprox'] = 'fixproximo', -- Destruir veículo proximo
        ['setfome'] = 'setfome', -- Setar fome / colete (argumentos: ID (caso não insira, será o seu.))
        ['setsono'] = 'setsono', -- Setar sono (argumentos: ID (caso não insira, será o seu.))
        ['heart'] = 'setvida', -- Setar vida (argumentos: ID (caso não insira, será o seu.))
        ['armor'] = 'setcolete', -- Setar colete (argumentos: ID (caso não insira, será o seu.))
        ['fuel'] = 'setgas', -- Setar gasolina (argumentos: ID (caso não insira, será o seu.))
        ['kick'] = 'expulsar', -- Expulsar jogador (argumentos: ID)
        ['gv'] = 'gv', -- Grudar veículo
        ['travar'] = 'travar', -- travar/destravar player (argumentos: ID)
        ['holdelement'] = 'segurar', -- Agarra o jogador (argumentos: ID)
        ['noclip'] = 'nc', -- Noclip
        ['pro'] = 'staff', -- inicia modo staff
        ['cv'] = 'cv' -- Cria um carro
    },

    wings = {
        ["Support"] = {6,22},
        ["Support"] = {5,21},
        ["Support"] = {4,1},
        ["Support"] = {3,11},
        ["Support"] = {2,12},
        ["Support"] = {1,5},
    },



    notify = function (src, player, message, type)

        if src == 'client' then -- Coloque aqui o exports client-side

            exports.strike_infobox:addBox(message, type)

        elseif src == 'server' then -- Coloque aqui o exports server-side

            exports.strike_infobox:addBox(player, message, type)

        end

    end



}