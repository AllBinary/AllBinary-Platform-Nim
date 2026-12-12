#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule

type
    TopViewCharacterBehavior* = ref object of JObject

proc newTopViewCharacterBehavior*(): TopViewCharacterBehavior
method terrainEvent*(this: TopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method terrainMove*(this: TopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) {.base.}
method hasSolidBlock*(this: TopViewCharacterBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.}

import org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellTypeFactory as BasicTopViewGeographicMapCellTypeFactoryModule
export BasicTopViewGeographicMapCellTypeFactoryModule


proc initTopViewCharacterBehavior*(this: TopViewCharacterBehavior) =
    discard

proc newTopViewCharacterBehavior*(): TopViewCharacterBehavior =
    result = jnewNamed(TopViewCharacterBehavior(), "org.allbinary.game.behavior.topview.TopViewCharacterBehavior")
    initTopViewCharacterBehavior(result)

method terrainEvent*(this: TopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        discard

method terrainMove*(this: TopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) {.base.} =
        discard

method hasSolidBlock*(this: TopViewCharacterBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.} =
        let size: int32 = geographicMapInterfaceArray.length
        var basicTopViewGeographicMapCellTypeFactory: BasicTopViewGeographicMapCellTypeFactory = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                basicTopViewGeographicMapCellTypeFactory = BasicTopViewGeographicMapCellTypeFactory(JObject(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()))
                if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index]):
                    return true
        return false

