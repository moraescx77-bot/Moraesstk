--[[
    Kit de interface DX (CLIENT) - Dev MTA
    Tudo é pensado em 1920x1080 e escalado para a tela do jogador.

    Exemplo:
        UI.abrir(function()
            local x, y, w, h = UI.janela("Meu painel", 760, 520, "box")
            UI.texto("Olá!", x, y, w, UI.S(30), UI.cor("texto"), 16, true)
            if UI.botao("ok", "Confirmar", x, y + h - UI.S(44), UI.S(160), UI.S(44), "primario", "check") then
                Rede.enviar("meu_recurso:confirmar")
            end
        end)
]]

UI = UI or {}
Rede = Rede or {}

local NOME_RECURSO = getResourceName(getThisResource())
local sx, sy = guiGetScreenSize()
local escala = math.max(0.55, math.min(sx / 1920, sy / 1080))
UI.sx, UI.sy, UI.escala = sx, sy, escala

-- Converte um valor pensado em 1920x1080 para a tela atual
function UI.S(v)
    return v * escala
end

-------------------------------------------------------------------------------
-- Cores (troque UI.CORES.destaque para mudar a cor principal do resource)
-------------------------------------------------------------------------------
UI.CORES = {
    fundo = {10, 11, 14}, painel = {21, 22, 26}, card = {29, 31, 36}, card2 = {38, 40, 46}, borda = {52, 55, 63},
    texto = {236, 237, 241}, texto2 = {170, 174, 184}, texto3 = {118, 122, 133},
    destaque = {88, 136, 255}, sucesso = {64, 190, 135}, erro = {236, 96, 92}, aviso = {232, 172, 70},
}

local alfaGlobal = 1

function UI.cor(nome, alfa)
    local c = UI.CORES[nome] or UI.CORES.texto
    return tocolor(c[1], c[2], c[3], math.floor((alfa or 255) * alfaGlobal))
end

-- Mistura duas cores da paleta (t = 0..1)
function UI.mistura(nomeA, nomeB, t, alfa)
    local a, b = UI.CORES[nomeA] or UI.CORES.texto, UI.CORES[nomeB] or UI.CORES.texto
    return tocolor(a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t,
        math.floor((alfa or 255) * alfaGlobal))
end

-- Clareia uma cor da paleta (para hover)
local function clarear(nome, t, alfa)
    local c = UI.CORES[nome] or UI.CORES.texto
    return tocolor(c[1] + (255 - c[1]) * t, c[2] + (255 - c[2]) * t, c[3] + (255 - c[3]) * t,
        math.floor((alfa or 255) * alfaGlobal))
end

-------------------------------------------------------------------------------
-- Fontes: usa kit/fontes/normal.ttf e negrito.ttf se existirem (e estiverem no
-- meta.xml como <file>); senão usa a fonte padrão do MTA escalada.
-- As fontes são criadas UMA vez e guardadas em cache.
-------------------------------------------------------------------------------
local fontes = {}

function UI.fonte(px, negrito)
    local tamanho = math.max(6, math.floor(px * escala + 0.5))
    local chave = tamanho .. (negrito and "n" or "r")
    local f = fontes[chave]
    if not f then
        local arquivo = negrito and "kit/fontes/negrito.ttf" or "kit/fontes/normal.ttf"
        local criada = false
        if fileExists(arquivo) then
            criada = dxCreateFont(arquivo, math.max(6, math.floor(tamanho * 0.75 + 0.5)), false, "cleartype_natural")
        end
        if criada then
            f = {criada, 1}
        else
            local base = negrito and "default-bold" or "default"
            f = {base, tamanho / dxGetFontHeight(1, base)}
        end
        fontes[chave] = f
    end
    return f[1], f[2]
end

function UI.texto(txt, x, y, w, h, cor, px, negrito, alinhX, alinhY, quebrar)
    local fonte, s = UI.fonte(px or 15, negrito)
    local recorta = (w or 0) > 0 and (h or 0) > 0
    dxDrawText(tostring(txt), x, y, x + (w or 0), y + (h or 0), cor or UI.cor("texto"), s, fonte,
        alinhX or "left", alinhY or "center", recorta, quebrar or false, false, false)
end

function UI.larguraTexto(txt, px, negrito)
    local fonte, s = UI.fonte(px or 15, negrito)
    return dxGetTextWidth(tostring(txt), s, fonte)
end

-------------------------------------------------------------------------------
-- Retângulos arredondados (cantos com SVG, criados uma vez por raio)
-------------------------------------------------------------------------------
local cantos = {}

