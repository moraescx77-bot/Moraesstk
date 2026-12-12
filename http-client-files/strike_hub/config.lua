-- STRIKE HUB — teleportes por comando (sem NPCs) e o galpão "Desce e Quebra"
-- Para adicionar um destino: copie uma linha de HubConfig.destinos. 'pos' = {x, y, z, rotação}, 'int' = interior.

HubConfig = {}

HubConfig.cooldown = 4000                          -- ms entre teleportes
HubConfig.galpao = {1155.0, -1334.5, 13.3, 270}    -- dentro do galpão, logo depois da porta

HubConfig.destinos = {
    {cmd = 'arena1',  nome = 'ARENA BLOODBOWL', int = 15, pos = {-1394.20, 987.62, 1023.96, 90}},
    {cmd = 'arena2',  nome = 'ARENA 8-TRACK',   int = 7,  pos = {-1395.96, -208.20, 1051.17, 0}},
    {cmd = 'arena3',  nome = 'ARENA RC',        int = 10, pos = {-975.97, 1060.98, 1345.67, 90}},
    {cmd = 'liberty', nome = 'LIBERTY CITY',    int = 1,  pos = {-750.80, 491.00, 1371.70, 0}},
    {cmd = 'predio',  nome = 'PRÉDIO LS',       int = 0,  pos = {1544.50, -1353.50, 329.50, 0}},
}
