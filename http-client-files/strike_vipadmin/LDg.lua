---[[
    --» sᴄʀɪᴘᴛ ғᴇɪᴛᴏ ᴘᴏʀ » Pedrooooo#1554
--]]

config = {  

    time_ativacao = 10; -- segundos de ativacao na tela

    vips = {
        { name = 'VIP Plus', group = 'Maça' },
        { name = 'VIP Premium', group = 'Banana' },
        { name = 'VIP Gold', group = 'Strike' },
        { name = 'VIP Black', group = 'Goiabão' },
        { name = 'VIP Diamond', group = 'Patrocinador' },
    },

    notify = function (srctype, player, message, type)
        if (srctype == 'server') then
            exports['strike_infobox']:addBox(player, message, type)
        else
            exports['strike_infobox']:addBox(message, type)
        end
    end,

}


dateVIP = {

    -- salary = salário a cada 20 min online (paga só o do maior VIP que o jogador tem)
    ['VIP Plus'] = {
        money = 50000, -- Dinheiro para receber na ativação
        salary = 5000,
        cargo_discord = '1287977300561887315', -- ID do cargo no discord
        vehicles = {585}, -- ID's dos veículos VIP
        itensGive = {
        },
    },

    ['VIP Premium'] = {
        money = 60000,
        salary = 15000,
        cargo_discord = '1287977112573317171',
        vehicles = {585},
        itensGive = {
            -- weapons
            -- jbl
        },
    },

    ['VIP Gold'] = {
        money = 70000,
        salary = 30000,
        cargo_discord = '1287976670124445706',
        vehicles = {585, 516, 411, 586},
        itensGive = {
            -- jbl
            {77, 1},
        },
    },

    ['VIP Black'] = {
        money = 80000,
        salary = 50000,
        cargo_discord = '1287976556534169712',
        vehicles = {585, 516, 411, 586, 405, 471},
        itensGive = {
            
            -- weapons
            {5, 10},
            {8, 10},
            {13, 3000},
            {15, 3000},
            -- jbl
            {77, 1},
            -- telefone personalizado
            {112, 1},
        },
    },
    
    ['VIP Diamond'] = {
        money = 100000,
        salary = 80000,
        cargo_discord = '1334896003941142580',
        vehicles = {585, 516, 411, 586, 405, 471},
        tempVehicles = {
            [547] = 60,
            [456] = 60
        },
        tagPerso = true,
        storeSystem = {
            {"GoWhite Cam. Fem.", {type = "clothes", clotheType = "shirt", clothe = "f_tshirt_5_22"}},
            {"GoWhite Cam. Masc.", {type = "clothes", clotheType = "shirt", clothe = "m_tshirt_1_93"}},
            {"GoWhite Cal. Masc.", {type = "clothes", clotheType = "legs", clothe = "m_pants_6_15"}},
            {"GoWhite Cal. Fem.", {type = "clothes", clotheType = "legs", clothe = "f_pants_6_09"}},
            {"G36C GoWhite", {type = "weapon-skin", id = 79}},
            {"Parafal GoWhite", {type = "weapon-skin", id = 80}},

            {"Parafal Patrocinador", {type = "weapon-skin", id = 82}},
            {"G36C Patrocinador", {type = "weapon-skin", id = 81}},
            {"Cam. Fem. Patrocinador", {type = "clothes", clotheType = "shirt", clothe = "f_tshirt_5_28"}},
            {"Cam. Masc. Patrocinador", {type = "clothes", clotheType = "shirt", clothe = "m_tshirt_1_102"}},
            --exports['strike_storeSystem']:insertItem(receiver, "Cam. Fem. Natal",  { type = 'clothes', clotheType = "shirt", clothe = "f_tshirt_5_19" })
        },
        itensGive = {

            -- weapons
            {5, 15},
            {8, 15},
            {9, 15},

            {13, 3000},
            {15, 3000},
            {16, 3000},

            -- jbl
            {77, 1},
            -- telefone personalizado
            {112, 2},
        },
    },

    ['VIP Natal'] = {
        money = 500000,
        salary = 7500,
        cargo_discord = '1320992005244977193',
        vehicles = {585, 516, 411, 586},
        itensGive = {
            -- weapons
            {5, 15},
            {8, 15},
            {13, 3000},
            {15, 3000},
            -- jbl
            {77, 1},
            -- placa
            {113, 4},
            -- troca de nome
            {114, 1},
            -- redefinição de personagem
            {115, 1},
        
        },
    },

    ['VIP Staff'] = {
        money = 250000,
        salary = 6000,
        cargo_discord = '1413244515078242345',
        vehicles = {585, 516, 411, 586},
        itensGive = {},
    },

    ['VIP Policial'] = {
        money = 250000,
        salary = 10000,
        cargo_discord = '1413244941060145302',
        vehicles = {585, 516},
        police_vehicles = {470},
        itensGive = {
            -- weapons
            {5, 10},
            {8, 10},
            {13, 2000},
            {15, 2000},
            -- jbl
            {77, 1},
            -- placa
            {113, 2},
            -- troca de nome
            {114, 1},
            -- redefinição de personagem
            {115, 1},
   
        },
    },


}

others = {

    ['getPlayerID'] = function (id)
        local id = tonumber(id)
        for _, player in ipairs(getElementsByType('player')) do
            if (getElementData(player, 'ID') or -99) == id then
                return player
            end
        end
        return false
    end,

    ['ativarVIP'] = function (element, account, vip)
        local date = dateVIP[vip]
        givePlayerMoney(element, date.money, "ativação de vip")

        -- sistemas de RP do Goiaba (carros da concessionária, viaturas, inventário, itens da loja antiga e cargos no Discord deles)
        -- foram removidos: aqui fica só a tag de patrocinador
        if date.tagPerso then
            setAccountData(getPlayerAccount(element), "Tag:Patrocinador", true)
        end
    end,

    ['removerVIP'] = function (account, vip)
        -- (antes tirava o cargo do VIP no Discord do Goiaba)
    end,

}

function math.round(num, decimals)
    decimals = math.pow(10, decimals or 0)
    num = num * decimals
    if num >= 0 then num = math.floor(num + 0.5) else num = math.ceil(num - 0.5) end
    return num / decimals
end