-- Importação do kit de interface
-- Importação do kit de interface
-- Importação do kit de interface
local UI = {}
dofile("kit/kit_cliente.lua")

-- Configurações iniciais
local painelAberto = false
local salas = {}
local abaAtiva = 1

-- Função para abrir o painel
function abrirPainel()
    painelAberto = true
    showCursor(true)
    addEventHandler("onClientRender", root, desenharPainel)
    addEventHandler("onClientKey", root, teclasPainel)
    Rede.ouvir("pvp_salas:salasAtualizadas", atualizarSalas)
end

-- Função para fechar o painel
function fecharPainel()
    painelAberto = false
    showCursor(false)
    removeEventHandler("onClientRender", root, desenharPainel)
    removeEventHandler("onClientKey", root, teclasPainel)
    Rede.ouvir("pvp_salas:salasAtualizadas", function() end)
end

-- Função para desenhar o painel
function desenharPainel()
    local sx, sy = UI.S()
    local x, y, w, h = UI.janela("Salas de PvP", sx * 0.6, sy * 0.75)

    -- Abas
    abaAtiva = UI.abas("abasSalas", x, y, w, 40, {"Minhas Salas", "Salas Públicas", "Criar Sala"})

    -- Listas de salas
    if abaAtiva == 1 then
        desenharListaSalas(x, y + 40, w, h - 40, "minhasSalas")
    elseif abaAtiva == 2 then
        desenharListaSalas(x, y + 40, w, h - 40, "salasPublicas")
    elseif abaAtiva == 3 then
        desenharCriarSala(x, y + 40, w, h - 40)
    end
end

-- Função para desenhar a lista de salas
function desenharListaSalas(x, y, w, h, tipo)
    local listaSalas = salas[tipo] or {}
    local alturaItem = 30
    local indiceClicado = UI.lista("listaSalas", x, y, w, h, listaSalas, alturaItem, function(item, i, x, y, w, h, hover, selecionado)
        if hover then
            UI.retangulo(x, y, w, h, UI.cor("cardHover"))
        end
        if selecionado then
            UI.retangulo(x, y, w, h, UI.cor("destaque"), 4)
        end
        UI.texto(item.nome, x + 10, y + 5, w - 20, h - 10, UI.cor("texto"))
    end)

    if indiceClicado then
        local sala = listaSalas[indiceClicado]
        Rede.enviar("pvp_salas:pegarNome", function(nome)
    if sala.dono == nome then
        if UI.botao("excluirSala", "Excluir", x + w - 100, y + h - 30, 90, 20, "perigo") then
            Rede.enviar("pvp_salas:deletarSala", sala.id)
        end
    end
    if UI.botao("entrarSala", "Entrar", x + w - 200, y + h - 30, 90, 20, "primario") then
        Rede.enviar("pvp_salas:entrarSala", sala.id)
    end
end)
end
end

-- Função para desenhar a aba de criar sala
function desenharCriarSala(x, y, w, h)
    UI.texto("Criar Nova Sala", x + 10, y + 10, w - 20, 20, UI.cor("texto"), 16, true)
    local nomeSala = UI.campo("nomeSala", x + 10, y + 40, w - 20, 30, "Nome da Sala")
    if UI.botao("criarSala", "Criar Sala", x + w - 100, y + h - 30, 90, 20, "primario") then
        Rede.enviar("pvp_salas:criarSala", nomeSala)
    end
end

-- Função para atualizar a lista de salas
function atualizarSalas(novasSalas)
    salas = novasSalas
end

-- Função para lidar com teclas no painel
function teclasPainel(button, state)
    if button == "escape" and state == "down" then
        fecharPainel()
    end
end

-- Inicialização
addEvent("pvp_salas:abrirMenu", true)
addEventHandler("pvp_salas:abrirMenu", resourceRoot, abrirPainel)
