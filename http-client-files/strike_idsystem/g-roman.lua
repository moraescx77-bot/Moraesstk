reservedids = {}
for i = 4, 1000 do
    reservedids[i] = true
end

system = {

    ['language'] = "pt-BR", -- Linguagem principal do sistema.

    ['style'] = {247, 43, 43}, -- Cor principal do seu servidor.

    ['attributes'] = {

        set_id = {

            command = "setid", -- Comando para setar ID em algum(a) jogador(a).

            permissions = {"Console", "Admin"} -- Permissões para setar ID em algum(a) jogador(a).

        },

        last_login = {

            command = "lastlogin", -- Comando para ver há ultima vez que um ID entrou no servidor.

            permissions = {"Console", "Admin", 'Admin +'} -- Permissões para ver há ultima vez que um ID entrou no servidor.

        },

        reserved = reservedids,

        shop = { -- IDs que irão estar para venda na loja de ID.

            use = false, -- Opção para usar ou não o sistema de comprar ID.

            open = "f6", -- Bind para abrir / fechar o painel de comprar ID.

            price = "C$", -- Tipo de preço que irá aparecer antes do valor do ID.

            add_id = {

                command = "addid", -- Comando para adicionar um novo ID no SHOP.

                permissions = {"Console", "Admin"}, -- Permissões para adicionar um novo ID no SHOP. 

                only_reserved = true -- Apenas IDs reservados (true para sim e false para não).

            },

            rem_id = {

                command = "remid", -- Comando para remover um ID do SHOP.

                permissions = {"Console", "Admin"} -- Permissoes para remover um ID do SHOP.

            }

        }

    }

};

language = {

    ['pt-BR'] = {

        ['panel'] = {

            ['buy'] = "ADQUIRIR",

            ['title'] = "Loja de IDs",

            ['no id to buy'] = "Opsss! :(\n\nNão estamos com IDs\npara vendas no momento!"

        },

        ['messages'] = {

            ['this id seted'] = "Você setou um ID para o(a) ${name}.",

            ['received new id'] = "O seu ID foi alterado para: ${newID}.",

            ['not inserted id'] = "Você não inseriu o ID!",

            ['no has permission'] = "Você não possui permissão suficiente!",

            ['player not searched'] = "O(A) jogador(a) não foi encontrado(a).",

            ['the id is already in use'] = "O ID inserido já está sendo utilizado por outro jogador.",

            -- SHOP ID

            ['this id added'] = "O ID foi inserido na loja!",

            ['no selected id'] = "Você não selecionou nenhum ID!",

            ['this id deleted'] = "O ID foi removido na loja!",

            ['not inserted price'] = "Você não inseriu o Preço!",

            ['player no has cash'] = "Você não possui CASH suficiente para comprar esse ID!",

            ['purchased player id'] = "Você comprou um novo ID!",

            ['this is id not added'] = "O ID foi não foi inserido na loja!",

            ['this id already added'] = "O ID inserido já está na loja!",

            ['this is id not reserved'] = "O ID inserido não está reservado!",

            -- CHAT MESSAGE

            ['id command'] = "#FFFFFFO(A) jogador(a) se chama #FFFF66${name}#FFFFFF.",

            ['last login'] = "--=[ #FFFF00ÚLTIMO LOGIN #FFFFFF]=--\n\n#DCDCDC- O(A) #FFFF00${name} #DCDCDCentrou pela última vez em:\n- #FFFF00${date}\n#DCDCDC- #FFFF00${hour}\n\n#FFFFFF--=[ #FFFF00ÚLTIMO LOGIN #FFFFFF]=--\n"

        }

    }

};

others = {

    ['managerHud'] = function(element, state)

        return -- triggerEvent("interface", element, state);

    end,

    ['getInvicibleMode'] = function(element)

        if (getElementAlpha(element) == 0) then

            return true;

        end

        return false;

    end,

    ['getStaffMode'] = function(element)

        if (getElementData(element, "onProt")) then

            return true;

        end

        return false;

    end,

    ['getVipMode'] = function(element)

        local id = getElementData(element, 'ID') or -99

        if id == 0 then
            return '#70d6ffI#5ac8ffm#45baffS#30acffa#1b9effn#068fffto#007be8s#FFFFFF';
        end

        -- STRIKE: tag do VIP de verdade ('strike:vipTag' vem do strike_vipadmin: 1 Plus ... 5 Diamond)
        local tier = tonumber(getElementData(element, 'strike:vipTag')) or 0
        if tier == 1 then return '#FFFFFFVIP PLUS' end
        if tier == 2 then return '#6EE182VIP PREMIUM#FFFFFF' end
        if tier == 3 then return '#FFC428VIP GOLD#FFFFFF' end
        if tier == 4 then return '#AAACB9VIP BLACK#FFFFFF' end
        if tier >= 5 then
            -- degradê azul -> roxo letra por letra
            local t, n, out = 'VIP DIAMOND', 11, ''
            for i = 1, n do
                local k = (i - 1) / (n - 1)
                out = out .. string.format('#%02X%02X%02X', math.floor(90 + 140 * k), math.floor(190 - 70 * k), 255) .. t:sub(i, i)
            end
            return out .. '#FFFFFF'
        end

        if getAccountData(getPlayerAccount(element), "Tag:Patrocinador") then
            return '#c206c2Patrocinador#FFFFFF';
        end

        return false;

    end,

    -- BUY ID

    ['getPlayerCash'] = function(element)

        return getElementData(element, "Cash") or false;

    end,

    ['takePlayerCash'] = function(element, amount)

        return setElementData(element, "Cash", (others.getPlayerCash(element) - amount));

    end

};

notify = {

    ['success'] = "success",

    ['warning'] = "warning",

    ['error'] = "error",

    ['info'] = "info"

};

geral = {

    ['sNotify'] = function(element, message, type)

        return exports['strike_infobox']:addBox(element, message, notify[type]);

    end,

    ['cNotify'] = function(element, message, type)

        return exports['strike_infobox']:addBox(message, notify[type]);

    end

};

function getSystemLanguage(type, index)

    return language[system.language][type][index];

end
