--[[

    --» --sᴘᴛ ғᴇɪᴛᴏ ᴘᴏʀ » Pedro Developer

--]]



config = {   

    notify = function(player, text, type)
        exports['strike_infobox']:addBox(player, text, type)
    end;

    staffElementData = 'onProt'; -- // elementData que os staffs precisam estar
    command = 'suporte'; -- // comando para abrir o chamado staff
    command2 = 'avaliacoes'; -- // comando para abrir o rank staff
    callDelayTime = 5; -- // Tempo para o jogador conseguir chamar um chamado novamente
    feedbackDistance = 10;  -- // Distância que um jogador precisa ficar longe do staff após o atendimento
}