local function texturaCanto(raio, esp)
    local chave = raio .. ":" .. (esp or 0)
    local t = cantos[chave]
    if t == nil then
        local d = raio * 2
        local forma
        if esp then
            forma = string.format('<circle cx="%d" cy="%d" r="%.2f" fill="none" stroke="#ffffff" stroke-width="%d"/>',
                raio, raio, raio - esp / 2, esp)
        else
            forma = string.format('<circle cx="%d" cy="%d" r="%d" fill="#ffffff"/>', raio, raio, raio)
        end
        local svg = string.format('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d">%s</svg>', d, d, forma)
        t = svgCreate(d, d, svg) or false
        cantos[chave] = t
    end
    return t
end

local function arred(v)
    return math.floor(v + 0.5)
end

function UI.retangulo(x, y, w, h, cor, raio)
    x, y, w, h = arred(x), arred(y), arred(w), arred(h)
    if w <= 0 or h <= 0 then return end
    local r = math.min(arred(raio or 0), math.floor(w / 2), math.floor(h / 2))
    local tex = r >= 2 and texturaCanto(r)
    if not tex then
        dxDrawRectangle(x, y, w, h, cor)
        return
    end
    dxDrawImageSection(x, y, r, r, 0, 0, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x + w - r, y, r, r, r, 0, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x, y + h - r, r, r, 0, r, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x + w - r, y + h - r, r, r, r, r, r, r, tex, 0, 0, 0, cor)
    dxDrawRectangle(x + r, y, w - r * 2, h, cor)
    dxDrawRectangle(x, y + r, r, h - r * 2, cor)
    dxDrawRectangle(x + w - r, y + r, r, h - r * 2, cor)
end

function UI.contorno(x, y, w, h, cor, raio, esp)
    x, y, w, h = arred(x), arred(y), arred(w), arred(h)
    if w <= 0 or h <= 0 then return end
    esp = math.max(1, arred(esp or 1))
    local r = math.min(arred(raio or 0), math.floor(w / 2), math.floor(h / 2))
    local tex = r >= 2 and texturaCanto(r, esp)
    if not tex then
        dxDrawRectangle(x, y, w, esp, cor)
        dxDrawRectangle(x, y + h - esp, w, esp, cor)
        dxDrawRectangle(x, y + esp, esp, h - esp * 2, cor)
        dxDrawRectangle(x + w - esp, y + esp, esp, h - esp * 2, cor)
        return
    end
    dxDrawImageSection(x, y, r, r, 0, 0, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x + w - r, y, r, r, r, 0, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x, y + h - r, r, r, 0, r, r, r, tex, 0, 0, 0, cor)
    dxDrawImageSection(x + w - r, y + h - r, r, r, r, r, r, r, tex, 0, 0, 0, cor)
    dxDrawRectangle(x + r, y, w - r * 2, esp, cor)
    dxDrawRectangle(x + r, y + h - esp, w - r * 2, esp, cor)
    dxDrawRectangle(x, y + r, esp, h - r * 2, cor)
    dxDrawRectangle(x + w - esp, y + r, esp, h - r * 2, cor)
end

