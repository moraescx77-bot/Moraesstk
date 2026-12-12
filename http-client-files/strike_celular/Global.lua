config = {

    tecla = {'k', 'down'}, -- // Tecla and State. (STRIKE: era F1, que abre o Arsenal)
    wallpapers = 4, -- // Quantidade máxima de wallpapers.

    -- STRIKE: avisos pelo strike_infobox (o mesmo do resto do servidor)
    notify_server = function (player, message, type)
        if not pcall(function() exports['strike_infobox']:addBox(player, message, type) end) then outputChatBox(message, player) end
    end,

    notify_client = function (message, type)
		if not pcall(function() exports['strike_infobox']:addBox(message, type) end) then outputChatBox(message) end
    end,

    blipLocID = 41, -- // Id do blip de localização.
    tempoLoc = 60000, -- // Tempo que a localização ficara no mapa.
    maxContatos = 10, -- // Máximo de contatos permitido por conta.

    planos = {
        [1] = {50, 100}, -- // crédito que iria receber, preço 
        [2] = {100, 150}, 
        [3] = {200, 250 }
    },

    convertNumber = function (number)
        local money = number
        for i = 1, tostring(money):len()/3 do
            money = string.gsub(money, "^(-?%d+)(%d%d%d)", "%1.%2")
        end
        return money
    end
}

function getPlayerFromID (id)
	for _, player in ipairs(getElementsByType('player')) do
		if getElementData(player, 'ID') and (getElementData(player, 'ID') == id) then
			return player
		end
	end
	return false
end