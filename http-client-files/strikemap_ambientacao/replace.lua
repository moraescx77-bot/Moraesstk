--[[
   __________ _  __    _______________  ____  ______
  / ____/ __ \ |/ /   / ___/_  __/ __ \/ __ \/ ____/
 / /   / /_/ /   /    \__ \ / / / / / / /_/ / __/   
/ /___/ ____/   |    ___/ // / / /_/ / _, _/ /___   
\____/_/   /_/|_|   /____//_/  \____/_/ |_/_____/   
                                                    
--]]
txd = engineLoadTXD("CPX.txd", 5408 )
engineImportTXD(txd, 5408)
dff = engineLoadDFF("CPX.dff", 5408 )
engineReplaceModel(dff, 5408)
col = engineLoadCOL ( "CPX.col" )
engineReplaceCOL ( col, 5408 )
engineSetModelLODDistance(5408, 500000)

txd = engineLoadTXD("CPX.txd", 5501 )
engineImportTXD(txd, 5501)
dff = engineLoadDFF("CPX1.dff", 5501 )
engineReplaceModel(dff, 5501)
col = engineLoadCOL ( "CPX1.col" )
engineReplaceCOL ( col, 5501 )
engineSetModelLODDistance(5501, 500000)

txd = engineLoadTXD("CPX.txd", 5502 )
engineImportTXD(txd, 5502)
dff = engineLoadDFF("CPX3.dff", 5502 )
engineReplaceModel(dff, 5502)
col = engineLoadCOL ( "CPX3.col" )
engineReplaceCOL ( col, 5502 )
engineSetModelLODDistance(5502, 500000)

txd = engineLoadTXD("CPX.txd", 5503 )
engineImportTXD(txd, 5503)
dff = engineLoadDFF("CPX2.dff", 5503 )
engineReplaceModel(dff, 5503)
col = engineLoadCOL ( "CPX2.col" )
engineReplaceCOL ( col, 5503 )
engineSetModelLODDistance(5503, 500000)