-------------------------------------------------------------------------------
-- Ícones de linha (SVG, sem emoji). UI.icone(nome, x, y, tamanho, cor)
-------------------------------------------------------------------------------
local ICONES = {
    x = '<path d="M18 6 6 18M6 6l12 12"/>',
    check = '<path d="M20 6 9 17l-5-5"/>',
    user = '<circle cx="12" cy="8" r="4"/><path d="M4 21v-1a7 7 0 0 1 16 0v1"/>',
    users = '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.9M16 3.1a4 4 0 0 1 0 7.8"/>',
    lock = '<rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/>',
    unlock = '<rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 7.9-1"/>',
    plus = '<path d="M12 5v14M5 12h14"/>',
    minus = '<path d="M5 12h14"/>',
    search = '<circle cx="11" cy="11" r="7"/><path d="m21 21-4.3-4.3"/>',
    trash = '<path d="M3 6h18M8 6V4h8v2M19 6l-1 14H6L5 6"/>',
    settings = '<path d="M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6"/>',
    send = '<path d="m22 2-7 20-4-9-9-4zM22 2 11 13"/>',
    mail = '<rect x="2" y="4" width="20" height="16" rx="2"/><path d="m22 7-10 6L2 7"/>',
    star = '<path d="m12 2 3.1 6.3 6.9 1-5 4.9 1.2 6.8L12 17.8 5.8 21l1.2-6.8-5-4.9 6.9-1z"/>',
    bell = '<path d="M6 8a6 6 0 0 1 12 0c0 7 3 9 3 9H3s3-2 3-9M10.3 21a1.9 1.9 0 0 0 3.4 0"/>',
    box = '<path d="M21 16V8a2 2 0 0 0-1-1.7l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.7l7 4a2 2 0 0 0 2 0l7-4a2 2 0 0 0 1-1.7zM3.3 7 12 12l8.7-5M12 22V12"/>',
    list = '<path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/>',
    shield = '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>',
    crosshair = '<circle cx="12" cy="12" r="10"/><path d="M22 12h-4M6 12H2M12 6V2M12 22v-4"/>',
    ["log-out"] = '<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4M16 17l5-5-5-5M21 12H9"/>',
    ["chevron-right"] = '<path d="m9 18 6-6-6-6"/>',
    ["chevron-left"] = '<path d="m15 18-6-6 6-6"/>',
    ["chevron-down"] = '<path d="m6 9 6 6 6-6"/>',
    edit = '<path d="M12 20h9M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4z"/>',
    info = '<circle cx="12" cy="12" r="10"/><path d="M12 16v-4M12 8h.01"/>',
    alert = '<path d="M10.3 3.9 1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0zM12 9v4M12 17h.01"/>',
    play = '<path d="m6 3 14 9-14 9z"/>',
    flag = '<path d="M4 22V4M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1"/>',
    home = '<path d="m3 10 9-7 9 7v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2zM9 22V12h6v10"/>',
    money = '<rect x="2" y="6" width="20" height="12" rx="2"/><circle cx="12" cy="12" r="3"/>',
    heart = '<path d="M19 14c1.5-1.5 3-3.2 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.8 0-3 .5-4.5 2-1.5-1.5-2.7-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4 3 5.5l7 7z"/>',
    clock = '<circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/>',
    refresh = '<path d="M21 12a9 9 0 0 1-15 6.7L3 16M3 12a9 9 0 0 1 15-6.7L21 8M21 3v5h-5M3 21v-5h5"/>',
    trophy = '<path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0zM7 6H4a3 3 0 0 0 3 4M17 6h3a3 3 0 0 1-3 4"/>',
    eye = '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/>',
    car = '<path d="M5 17h14M3 17v-4l2-5h14l2 5v4M7 17v2M17 17v2"/><circle cx="7.5" cy="13.5" r=".5"/><circle cx="16.5" cy="13.5" r=".5"/>',
    map = '<path d="m9 3-6 3v15l6-3 6 3 6-3V3l-6 3zM9 3v15M15 6v15"/>',
}
UI.ICONES = ICONES

local texIcones = {}

function UI.icone(nome, x, y, tam, cor)
    local px = math.max(8, arred(tam or UI.S(18)))
    local chave = nome .. ":" .. px
    local t = texIcones[chave]
    if t == nil then
        local corpo = ICONES[nome] or ICONES.info
        local svg = string.format('<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="%d" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">%s</svg>', px, px, corpo)
        t = svgCreate(px, px, svg) or false
        texIcones[chave] = t
    end
    if t then
        dxDrawImage(arred(x), arred(y), px, px, t, 0, 0, 0, cor or UI.cor("texto"))
    end
end

-------------------------------------------------------------------------------
-- Estado de entrada (mouse, teclado) e animações
-------------------------------------------------------------------------------
local desenhoAtual, aoFecharCb = nil, nil
local abertoEm = 0
local ultimoTick = getTickCount()
local dt = 0
local mx, my = -1, -1
local clique, consumido, rolagem = false, false, 0
local modal = nil
local desenhandoModal = false
local estados = {}     -- id -> tabela de estado de cada componente
local anim = {}        -- id -> valor animado
local campos = {}      -- id -> {texto=..., max=..., numerico=..., enter=false}
local focoCampo = nil
local ordemCampos = {}
local inputAtivo = false
local backspaceDesde, ultimoApagar = 0, 0

local function estado(id)
    local e = estados[id]
    if not e then
        e = {}
        estados[id] = e
    end
    return e
end

local function animar(id, alvo, vel)
    local v = anim[id] or alvo
    v = v + (alvo - v) * math.min(1, (vel or 14) * dt)
    anim[id] = v
    return v
end

function UI.dentro(x, y, w, h)
    return mx >= x and mx <= x + w and my >= y and my <= y + h
