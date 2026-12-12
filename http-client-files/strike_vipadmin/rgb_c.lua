-- ===== STRIKE: carro RGB (/rgbc, VIP Black+) =====
-- O servidor só marca o carro com 'rainbow.car' (e guarda a cor original em 'rainbow.cor').
-- Aqui cada jogador pinta, do lado dele, os carros marcados que estão perto (streamados):
-- a cor vai girando pelo arco-íris, sem mandar nada pela rede.

local VOLTA_MS = 6000      -- tempo de uma volta completa no arco-íris
local PASSO_MS = 40        -- de quanto em quanto tempo troca a cor (~25x por segundo)

local carros = {}          -- [veículo] = deslocamento da cor (cada carro numa cor diferente)
local ultimo = 0

local function hsv(h)
    -- h de 0 a 1, saturação e brilho no máximo
    local i = math.floor(h * 6)
    local f = h * 6 - i
    local q, t = math.floor(255 * (1 - f)), math.floor(255 * f)
    i = i % 6
    if i == 0 then return 255, t, 0
    elseif i == 1 then return q, 255, 0
    elseif i == 2 then return 0, 255, t
    elseif i == 3 then return 0, q, 255
    elseif i == 4 then return t, 0, 255
    else return 255, 0, q end
end

local function restaurar(v)
    if not isElement(v) then return end
    local cor = getElementData(v, 'rainbow.cor')
    if type(cor) == 'table' and #cor >= 15 then
        setVehicleColor(v, unpack(cor, 1, 12))
        setVehicleHeadLightColor(v, cor[13], cor[14], cor[15])
    end
end

local function render()
    local agora = getTickCount()
    if agora - ultimo < PASSO_MS then return end
    ultimo = agora
    local base = (agora % VOLTA_MS) / VOLTA_MS
    for v, desloc in pairs(carros) do
        if isElement(v) then
            local r, g, b = hsv((base + desloc) % 1)
            local r2, g2, b2 = hsv((base + desloc + 0.5) % 1)
            setVehicleColor(v, r, g, b, r2, g2, b2, r, g, b, r2, g2, b2)
            setVehicleHeadLightColor(v, r, g, b)
        else
            carros[v] = nil
        end
    end
    if not next(carros) then removeEventHandler('onClientRender', root, render) end
end

local function ligar(v)
    if carros[v] then return end
    if not next(carros) then addEventHandler('onClientRender', root, render) end
    carros[v] = math.random()
end

local function desligar(v)
    if not carros[v] then return end
    carros[v] = nil
    restaurar(v)
    if not next(carros) then removeEventHandler('onClientRender', root, render) end
end

local function conferir(v)
    if isElement(v) and getElementType(v) == 'vehicle' and isElementStreamedIn(v) and getElementData(v, 'rainbow.car') == true then
        ligar(v)
    else
        desligar(v)
    end
end

addEventHandler('onClientElementDataChange', root, function(key)
    if key == 'rainbow.car' and getElementType(source) == 'vehicle' then conferir(source) end
end)
addEventHandler('onClientElementStreamIn', root, function()
    if getElementType(source) == 'vehicle' then conferir(source) end
end)
addEventHandler('onClientElementStreamOut', root, function()
    if carros[source] then desligar(source) end
end)
addEventHandler('onClientElementDestroy', root, function()
    if carros[source] then carros[source] = nil end
end)
addEventHandler('onClientResourceStart', resourceRoot, function()
    for _, v in ipairs(getElementsByType('vehicle', root, true)) do conferir(v) end
end)
addEventHandler('onClientResourceStop', resourceRoot, function()
    for v in pairs(carros) do restaurar(v) end
end)
