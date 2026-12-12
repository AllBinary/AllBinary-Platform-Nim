#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase as CustomMapGeneratorBaseModule
export CustomMapGeneratorBaseModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule

type
    CustomMapGenerator* = ref object of CustomMapGeneratorBase
        customMapArray*: JArray[JArray[int32]]
        raceTrackGeographicMap*: RaceTrackGeographicMap
        geographicMapCellTypeFactory*: GeographicMapCellTypeFactory
        dropCellPositionHistory*: DropCellPositionHistory

proc newCustomMapGenerator*(raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGenerator
proc initCustomMapGenerator*(this: CustomMapGenerator, raceTrackGeographicMap: RaceTrackGeographicMap)
method copyMapIntoCustomMap*(this: CustomMapGenerator)
method getCustomType*(this: CustomMapGenerator, column: int32, row: int32, currentType: int32): int32 {.discardable.}
method getCustomMapArray*(this: CustomMapGenerator): JArray[JArray[int32]] {.discardable.}

import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/waypoint/WaypointLayer as WaypointLayerModule
export WaypointLayerModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsCustomMapGenerator(this: CustomMapGenerator) =
    
    
    
    this.dropCellPositionHistory = DropCellPositionHistory.getInstance()
    discard

proc initCustomMapGenerator*(this: CustomMapGenerator, raceTrackGeographicMap: RaceTrackGeographicMap) =
        initCustomMapGeneratorBase(this)
        this.initFieldsCustomMapGenerator()
        this.raceTrackGeographicMap = raceTrackGeographicMap
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory()
        let mapArray: JArray[JArray[int32]] = raceTrackGeographicMap.getRaceTrackData().getMapArray()
        let size2: int32 = mapArray[0].length
        this.customMapArray = newJArrayOf[JArray[int32]](mapArray.length, proc (): JArray[int32] = newJArray[int32](size2, default(int32)))
        if mapArray.length != this.customMapArray.length or mapArray[0].length != this.customMapArray[0].length:
            raise newJException("Exception", "Array Incorrect")

proc newCustomMapGenerator*(raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGenerator =
    result = jnewNamed(CustomMapGenerator(), "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator")
    initCustomMapGenerator(result, raceTrackGeographicMap)

method copyMapIntoCustomMap*(this: CustomMapGenerator) =
        var mapArray: JArray[JArray[int32]] = this.raceTrackGeographicMap.getRaceTrackData().getMapArray()
        var startIndex2: int32 = mapArray[0].length -% 1
        block:
            var index: int32 = mapArray.length -% 1
            while index >= 0:
                defer: index = index -% 1
                block:
                    var index2: int32 = startIndex2
                    while index2 >= 0:
                        defer: index2 = index2 -% 1
                        this.customMapArray[index][index2] = this.getCustomType(index2, index, mapArray[index][index2])

method getCustomType*(this: CustomMapGenerator, column: int32, row: int32, currentType: int32): int32 {.discardable.} =
        let emptyType: int32 = this.geographicMapCellTypeFactory.getEmptyType()
        let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory()
        let cellPosition: CellPosition = geographicMapCellPositionFactory.getAt(column, row)
        if this.dropCellPositionHistory.isCellPositionWithDrop(cellPosition):
            let layer: AllBinaryLayer = this.dropCellPositionHistory.getLayerInterface(cellPosition)
            if (jSame(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER)):
                return emptyType
            let rtsLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(layer))
            if (not (rtsLayer.getType() == WaypointLayer.getStaticType())):
                return emptyType
        return currentType

method getCustomMapArray*(this: CustomMapGenerator): JArray[JArray[int32]] {.discardable.} =
        return this.customMapArray

when declared(newCustomMapGeneratorHook1):
    newCustomMapGeneratorHook1 = proc (raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGeneratorBase = newCustomMapGenerator(raceTrackGeographicMap)

