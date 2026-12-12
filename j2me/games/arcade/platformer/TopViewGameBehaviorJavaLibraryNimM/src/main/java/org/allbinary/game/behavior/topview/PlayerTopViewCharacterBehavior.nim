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
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/behavior/topview/TopViewCharacterBehavior as TopViewCharacterBehaviorModule
export TopViewCharacterBehaviorModule

type
    PlayerTopViewCharacterBehavior* = ref object of TopViewCharacterBehavior
        logUtil*: LogUtil

proc newPlayerTopViewCharacterBehavior*(): PlayerTopViewCharacterBehavior
method terrainEvent*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellPosition: GeographicMapCellPosition)
method terrainMove*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32)
method moveIfOnScreen*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, ax: int32, ay: int32) {.base.}
method isTiledLayerMoveable*(this: PlayerTopViewCharacterBehavior, terrainTiledLayer: AllBinaryTiledLayer, x: int32, y: int32): bool {.base, discardable.}

import org/allbinary/game/tracking/TrackingEventCircularStaticPool as TrackingEventCircularStaticPoolModule
export TrackingEventCircularStaticPoolModule
import org/allbinary/game/tracking/TrackingEventHandler as TrackingEventHandlerModule
export TrackingEventHandlerModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil as BasicGeographicMapUtilModule
export BasicGeographicMapUtilModule


# Java field initializers run after the base initializer
proc initFieldsPlayerTopViewCharacterBehavior(this: PlayerTopViewCharacterBehavior) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPlayerTopViewCharacterBehavior*(this: PlayerTopViewCharacterBehavior) =
    initTopViewCharacterBehavior(this)
    this.initFieldsPlayerTopViewCharacterBehavior()

proc newPlayerTopViewCharacterBehavior*(): PlayerTopViewCharacterBehavior =
    result = jnewNamed(PlayerTopViewCharacterBehavior(), "org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior")
    initPlayerTopViewCharacterBehavior(result)

method terrainEvent*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, direction: Direction, x: int32, y: int32, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellPosition: GeographicMapCellPosition) =
        TrackingEventHandler.getInstance().fireEvent(TrackingEventCircularStaticPool.getInstance().getNextInstance(layer))

method terrainMove*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, geographicMapInterfaceArray: JArray[BasicGeographicMap], x: int32, y: int32) =
        let basicGeographicMapUtil: BasicGeographicMapUtil = BasicGeographicMapUtil.getInstance()
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y)

method moveIfOnScreen*(this: PlayerTopViewCharacterBehavior, layer: AllBinaryLayer, ax: int32, ay: int32) {.base.} =
        discard

method isTiledLayerMoveable*(this: PlayerTopViewCharacterBehavior, terrainTiledLayer: AllBinaryTiledLayer, x: int32, y: int32): bool {.base, discardable.} =
        return (terrainTiledLayer.getXP() +% DisplayInfoSingleton.getInstance().getLastWidth() < terrainTiledLayer.getWidth() or x < 0) and (terrainTiledLayer.getXP() > 0 or x > 0)

when declared(newPlayerTopViewCharacterBehaviorHook0):
    newPlayerTopViewCharacterBehaviorHook0 = proc (): TopViewCharacterBehavior = newPlayerTopViewCharacterBehavior()

