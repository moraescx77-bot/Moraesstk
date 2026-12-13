--local ammoRifle = getPedTotalAmmo ( k, 5 )

local sim = "sim"
local jugadores = {}
local lplayer = getLocalPlayer()
local info = {}
local sx,sy = guiGetScreenSize()

function crearArma(jug,arma)
	local model = obtenerObjeto(arma)
	local slot = getSlotFromWeapon(arma)
	jugadores[jug][slot] = createObject(model,0,0,0)
	setElementCollisionsEnabled(jugadores[jug][slot],false)
	-- Strike: mesma skin da arma (strike_weaponfx)
	local fx = getResourceFromName('strike_weaponfx')
	if fx and getResourceState(fx) == 'running' then pcall(function() exports.strike_weaponfx:vestirObjeto(jugadores[jug][slot], jug) end) end
end

function destruirArma(jug,slot)
	destroyElement(jugadores[jug][slot])
	jugadores[jug][slot] = nil
end

addEventHandler("onClientResourceStart",getResourceRootElement(),function()
	for k,v in ipairs(getElementsByType("player",root,true)) do
		jugadores[v] = {}
		info[v] = {true,isPedInVehicle(v)}
	end
end,false)

addEventHandler("onClientPlayerQuit",root,function()
	if jugadores[source] and source ~= lplayer then
		for k,v in pairs(jugadores[source]) do
			destroyElement(v)
		end
		jugadores[source] = nil
		info[source] = nil
	end
end)

addEventHandler("onClientElementStreamIn",root,function()
	if getElementType(source) == "player" and source ~= lplayer then
		jugadores[source] = {}
		info[source] = {true,isPedInVehicle(source)}
	end
end)

addEventHandler("onClientElementStreamOut",root,function()
	if jugadores[source] and source ~= lplayer then
		for k,v in pairs(jugadores[source]) do
			destroyElement(v)
		end
		jugadores[source] = nil
		info[source] = nil
	end
end)


function nascer()
	if jugadores[source] then
		info[source][1] = true
	end
end
addEventHandler("onClientPlayerSpawn",root, nascer)

function sumirArma()
	if jugadores[source] then
		for k,v in pairs(jugadores[source]) do
			destruirArma(source,k)
		end
		info[source][1] = false
	end
end
addEventHandler("onClientPlayerWasted",root, sumirArma)

-- Strike: so manda pro servidor quando muda (antes mandava a cada frame) e usa "sim" de verdade
local sim = "sim"
local function marcar(chave, valor)
	if getElementData(localPlayer, chave) ~= valor then
		setElementData(localPlayer, chave, valor)
	end
end
function sumirArma2()
	local ammoRifle = getPedTotalAmmo(localPlayer, 5)
	local ammoSniper = getPedTotalAmmo(localPlayer, 6)
	local armaa = getPedWeapon(localPlayer, 5)
	local armaaSniper = getPedWeapon(localPlayer, 6)
	marcar("Arma", (ammoRifle >= 1 and (armaa == 30 or armaa == 31)) and sim or false)
	marcar("ArmaSniper", (ammoSniper >= 1 and armaaSniper == 34) and sim or false)
end
addEventHandler("onClientPreRender",root, sumirArma2)

function sumirArma3()
	if jugadores[source] then
		for k,v in pairs(jugadores[source]) do
			destruirArma(source,k)
		end
	end
end
addEventHandler("onClientPlayerVehicleEnter",root, sumirArma3)
addEventHandler("onClientPlayerDamage",root, sumirArma3)
addEventHandler("onClientPlayerChangeNick",root, sumirArma3)
addEventHandler("onClientPlayerVoiceStop",root, sumirArma3)
addEventHandler("onClientPlayerPickupHit",root, sumirArma3)

addEventHandler("onClientPlayerVehicleEnter",root,function()
	if jugadores[source] then
		for k,v in pairs(jugadores[source]) do
			destruirArma(source,k)
		end
		info[source][2] = true
	end
end)


addEventHandler("onClientPlayerVehicleExit",root,function()
	if jugadores[source] then
		info[source][2] = false
	end
end)