end

local function hover(x, y, w, h)
    if modal and not desenhandoModal then return false end
    return UI.dentro(x, y, w, h)
end
UI.hover = hover

local function clicou(x, y, w, h)
    if clique and not consumido and hover(x, y, w, h) then
        consumido = true
        return true
    end
    return false
end
UI.clicou = clicou

function UI.mouse()
    return mx, my
end

local function definirFoco(id)
    focoCampo = id
    local querInput = id ~= nil
    if querInput ~= inputAtivo then
        guiSetInputEnabled(querInput)
        inputAtivo = querInput
    end
end

-------------------------------------------------------------------------------
-- Componentes
-------------------------------------------------------------------------------
local janelaArea = nil

-- Janela centralizada e limitada à tela. Retorna a área interna x, y, w, h.
function UI.janela(titulo, w, h, icone)
    local W = math.min(UI.S(w), sx * 0.94)
    local H = math.min(UI.S(h), sy * 0.92)
    local entrada = 1 - (1 - alfaGlobal) ^ 3
    local x = math.floor((sx - W) / 2)
    local y = math.floor((sy - H) / 2 + (1 - entrada) * UI.S(16))
    local raio = UI.S(16)
    UI.retangulo(x - UI.S(2), y + UI.S(8), W + UI.S(4), H, UI.cor("fundo", 110), raio)
    UI.retangulo(x, y, W, H, UI.cor("painel", 250), raio)
    UI.contorno(x, y, W, H, UI.cor("borda"), raio, 1)
    local topo, pad = UI.S(60), UI.S(22)
    local tx = x + pad
    if icone then
        local q = UI.S(34)
        UI.retangulo(tx, y + (topo - q) / 2, q, q, UI.cor("destaque", 38), UI.S(10))
        UI.icone(icone, tx + (q - UI.S(18)) / 2, y + (topo - UI.S(18)) / 2, UI.S(18), UI.cor("destaque"))
        tx = tx + q + UI.S(12)
    end
    UI.texto(titulo, tx, y, W - (tx - x) - UI.S(70), topo, UI.cor("texto"), 19, true)
    local bt = UI.S(34)
    local bx, by = x + W - pad - bt + UI.S(6), y + (topo - bt) / 2
    local hv = hover(bx, by, bt, bt)
    local a = animar("__fechar", hv and 1 or 0)
    if a > 0.01 then UI.retangulo(bx, by, bt, bt, UI.cor("card2", 255 * a), UI.S(9)) end
    UI.icone("x", bx + (bt - UI.S(18)) / 2, by + (bt - UI.S(18)) / 2, UI.S(18), UI.mistura("texto3", "texto", a))
    if clicou(bx, by, bt, bt) then UI.fechar() end
    dxDrawRectangle(x, y + topo, W, 1, UI.cor("borda"))
    janelaArea = {x, y, W, H}
    return x + pad, y + topo + pad, W - pad * 2, H - topo - pad * 2
end

-- Botão. estilo: "primario" | "secundario" | "perigo" | "fantasma". Retorna true no clique.
function UI.botao(id, txt, x, y, w, h, estilo, icone, desativado)
    estilo = estilo or "secundario"
    local hv = not desativado and hover(x, y, w, h)
    local a = animar(id, hv and 1 or 0)
    local raio = math.min(UI.S(10), h / 2)
    local alfa = desativado and 110 or 255
    local corTexto
    if estilo == "primario" then
        UI.retangulo(x, y, w, h, clarear("destaque", 0.12 * a, alfa), raio)
        corTexto = tocolor(255, 255, 255, alfa * alfaGlobal)
    elseif estilo == "perigo" then
        UI.retangulo(x, y, w, h, UI.cor("erro", (45 + 40 * a) * alfa / 255), raio)
        UI.contorno(x, y, w, h, UI.cor("erro", 90 * alfa / 255), raio, 1)
        corTexto = clarear("erro", 0.25 * a, alfa)
    elseif estilo == "fantasma" then
        if a > 0.01 then UI.retangulo(x, y, w, h, UI.cor("card", 255 * a), raio) end
        UI.contorno(x, y, w, h, UI.cor("borda", alfa), raio, 1)
        corTexto = UI.mistura("texto2", "texto", a, alfa)
    else
        UI.retangulo(x, y, w, h, clarear("card2", 0.06 * a, alfa), raio)
        UI.contorno(x, y, w, h, UI.cor("borda", alfa), raio, 1)
        corTexto = UI.cor("texto", alfa)
    end
    local px = 15
    local tw = UI.larguraTexto(txt, px, true)
    local is = UI.S(17)
    local gap = (icone and txt ~= "") and UI.S(8) or 0
    local total = tw + (icone and is or 0) + gap
    local cx = x + (w - total) / 2
    if icone then
        UI.icone(icone, cx, y + (h - is) / 2, is, corTexto)
        cx = cx + is + gap
    end
    if txt ~= "" then UI.texto(txt, cx, y, tw + 2, h, corTexto, px, true) end
    if desativado then return false end
    return clicou(x, y, w, h)
