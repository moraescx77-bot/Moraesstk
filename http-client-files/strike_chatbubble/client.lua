-- Balão do chat local em cima da cabeça (o mesmo do Goiaba).
-- O strike_chatbox manda o evento 'onChatIncome' (source = quem falou) só pra quem está perto.
local messages = {}

local timeVisible = 8500
local distanceVisible = 15

-- (o arquivo font.ttf não existe: usa a fonte do strike_fonts direto, sem o aviso de erro)
font = exports['strike_fonts']:useFont('sf:medium', 10)

addEventHandler("onClientResourceStart", root, function(res)
    if getResourceName(res) == "strike_fonts" then
        font = exports['strike_fonts']:useFont('sf:medium', 10)
    end
end)

function addBubble(text, player, tick)
	if not messages[player] then messages[player] = {} end
	local lista = messages[player]
	lista[#lista + 1] = {text = text, tick = tick, alpha = 0, width = dxGetTextWidth(text:gsub("#%x%x%x%x%x%x", ""), 1, font)}
	if #lista > 3 then table.remove(lista, 1) end
end

addEvent("onChatIncome", true)
addEventHandler("onChatIncome", root, function(message)
	-- a sua própria mensagem não aparece na sua cabeça (só os outros jogadores veem)
	if type(message) == "string" and isElement(source) and source ~= localPlayer then
		addBubble(message, source, getTickCount())
	end
end)

addEventHandler("onClientRender", root, function()
	if not next(messages) then return end
	local tick = getTickCount()
	local x, y, z = getElementPosition(localPlayer)

	for player, lista in pairs(messages) do
		if not isElement(player) or #lista == 0 then
			messages[player] = nil
		else
			-- distância e parede: uma conta só por jogador
			local px, py, pz = getElementPosition(player)
			local sx, sy
			if getDistanceBetweenPoints3D(x, y, z, px, py, pz) < distanceVisible and isLineOfSightClear(x, y, z, px, py, pz, true, not isPedInVehicle(player), false, false) then
				local bx, by, bz = getPedBonePosition(player, 3)
				sx, sy = getScreenFromWorldPosition(bx, by, bz + 0.65)
			end
			for i = #lista, 1, -1 do
				local v = lista[i]
				if tick - v.tick < timeVisible then
					v.alpha = v.alpha < 200 and v.alpha + 5 or v.alpha
				else
					v.alpha = v.alpha > 0 and v.alpha - 5 or v.alpha
				end
				if v.alpha < 10 and tick - v.tick >= timeVisible then
					table.remove(lista, i)
				elseif sx and sy then
					local yPos = sy - 40 - (22 * (i - 1))
					dxDrawRectangle(sx - v.width / 2 - 8, yPos - 16, v.width + 16, 20, tocolor(0, 0, 0, v.alpha * 0.5))
					dxDrawText(v.text, sx - v.width / 2, yPos - 14, sx + v.width / 2 + 8, yPos + 6, tocolor(255, 255, 255, math.min(255, v.alpha + 50)), 1, font, "left", "top", false, false, false, true)
				end
			end
		end
	end
end)
