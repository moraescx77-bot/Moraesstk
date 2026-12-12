--[[             _    _                _
           /\   | |  | |              | |
  _ __    /  \  | |_ | |_  __ _   ___ | |__
 | '_ \  / /\ \ | __|| __|/ _` | / __|| '_ \
 | |_) |/ ____ \| |_ | |_| (_| || (__ | | | |
 | .__//_/    \_\\__| \__|\__,_| \___||_| |_|
 | |
 |_|

 -- https://github.com/Patrick2562/mtasa-gAttach
 -- https://mtasa.com/discord
]]

local isClientSide = isElement(localPlayer)

if isClientSide then
    function attach(...)
        return gAttach:attach(...)
    end
    addEvent("gAttach:attach", true)
    addEventHandler("gAttach:attach", resourceRoot, attach)

    function detach(...)
        return gAttach:detach(...)
    end
    addEvent("gAttach:detach", true)
    addEventHandler("gAttach:detach", resourceRoot, detach)

    function detachAll(...)
        return gAttach:detachAll(...)
    end
    addEvent("gAttach:detachAll", true)
    addEventHandler("gAttach:detachAll", resourceRoot, detachAll)

    function setPositionOffset(...)
        return gAttach:setPositionOffset(...)
    end
    addEvent("gAttach:setPositionOffset", true)
    addEventHandler("gAttach:setPositionOffset", resourceRoot, setPositionOffset)

    function setRotationOffset(...)
        return gAttach:setRotationOffset(...)
    end
    addEvent("gAttach:setRotationOffset", true)
    addEventHandler("gAttach:setRotationOffset", resourceRoot, setRotationOffset)

    function invisibleAll(...)
        return gAttach:invisibleAll(...)
    end
    addEvent("gAttach:invisibleAll", true)
    addEventHandler("gAttach:invisibleAll", resourceRoot, invisibleAll)

    function isAttached(...)
        return gAttach:isAttached(...)
    end

    function getDetails(...)
        return gAttach:getDetails(...)
    end

    function getAttacheds(...)
        return gAttach:getAttacheds(...)
    end

else
    local cache = {}

    function attach(element, ped, boneid, ox, oy, oz, rx, ry, rz)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        cache[element] = { element, ped, boneid, ox or 0, oy or 0, oz or 0, rx or 0, ry or 0, rz or 0 }
        return triggerClientEvent("gAttach:attach", resourceRoot, element, ped, boneid, ox, oy, oz, rx, ry, rz)
    end

    function detach(element)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        cache[element] = nil
        return triggerClientEvent("gAttach:detach", resourceRoot, element)
    end

    function detachAll(ped)
        assert(isElement(ped), "Expected element at argument 1, got "..type(ped))
        for element, data in pairs(cache) do
            if data[2] == ped then
                cache[element] = nil
            end
        end
        return triggerClientEvent("gAttach:detachAll", resourceRoot, ped)
    end

    function setPositionOffset(element, x, y, z)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        cache[element][4] = x or 0
        cache[element][5] = y or 0
        cache[element][6] = z or 0
        return triggerClientEvent("gAttach:setPositionOffset", resourceRoot, element, x, y, z)
    end

    function setRotationOffset(element, x, y, z)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        cache[element][7] = x or 0
        cache[element][8] = y or 0
        cache[element][9] = z or 0
        return triggerClientEvent("gAttach:setRotationOffset", resourceRoot, element, x, y, z)
    end

    function invisibleAll(ped, bool)
        for element, data in pairs(cache) do
            if data[2] == ped then
                setElementAlpha(element, bool and 0 or 255)
            end
        end
        return true
    end

    function isAttached(element)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        return cache[element] and true or false
    end

    function getDetails(element)
        assert(isElement(element), "Expected element at argument 1, got "..type(element))
        return cache[element] or false
    end

    function getAttacheds(ped)
        assert(isElement(ped), "Expected element at argument 1, got "..type(element))

        local list = {}
        for element, data in pairs(cache) do
            if data[2] == ped then
                list[ #list + 1 ] = element
            end
        end
        return list
    end


    function requestCache()
        if isElement(client) then
            triggerClientEvent(client, "gAttach:receiveCache", resourceRoot, cache)
        end
    end
    addEvent("gAttach:requestCache", true)
    addEventHandler("gAttach:requestCache", resourceRoot, requestCache)


    addEventHandler("onPlayerQuit", root, function()
        detachAll(source)
    end)

    addEventHandler("onElementDestroy", root, function()
        if cache[source] then
            detach(source)
        elseif getElementType(source) == "ped" then
            for element, data in pairs(cache) do
                if data[2] == source then
                    cache[element] = nil
                end
            end
        end
    end)
end

addCommandHandler('treno', 
    function() 
        local ob = createObject(1550, unpack({getElementPosition(p)})) 
        attach(ob, localPlayer, 8, 0, 0.58, 0.2, 0, 0, 244.8)
    end
)