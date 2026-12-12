config = {

    range = 30, -- distance para informar
 
    notify = function (src, player, message, type)
        if src == 'client' then -- Coloque aqui o exports client-side
            exports.strike_infobox:addBox(message, type)
        elseif src == 'server' then -- Coloque aqui o exports server-side
            exports.strike_infobox:addBox(player, message, type)
        end
    end

}