end

-- Campo de texto. op = {senha=true, max=24, numerico=true}. Retorna texto, apertouEnter
function UI.campo(id, x, y, w, h, placeholder, op)
    op = op or {}
    local c = campos[id]
    if not c then
        c = {texto = op.inicial or ""}
        campos[id] = c
    end
    c.max, c.numerico = op.max or 64, op.numerico
    ordemCampos[#ordemCampos + 1] = id
    local focado = focoCampo == id
    local hv = hover(x, y, w, h)
    if clicou(x, y, w, h) then
        definirFoco(id)
        focado = true
    end
    local a = animar(id, focado and 1 or 0)
    local raio = UI.S(10)
    UI.retangulo(x, y, w, h, UI.cor("card", 255), raio)
    UI.contorno(x, y, w, h, focado and UI.cor("destaque", 140 + 115 * a) or UI.cor(hv and "texto3" or "borda"), raio, 1)
    local pad = UI.S(14)
    local px = 15
    local mostrar = c.texto
    if op.senha then mostrar = string.rep("*", utf8.len(c.texto) or #c.texto) end
    local larg = w - pad * 2
    if mostrar == "" and not focado then
        UI.texto(placeholder or "", x + pad, y, larg, h, UI.cor("texto3"), px)
    else
        -- se não cabe, mostra o final do texto
        local visivel = mostrar
        while visivel ~= "" and UI.larguraTexto(visivel, px) > larg - UI.S(6) do
            visivel = utf8.sub(visivel, 2)
        end
        UI.texto(visivel, x + pad, y, larg, h, UI.cor("texto"), px)
        if focado and getTickCount() % 1000 < 520 then
            local cx = x + pad + UI.larguraTexto(visivel, px) + UI.S(1)
            dxDrawRectangle(cx, y + h * 0.28, math.max(1, UI.S(2)), h * 0.44, UI.cor("destaque"))
        end
    end
    local enter = c.enter
    c.enter = false
    return c.texto, enter
end

function UI.valor(id)
    return campos[id] and campos[id].texto or ""
end

function UI.definirValor(id, txt)
    if not campos[id] then campos[id] = {texto = ""} end
    campos[id].texto = tostring(txt or "")
end

-- Lista com rolagem. desenhar(item, i, x, y, w, h, hover, selecionado) é opcional.
-- Retorna o índice clicado neste frame (ou nil). UI.selecionado(id) devolve o selecionado.
function UI.lista(id, x, y, w, h, itens, alturaItem, desenhar, textoVazio)
    local st = estado(id)
    st.rol = st.rol or 0
    local ai = UI.S(alturaItem or 46)
    local gap = UI.S(6)
    local passo = ai + gap
    local total = #itens
    local visiveis = math.max(1, math.floor((h + gap) / passo))
    local maxRol = math.max(0, total - visiveis)
    if rolagem ~= 0 and hover(x, y, w, h) then
        st.rol = st.rol - rolagem
        rolagem = 0
    end
    st.rol = math.max(0, math.min(maxRol, st.rol))
    if st.sel and st.sel > total then st.sel = nil end
    local larg = w - (maxRol > 0 and UI.S(12) or 0)
    local clicado = nil
    if total == 0 then
        UI.texto(textoVazio or "Nada por aqui ainda.", x, y, w, UI.S(60), UI.cor("texto3"), 14, false, "center", "center")
    end
    for i = st.rol + 1, math.min(total, st.rol + visiveis) do
        local iy = y + (i - st.rol - 1) * passo
        local hv = hover(x, iy, larg, ai)
        local sel = st.sel == i
        if desenhar then
            desenhar(itens[i], i, x, iy, larg, ai, hv, sel)
        else
            local a = animar(id .. ":" .. i, (hv or sel) and 1 or 0)
            UI.retangulo(x, iy, larg, ai, UI.mistura("card", "card2", a), UI.S(10))
            if sel then UI.contorno(x, iy, larg, ai, UI.cor("destaque", 160), UI.S(10), 1) end
            UI.texto(tostring(itens[i]), x + UI.S(14), iy, larg - UI.S(28), ai, UI.cor("texto"), 15)
        end
        if clicou(x, iy, larg, ai) then
            st.sel = i
            clicado = i
        end
    end
    if maxRol > 0 then
        local bw = UI.S(5)
        local bh = math.max(UI.S(30), h * visiveis / total)
        local by = y + (h - bh) * (st.rol / maxRol)
        UI.retangulo(x + w - bw, y, bw, h, UI.cor("card"), bw / 2)
        UI.retangulo(x + w - bw, by, bw, bh, UI.cor("borda"), bw / 2)
    end
    return clicado
end

function UI.selecionado(id)
    return estado(id).sel
end

function UI.selecionar(id, i)
    estado(id).sel = i
end

-- Abas (controle segmentado). Retorna o índice da aba ativa.
function UI.abas(id, x, y, w, h, nomes)
    local st = estado(id)
    st.ativa = st.ativa or 1
    local n = #nomes
    local pad = UI.S(4)
    local larg = (w - pad * 2) / n
    UI.retangulo(x, y, w, h, UI.cor("card"), UI.S(11))
    local pos = animar(id .. ":pos", st.ativa, 16)
    UI.retangulo(x + pad + (pos - 1) * larg, y + pad, larg, h - pad * 2, UI.cor("card2"), UI.S(8))
    for i = 1, n do
        local ix = x + pad + (i - 1) * larg
        local hv = hover(ix, y, larg, h)
        local cor = i == st.ativa and UI.cor("texto") or UI.cor(hv and "texto2" or "texto3")
        UI.texto(nomes[i], ix, y, larg, h, cor, 14.5, i == st.ativa, "center", "center")
        if clicou(ix, y, larg, h) then st.ativa = i end
    end
    return st.ativa
end

function UI.definirAba(id, i)
    estado(id).ativa = i
end

-- Caixa de marcar. Retorna o novo estado.
function UI.checkbox(id, txt, x, y, marcado)
    local q = UI.S(20)
    local tw = UI.larguraTexto(txt, 14.5)
    local w = q + UI.S(10) + tw
    local hv = hover(x, y, w, q)
    local a = animar(id, marcado and 1 or 0)
    UI.retangulo(x, y, q, q, UI.mistura("card2", "destaque", a), UI.S(6))
    if a < 0.99 then UI.contorno(x, y, q, q, UI.cor(hv and "texto3" or "borda"), UI.S(6), 1) end
    if marcado then UI.icone("check", x + UI.S(3), y + UI.S(3), q - UI.S(6), tocolor(255, 255, 255, 255 * alfaGlobal)) end
    UI.texto(txt, x + q + UI.S(10), y, tw + 4, q, UI.cor(hv and "texto" or "texto2"), 14.5)
    if clicou(x, y, w, q) then return not marcado end
    return marcado
end

-- Selo/etiqueta pequena. tipo: "destaque" | "sucesso" | "erro" | "aviso" | "texto3"
function UI.selo(txt, x, y, tipo)
    local px = 12.5
    local w = UI.larguraTexto(txt, px, true) + UI.S(16)
    local h = UI.S(22)
    UI.retangulo(x, y, w, h, UI.cor(tipo or "destaque", 40), h / 2)
    UI.texto(txt, x, y, w, h, UI.cor(tipo or "destaque"), px, true, "center", "center")
    return w
end

-- Barra de progresso (0..1)
function UI.barra(x, y, w, h, valor, tipo)
    UI.retangulo(x, y, w, h, UI.cor("card2"), h / 2)
    local v = math.max(0, math.min(1, valor or 0))
    if v > 0 then UI.retangulo(x, y, math.max(h, w * v), h, UI.cor(tipo or "destaque"), h / 2) end
end

-------------------------------------------------------------------------------
-- Modal de confirmação e notificações
-------------------------------------------------------------------------------
function UI.confirmar(titulo, mensagem, aoSim, rotuloSim)
    modal = {titulo = titulo, msg = mensagem, sim = aoSim, rotulo = rotuloSim or "Confirmar"}
end

local function desenharModal()
    local m = modal
    dxDrawRectangle(0, 0, sx, sy, tocolor(0, 0, 0, 150))
    local w, h = math.min(UI.S(460), sx * 0.9), UI.S(210)
    local x, y = (sx - w) / 2, (sy - h) / 2
    UI.retangulo(x, y, w, h, UI.cor("painel"), UI.S(14))
    UI.contorno(x, y, w, h, UI.cor("borda"), UI.S(14), 1)
    local pad = UI.S(22)
    UI.texto(m.titulo, x + pad, y + pad, w - pad * 2, UI.S(28), UI.cor("texto"), 18, true)
    UI.texto(m.msg, x + pad, y + pad + UI.S(36), w - pad * 2, UI.S(70), UI.cor("texto2"), 14.5, false, "left", "top", true)
    local bw, bh = UI.S(130), UI.S(42)
    if UI.botao("__modal_nao", "Cancelar", x + w - pad - bw * 2 - UI.S(10), y + h - pad - bh, bw, bh, "fantasma") then
        modal = nil
    elseif UI.botao("__modal_sim", m.rotulo, x + w - pad - bw, y + h - pad - bh, bw, bh, "primario") then
        modal = nil
        if m.sim then m.sim() end
    end
end

local toasts = {}

local function desenharToasts()
    local agora = getTickCount()
    local y = UI.S(24)
    local w = UI.S(380)
    for i = #toasts, 1, -1 do
        if agora - toasts[i].t > toasts[i].dur + 400 then table.remove(toasts, i) end
    end
    if #toasts == 0 then
        removeEventHandler("onClientRender", root, desenharToasts)
        return
    end
    for _, t in ipairs(toasts) do
        local idade = agora - t.t
        local a = math.min(1, idade / 180)
        if idade > t.dur then a = math.max(0, 1 - (idade - t.dur) / 400) end
        local h = UI.S(58)
        local x = sx - w - UI.S(24) + (1 - a) * UI.S(30)
        local cor = UI.CORES[t.tipo] or UI.CORES.destaque
        UI.retangulo(x, y, w, h, tocolor(21, 22, 26, 245 * a), UI.S(12))
        UI.contorno(x, y, w, h, tocolor(52, 55, 63, 255 * a), UI.S(12), 1)
        UI.retangulo(x + UI.S(14), y + (h - UI.S(30)) / 2, UI.S(30), UI.S(30), tocolor(cor[1], cor[2], cor[3], 45 * a), UI.S(8))
        local nomeIcone = ({sucesso = "check", erro = "alert", aviso = "alert"})[t.tipo] or "info"
        UI.icone(nomeIcone, x + UI.S(20), y + (h - UI.S(18)) / 2, UI.S(18), tocolor(cor[1], cor[2], cor[3], 255 * a))
        UI.texto(t.msg, x + UI.S(56), y, w - UI.S(70), h, tocolor(236, 237, 241, 255 * a), 14.5, false, "left", "center", true)
        y = y + h + UI.S(10)
    end
end

-- tipo: "info" | "sucesso" | "erro" | "aviso"
function UI.notificar(msg, tipo, duracao)
    if #toasts == 0 then addEventHandler("onClientRender", root, desenharToasts, true, "low-1") end
    if #toasts >= 4 then table.remove(toasts, 1) end
    toasts[#toasts + 1] = {msg = tostring(msg), tipo = tipo or "info", t = getTickCount(), dur = duracao or 4000}
end

-------------------------------------------------------------------------------
-- Abrir / fechar
-------------------------------------------------------------------------------
local function apagarUm()
    local c = focoCampo and campos[focoCampo]
    if c and c.texto ~= "" then
        local n = utf8.len(c.texto) or #c.texto
        c.texto = utf8.sub(c.texto, 1, n - 1)
    end
end

local function renderizar()
    local agora = getTickCount()
    dt = math.min(0.1, (agora - ultimoTick) / 1000)
    ultimoTick = agora
    alfaGlobal = math.min(1, (agora - abertoEm) / 160)
    if isCursorShowing() then
        local cx, cy = getCursorPosition()
        if cx then mx, my = cx * sx, cy * sy end
    else
        mx, my = -1, -1
    end
    -- segurar backspace apaga continuamente
    if focoCampo and getKeyState("backspace") and agora - backspaceDesde > 420 and agora - ultimoApagar > 35 then
        ultimoApagar = agora
        apagarUm()
    end
    ordemCampos = {}
    if desenhoAtual then
        local ok, erro = pcall(desenhoAtual)
        if not ok then
            outputDebugString("[" .. NOME_RECURSO .. "] erro ao desenhar a interface: " .. tostring(erro), 1)
            UI.fechar()
        end
    end
    if modal then
        desenhandoModal = true
        desenharModal()
        desenhandoModal = false
    end
    if clique and not consumido and focoCampo then definirFoco(nil) end
    clique, consumido, rolagem = false, false, 0
end

-- Abre a interface. desenho() é chamada todo frame. aoFechar() é opcional.
function UI.abrir(desenho, aoFechar)
    if not desenhoAtual then
        addEventHandler("onClientRender", root, renderizar)
        showCursor(true)
        abertoEm = getTickCount()
        ultimoTick = abertoEm
    end
    desenhoAtual = desenho
    aoFecharCb = aoFechar
end

function UI.fechar()
    if not desenhoAtual then return end
    desenhoAtual = nil
    modal = nil
    removeEventHandler("onClientRender", root, renderizar)
    showCursor(false)
    definirFoco(nil)
    janelaArea = nil
    alfaGlobal = 1
    local cb = aoFecharCb
    aoFecharCb = nil
    if cb then cb() end
end

function UI.aberto()
    return desenhoAtual ~= nil
end

-- Alterna com uma tecla: UI.tecla("F3", function() ... desenho ... end)
function UI.tecla(tecla, desenho, aoFechar)
    bindKey(tecla, "down", function()
        if desenhoAtual == desenho then UI.fechar() else UI.abrir(desenho, aoFechar) end
    end)
end

addEventHandler("onClientClick", root, function(botao, estadoBotao)
    if desenhoAtual and botao == "left" and estadoBotao == "up" then clique = true end
end)

addEventHandler("onClientKey", root, function(tecla, apertou)
    if not desenhoAtual or not apertou then return end
    if tecla == "mouse_wheel_up" then
        rolagem = rolagem + 1
    elseif tecla == "mouse_wheel_down" then
        rolagem = rolagem - 1
    elseif tecla == "escape" then
        cancelEvent()
        if modal then
            modal = nil
        elseif focoCampo then
            definirFoco(nil)
        else
            UI.fechar()
        end
    elseif focoCampo then
        if tecla == "backspace" then
            apagarUm()
            backspaceDesde = getTickCount()
        elseif tecla == "enter" or tecla == "num_enter" then
            if campos[focoCampo] then campos[focoCampo].enter = true end
        elseif tecla == "tab" then
            local prox = nil
            for i, id in ipairs(ordemCampos) do
                if id == focoCampo then prox = ordemCampos[i + 1] or ordemCampos[1] end
            end
            if prox then definirFoco(prox) end
        end
    end
end)

local function adicionarTexto(txt)
    local c = focoCampo and campos[focoCampo]
    if not c then return end
    for ch in utf8.gmatch(txt, ".") do
        local codigo = utf8.byte(ch) or 0
        if codigo >= 32 and (utf8.len(c.texto) or 0) < c.max and (not c.numerico or ch:match("%d")) then
            c.texto = c.texto .. ch
        end
    end
end

addEventHandler("onClientCharacter", root, function(ch)
    if desenhoAtual and focoCampo and not modal then adicionarTexto(ch) end
end)

addEventHandler("onClientPaste", root, function(txt)
    if desenhoAtual and focoCampo and not modal then adicionarTexto(txt) end
end)

-------------------------------------------------------------------------------
-- Rede (client <-> server)
-------------------------------------------------------------------------------
local eventosRegistrados = {}

-- Manda para o server: Rede.enviar("meu_recurso:acao", arg1, arg2)
function Rede.enviar(evento, ...)
    return triggerServerEvent(evento, resourceRoot, ...)
end

-- Recebe do server: Rede.ouvir("meu_recurso:dados", function(a, b) ... end)
function Rede.ouvir(evento, func)
    if not eventosRegistrados[evento] then
        addEvent(evento, true)
        eventosRegistrados[evento] = true
    end
    addEventHandler(evento, resourceRoot, func)
end

-- O server manda notificações com Util.notificar(jogador, texto, tipo)
Rede.ouvir(NOME_RECURSO .. ":kit_notificar", function(msg, tipo)
    UI.notificar(msg, tipo)
end)

addEventHandler("onClientResourceStart", resourceRoot, function()
    -- avisa o server que este client já carregou (só depois disso o server pode mandar eventos)
    triggerServerEvent(NOME_RECURSO .. ":kit_pronto", resourceRoot)
end)

addEventHandler("onClientResourceStop", resourceRoot, function()
    if inputAtivo then guiSetInputEnabled(false) end
end)
