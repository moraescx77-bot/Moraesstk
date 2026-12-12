screenW, screenH = guiGetScreenSize()

x,y = (screenW/1366), (screenH/768)



local font = exports['strike_fonts']:useFont("rc:bold", 12)
local font2 = exports['strike_fonts']:useFont("rc:bold", 10)

addEventHandler("onClientResourceStart", root, function(res)
	if getResourceName(res) == "strike_fonts" then
		font = exports['strike_fonts']:useFont("rc:bold", 12)
		font2 = exports['strike_fonts']:useFont("rc:bold", 10)
	end
end)

local isPointing = false

local mX = 0

local mY = 0

local mZ = 0



size = {}

function dxDrawRounded (x, y, w, h, radius, ...)

    if not size[w..'.'..h..':'..radius] then

        local svg = string.format([[ <svg width='%s' height='%s' fill='none' xmlns='http://www.w3.org/2000/svg'> <mask id='path_inside' fill='#FFFFFF' > <rect width='%s' height='%s' rx='%s' /> </mask> <rect opacity='1' width='%s' height='%s' rx='%s' fill='#FFFFFF' stroke='%s' stroke-width='%s' mask='url(#path_inside)'/> </svg> ]], w, h, w, h, radius, w, h, radius, tostring(''), tostring(''))

        size[w..'.'..h..':'..radius] = svgCreate(w, h, svg)

    else

        dxDrawImage(x, y, w, h, size[w..'.'..h..':'..radius], 0, 0, 0, ...)

    end

end



function ArrowRender()

	if coordenada ~= false and coordenada ~= true and coordenada ~= nil and isElement(Arrow) then

		color = tocolor(18, 18, 18, 240)

		color2 = tocolor(222, 222, 222, 240)

		if isMouseInPosition (x * 1246, y * 85, x * 105, y * 40) then

			color = tocolor(115, 200, 131, 240)

			color2 = tocolor(18, 18, 18, 240)

		end

        dxDrawRounded(x * 1246, y * 85, x * 105, y * 40, 5, color, false)

        dxDrawText("Cancelar\nMarcação", x * 1245, y * 88, x * 1356, y * 88+50, color2, 1.00, font2, "center", "center")

		pass = false

		lx,ly,lz = tonumber(coordenada[1]),tonumber(coordenada[2]),tonumber(coordenada[3])

		if isNumber(lx) then

			pass = true

		end

		if getElementInterior(localPlayer) ~= getElementInterior(Arrow) then

			setElementInterior(Arrow, getElementInterior(localPlayer))

		end

		if pass == false then cancelRender() return end

		if getPedOccupiedVehicle(localPlayer) then

			tx,ty,tz = getElementPosition(getPedOccupiedVehicle(localPlayer))

			local roty,rotz = findRotation(tx,ty,tz,lx,ly,lz)

			if isElement(Arrow) then

				setElementPosition(Arrow, tx, ty, tz+2)

				setElementRotation(Arrow, 0, roty, rotz)

			end

		else

			tx,ty,tz = getElementPosition(localPlayer)

			local roty,rotz = findRotation(tx,ty,tz,lx,ly,lz)

			if isElement(Arrow) then

				setElementPosition(Arrow, tx, ty, tz+1.15)

				setElementRotation(Arrow, 0, roty, rotz)

			end

		end

		if getDistanceBetweenPoints3D(tx,ty,tz,lx,ly,lz) < 2 then 

			cancelRender()

		end



		local pX, pY, pZ = getElementPosition(localPlayer)

		local distance = (getDistanceBetweenPoints3D(pX, pY, pZ, coordenada[1], coordenada[2], coordenada[3])/1.5)

		local x, y = getScreenFromWorldPosition(coordenada[1], coordenada[2], coordenada[3], 1, true)

		if x and y then

			dxDrawText("("..(string.format("%d", (distance))).." m)", x + 1, y + 1, _, _, tocolor(0, 0, 0, 255), 1.00, font, "center", "center", false, false, false, true)

			dxDrawText("("..(string.format("%d", (distance))).." m)", x, y, _, _, tocolor(255, 255, 255, 255), 1.00, font, "center", "center", false, false, false, true)

		end



	end

end

addEventHandler("onClientPreRender", getRootElement(), ArrowRender)



function cancelRender()

	if isElement(blip) then destroyElement(blip) end

	if isElement(Arrow) then destroyElement(Arrow) end

	coordenada = false

end



addEventHandler("onClientClick", root, function(_, state)

	if state == "down" then

		if coordenada ~= false and coordenada ~= true and coordenada ~= nil and isElement(Arrow) then

			if isMouseInPosition(x * 1246, y * 85, x * 105, y * 40) then

				cancelRender()

			end

		end

	end

end)



function setGPS(x,y,z)

	if not isElement(x) then

		coordenada = {x, y, z}

		if isElement(blip) then

			destroyElement(blip)

		end

		blip = createBlip(x, y, z, 41, 1, 255, 255, 255, 255, 0, 9999)

	end

	if isElement(Arrow) then destroyElement(Arrow) end

	local rx, ry, rz = getElementPosition(localPlayer)

	Arrow = createObject(1318, rx, ry, rz)	

	setElementCollisionsEnabled(Arrow,false)

end

addEvent('setGPS', true)

addEventHandler('setGPS', root, setGPS)



function isMouseInPosition (xS,yS,wS,hS)

	if(isCursorShowing()) then

		XY = {guiGetScreenSize()}

		local cursorX, cursorY = getCursorPosition()

		cursorX, cursorY = cursorX*XY[1], cursorY*XY[2]

		if(dobozbaVan(xS,yS,wS,hS, cursorX, cursorY)) then

			return true

		else

			return false

		end

	end	

end



function dobozbaVan(dX, dY, dSZ, dM, eX, eY)

	if(eX >= dX and eX <= dX+dSZ and eY >= dY and eY <= dY+dM) then

		return true

	else

		return false

	end

end



function isBoolean(date)

	if date == true or date == false or date == nil then

		return true

	else

		return false

	end

end



function isNumber(date)

	if not isBoolean(date) then

		local date = tonumber(date)

		if date >= 0 or date <= 0 then

			return true

		else

			return false

		end

	else

		return false

	end

end



function findRotation(x1,y1,z1,x2,y2,z2)

	local t = -math.deg(math.atan2(x2-x1,y2-y1))

	if t < 0 then t = t + 360 end

	local roty = 90+(math.deg(math.asin((z2 - z1) / getDistanceBetweenPoints3D(x1, y1, z1, x2, y2, z2))))

	return roty,t-90

end