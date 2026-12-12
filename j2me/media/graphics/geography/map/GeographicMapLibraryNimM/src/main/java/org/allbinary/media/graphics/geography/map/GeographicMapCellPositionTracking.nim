#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvasInterface as AllBinaryGameCanvasInterfaceModule
export AllBinaryGameCanvasInterfaceModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCellPositionTracking* = ref object of JObject
        currentGeographicMapCellPosition*: GeographicMapCellPosition
        previousGeographicMapCellPosition*: GeographicMapCellPosition
        newGeographicMapCellPosition*: GeographicMapCellPosition
        currentCellType*: GeographicMapCellType

proc newGeographicMapCellPositionTracking*(): GeographicMapCellPositionTracking
proc initGeographicMapCellPositionTracking*(this: GeographicMapCellPositionTracking)
method getCurrentOverCellType*(this: GeographicMapCellPositionTracking, geographicMap: BasicGeographicMap): GeographicMapCellType {.base, discardable.}
method updateStart*(this: GeographicMapCellPositionTracking, gameCanvasInterface: AllBinaryGameCanvasInterface, layer: AllBinaryLayer): bool {.base, discardable.}
method updateEnd*(this: GeographicMapCellPositionTracking): bool {.base, discardable.}
method getPreviousGeographicMapCellPosition*(this: GeographicMapCellPositionTracking): GeographicMapCellPosition {.base, discardable.}
method getCurrentGeographicMapCellPosition*(this: GeographicMapCellPositionTracking): GeographicMapCellPosition {.base, discardable.}

import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionTracking(this: GeographicMapCellPositionTracking) =
    this.currentGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.newGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    this.currentCellType = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE
    discard

proc initGeographicMapCellPositionTracking*(this: GeographicMapCellPositionTracking) =
        this.initFieldsGeographicMapCellPositionTracking()
        discard

proc newGeographicMapCellPositionTracking*(): GeographicMapCellPositionTracking =
    result = jnewNamed(GeographicMapCellPositionTracking(), "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking")
    initGeographicMapCellPositionTracking(result)

method getCurrentOverCellType*(this: GeographicMapCellPositionTracking, geographicMap: BasicGeographicMap): GeographicMapCellType {.base, discardable.} =
        let geographicMapCellPosition: GeographicMapCellPosition = this.currentGeographicMapCellPosition
        if geographicMapCellPosition != this.previousGeographicMapCellPosition:
            this.currentCellType = geographicMap.getCellTypeAt(geographicMapCellPosition)
        return this.currentCellType

method updateStart*(this: GeographicMapCellPositionTracking, gameCanvasInterface: AllBinaryGameCanvasInterface, layer: AllBinaryLayer): bool {.base, discardable.} =
        if (not jSame(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(gameCanvasInterface.getLayerManager()))
            let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            this.newGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP() +% layer.getHalfWidth(), layer.getYP() +% layer.getHalfHeight())
            if this.newGeographicMapCellPosition != this.currentGeographicMapCellPosition:
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition
                return true
        return false

method updateEnd*(this: GeographicMapCellPositionTracking): bool {.base, discardable.} =
        if this.currentGeographicMapCellPosition != this.previousGeographicMapCellPosition:
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition
            return true
        return false

method getPreviousGeographicMapCellPosition*(this: GeographicMapCellPositionTracking): GeographicMapCellPosition {.base, discardable.} =
        return this.previousGeographicMapCellPosition

method getCurrentGeographicMapCellPosition*(this: GeographicMapCellPositionTracking): GeographicMapCellPosition {.base, discardable.} =
        return this.currentGeographicMapCellPosition

