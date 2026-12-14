-- Configurações compartilhadas entre client e server

-- Versão do sistema de salas de PvP
local CONFIG = {
    VERSION = "1.0",
    
    -- Tempo de espera em ms entre as atualizações de salas
    UPDATE_INTERVAL = 5000,
    
    -- Número máximo de salas que podem ser criadas
    MAX_SALAS = 100,
    
    -- Número máximo de jogadores por sala
    MAX_PLAYERS_PER_SALA = 10,
    
    -- Prefixo para nomes de salas
    SALA_PREFIX = "Sala PvP - ",
    
    -- Cores para a interface
    COLORS = {
        BACKGROUND = tocolor(30, 30, 30, 255),
        BORDER = tocolor(50, 50, 50, 255),
        TEXT = tocolor(255, 255, 255, 255),
        TEXT_HIGHLIGHT = tocolor(0, 255, 0, 255),
        BUTTON_PRIMARY = tocolor(0, 123, 255, 255),
        BUTTON_SECONDARY = tocolor(50, 50, 50, 255),
        BUTTON_DANGER = tocolor(255, 0, 0, 255)
    }
}

-- Função para obter a configuração
function getConfig()
    return CONFIG
end