addEventHandler("onClientPreRender",root,function()
	for k,v in pairs(jugadores) do
		local x,y,z = getPedBonePosition(k,3)
		local rot = math.rad(90-getPedRotation(k))
		local i = 15
		local wep = getPedWeaponSlot(k)
		local ox,oy = math.cos(rot+2.4)*0.22,-math.sin(rot+2.4)*0.22
		local alpha = getElementAlpha(k)
		-- Strike: em atendimento (modo staff) a skin muda e a arma ficava boiando fora do corpo: nao mostra
		local emStaff = getElementData(k, "onProt") or getElementData(k, "MeloSCR:Fly")   -- fly da staff tambem (a arma ficava boiando atras)
		-- Strike: cada jogador escolhe no F4 (Interface > Arma no corpo): peito, costas ou remover
		local pos = getElementData(k, "armaPos")
		if pos == "off" then emStaff = true end   -- mesmo efeito: some e nao cria
		for q,w in pairs(v) do
			if q == wep or emStaff then
				destruirArma(k,q)
			elseif pos == "costas" then
				setElementDimension(w, getElementDimension(k))
				setElementInterior(w, getElementInterior(k))
				setElementAlpha(w,alpha)   -- posição vem do osso (onClientPedsProcessed, lá embaixo)
			else
				setElementDimension(w, getElementDimension(k))
				setElementInterior(w, getElementInterior(k))
				setElementRotation(w,0,70,getPedRotation(k)+90)
				setElementAlpha(w,alpha)
				if q==2 then
					
				elseif q==4 then
					
				else
					setElementPosition(w,x+ox,y+oy,z+0.1)
					setElementRotation(w,5,58,getPedRotation(k))
					i=i+15
				end
			end
		end
		local armado = getElementData( k, "Arma" )
		local armadoSniper = getElementData( k, "ArmaSniper" )
		if info[k][1] and not info[k][2] and not emStaff and armado == sim then
			for i=1,7 do
				local arma = getPedWeapon(k,i)
				if i~=wep and arma>0 and not jugadores[k][i] then
				if arma == 30 or arma == 31 then
					crearArma(k,arma)
				end
				end
			end
		end
		if info[k][1] and not info[k][2] and not emStaff and armadoSniper == sim then
			for i=1,7 do
				local arma = getPedWeapon(k,i)
				if i~=wep and arma>0 and not jugadores[k][i] then
				if arma == 34 then
					crearArma(k,arma)
				end
				end
			end
		end
	end
end)

function obtenerObjeto(arma)
	local m
	if arma > 1 and arma < 9 then
		m = 331 + arma
	elseif arma == 9 then
		m = 341
	elseif arma == 15 then
		m = 326
	elseif (arma > 21 and arma < 30) or (arma > 32 and arma < 39) or (arma > 40 and arma < 44) then
		m = 324 + arma
	elseif arma > 29 and arma < 32 then
		m = 325 + arma
	elseif arma == 32 then
		m = 372
	end
	return m
end

-- Strike: arma nas COSTAS presa no osso da coluna (segue a animação, sem atraso)
-- posição/rotação relativas ao osso 4 (parte de cima do tronco), ajustadas pelo dono no jogo
COSTAS_OSSO = 4   -- parte de cima do tronco: acompanha quando corre/inclina
COSTAS_AJ = {px = -0.15, py = -0.055, pz = -0.1, rx = 180, ry = 160, rz = -15}
local function matRot(rx, ry, rz)
	rx, ry, rz = math.rad(rx), math.rad(ry), math.rad(rz)
	local cx, sx, cy, sy, cz, sz = math.cos(rx), math.sin(rx), math.cos(ry), math.sin(ry), math.cos(rz), math.sin(rz)
	-- mesma ordem do MTA (ZXY)
	return {
		{cz * cy - sz * sx * sy, cy * sz + cz * sx * sy, -cx * sy},
		{-cx * sz, cz * cx, sx},
		{cz * sy + cy * sz * sx, sz * sy - cz * cy * sx, cx * cy},
	}
end
local function posNoOsso(m, a)
	local r = matRot(a.rx, a.ry, a.rz)
	local out = {}
	for i = 1, 3 do
		out[i] = {}
		for j = 1, 3 do
			out[i][j] = r[i][1] * m[1][j] + r[i][2] * m[2][j] + r[i][3] * m[3][j]
		end
		out[i][4] = 0
	end
	out[4] = {
		m[4][1] + a.px * m[1][1] + a.py * m[2][1] + a.pz * m[3][1],
		m[4][2] + a.px * m[1][2] + a.py * m[2][2] + a.pz * m[3][2],
		m[4][3] + a.px * m[1][3] + a.py * m[2][3] + a.pz * m[3][3],
		1,
	}
	return out
end
addEventHandler("onClientPedsProcessed", root, function()
	for k, v in pairs(jugadores) do
		if isElement(k) and isElementStreamedIn(k) and getElementData(k, "armaPos") == "costas" then
			local m = getElementBoneMatrix(k, COSTAS_OSSO)
			if m then
				for q, w in pairs(v) do
					if isElement(w) then setElementMatrix(w, posNoOsso(m, COSTAS_AJ)) end
				end
			end
		end
	end
end)
