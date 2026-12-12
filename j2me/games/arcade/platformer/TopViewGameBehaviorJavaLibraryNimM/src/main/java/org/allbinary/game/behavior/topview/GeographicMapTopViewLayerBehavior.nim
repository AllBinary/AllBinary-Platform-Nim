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
import org/allbinary/game/physics/velocity/VelocityProperties as VelocityPropertiesModule
export VelocityPropertiesModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/behavior/topview/TopViewGameLayerBehavior as TopViewGameLayerBehaviorModule
export TopViewGameLayerBehaviorModule

type
    GeographicMapTopViewLayerBehavior* = ref object of TopViewGameLayerBehavior

proc newGeographicMapTopViewLayerBehavior*(maxGravityActionIndex: int32): GeographicMapTopViewLayerBehavior
proc initGeographicMapTopViewLayerBehavior*(this: GeographicMapTopViewLayerBehavior, maxGravityActionIndex: int32)
method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.}
method getGeographicMapCellPositionIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.}
method getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPositionList: BasicArrayList, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.}
method gravity*(this: GeographicMapTopViewLayerBehavior, velocityProperties: VelocityProperties, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method left*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) {.base.}
method move*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): bool {.base, discardable.}
method moveAndLand*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32) {.base.}
method right*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) {.base.}
method hasSolidBlock*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.}
method isOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.}

import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellTypeFactory as BasicTopViewGeographicMapCellTypeFactoryModule
export BasicTopViewGeographicMapCellTypeFactoryModule


proc initGeographicMapTopViewLayerBehavior*(this: GeographicMapTopViewLayerBehavior, maxGravityActionIndex: int32) =
        initTopViewGameLayerBehavior(this, maxGravityActionIndex)

proc newGeographicMapTopViewLayerBehavior*(maxGravityActionIndex: int32): GeographicMapTopViewLayerBehavior =
    result = jnewNamed(GeographicMapTopViewLayerBehavior(), "org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior")
    initGeographicMapTopViewLayerBehavior(result, maxGravityActionIndex)

method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method getGeographicMapCellPositionIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.} =
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPositionList: BasicArrayList, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.} =
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method gravity*(this: GeographicMapTopViewLayerBehavior, velocityProperties: VelocityProperties, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        discard

method left*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) {.base.} =
        discard

method move*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): bool {.base, discardable.} =
        return false

method moveAndLand*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32) {.base.} =
        discard

method right*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) {.base.} =
        discard

method hasSolidBlock*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.} =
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

method isOffMap*(this: GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType]): bool {.base, discardable.} =
        let size: int32 = geographicMapInterfaceArray.length
        var basicTopViewGeographicMapCellTypeFactory: BasicTopViewGeographicMapCellTypeFactory = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                basicTopViewGeographicMapCellTypeFactory = BasicTopViewGeographicMapCellTypeFactory(JObject(geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()))
                if basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index]):
                    return true
        return false

when declared(newGeographicMapTopViewLayerBehaviorHook1):
    newGeographicMapTopViewLayerBehaviorHook1 = proc (maxGravityActionIndex: int32): TopViewGameLayerBehavior = newGeographicMapTopViewLayerBehavior(maxGravityActionIndex)

