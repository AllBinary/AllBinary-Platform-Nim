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
import org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior as MultiGeographicMapBehaviorModule
export MultiGeographicMapBehaviorModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/game/terrain/BasicTerrainInfo as BasicTerrainInfoModule
export BasicTerrainInfoModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/game/behavior/topview/TopViewCharacterBehavior as TopViewCharacterBehaviorModule
export TopViewCharacterBehaviorModule

type
    NonPlayerTopViewCharacterBehavior* = ref object of TopViewCharacterBehavior
        geographicMapBehavior*: MultiGeographicMapBehavior
        CLIFF*: BasicTerrainInfo

proc newNonPlayerTopViewCharacterBehavior*(): NonPlayerTopViewCharacterBehavior
method terrainEvent*(this: NonPlayerTopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method terrainMove*(this: NonPlayerTopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32)

import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/game/terrain/TerrainEvent as TerrainEventModule
export TerrainEventModule
import org/allbinary/game/terrain/TerrainEventCircularStaticPool as TerrainEventCircularStaticPoolModule
export TerrainEventCircularStaticPoolModule
import org/allbinary/game/terrain/TerrainEventHandler as TerrainEventHandlerModule
export TerrainEventHandlerModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsNonPlayerTopViewCharacterBehavior(this: NonPlayerTopViewCharacterBehavior) =
    this.geographicMapBehavior = newMultiGeographicMapBehavior()
    this.CLIFF = newBasicTerrainInfo(AngleFactory.getInstance().DOWN)
    discard

proc initNonPlayerTopViewCharacterBehavior*(this: NonPlayerTopViewCharacterBehavior) =
    initTopViewCharacterBehavior(this)
    this.initFieldsNonPlayerTopViewCharacterBehavior()

proc newNonPlayerTopViewCharacterBehavior*(): NonPlayerTopViewCharacterBehavior =
    result = jnewNamed(NonPlayerTopViewCharacterBehavior(), "org.allbinary.game.behavior.topview.NonPlayerTopViewCharacterBehavior")
    initNonPlayerTopViewCharacterBehavior(result)

method terrainEvent*(this: NonPlayerTopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        let maxColumns: int32 = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns()
        if geographicMapCellPosition.getColumn() > 0 and geographicMapCellPosition.getColumn() < maxColumns:
            var nextTerrainGeographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
            let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory()
            if (jSame(direction, DirectionFactory.getInstance().LEFT)):
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() -% 1, geographicMapCellPosition.getRow())
                discard
            elif (jSame(direction, DirectionFactory.getInstance().RIGHT)):
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() +% 1, geographicMapCellPosition.getRow())
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (not hasSolidBlock):
                let terrainEvent: TerrainEvent = TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF)
                TerrainEventHandler.getInstance(layer).fireEvent(terrainEvent)

method terrainMove*(this: NonPlayerTopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) =
        layer.moveDXY(x, y)

when declared(newNonPlayerTopViewCharacterBehaviorHook0):
    newNonPlayerTopViewCharacterBehaviorHook0 = proc (): TopViewCharacterBehavior = newNonPlayerTopViewCharacterBehavior()

