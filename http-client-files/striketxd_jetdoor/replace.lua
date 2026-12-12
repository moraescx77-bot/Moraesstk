function replaceModel()

txd_a51jdrx = engineLoadTXD ( "data/a51jdrx.txd" )
engineImportTXD ( txd_a51jdrx, 3095 )



end
addEventHandler ( "onClientResourceStart", getResourceRootElement(getThisResource()), replaceModel)
addCommandHandler ( "reloadcar", replaceModel )