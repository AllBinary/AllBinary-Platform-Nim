#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapInterface as RaceTrackGeographicMapInterfaceModule
export RaceTrackGeographicMapInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule

type
    NullRaceTrackGeographicMap* = ref object of RaceTrackGeographicMapInterface

proc newNullRaceTrackGeographicMap*(): NullRaceTrackGeographicMap
method getId*(this: NullRaceTrackGeographicMap): int32 {.discardable.}
method getName*(this: NullRaceTrackGeographicMap): string {.discardable.}
method reset*(this: NullRaceTrackGeographicMap)
method getAllBinaryTiledLayer*(this: NullRaceTrackGeographicMap): AllBinaryTiledLayer {.discardable.}
method getCellPositionsAt*(this: NullRaceTrackGeographicMap, layer: Layer, currentCellPositionArray: JArray[JArray[GeographicMapCellPosition]], cellPositionArray: JArray[JArray[GeographicMapCellPosition]]): bool {.discardable.}
method getCellPositionAtXY*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.}
method getCellPositionAtXYNoThrow*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.}
method getCellTypeFromMapCellTypeInt*(this: NullRaceTrackGeographicMap, cellTypeId: int32): int32 {.discardable.}
method getCellTypeAtXY*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellType {.discardable.}
method getCellTypeAt*(this: NullRaceTrackGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.}
method getGeographicMapCellPositionFactory*(this: NullRaceTrackGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.}
method getGeographicMapCellPositionFactoryInterface*(this: NullRaceTrackGeographicMap): GeographicMapCellPositionFactoryInterface {.discardable.}
method getForegroundBasicColor*(this: NullRaceTrackGeographicMap): BasicColor {.discardable.}
method getBackgroundBasicColor*(this: NullRaceTrackGeographicMap): BasicColor {.discardable.}
method getRaceTrackInfo*(this: NullRaceTrackGeographicMap): RaceTrackInfo {.discardable.}
method setRaceTrackInfo*(this: NullRaceTrackGeographicMap, aRaceTrackInfo: RaceTrackInfo)
method getRaceTrackData*(this: NullRaceTrackGeographicMap): RaceTrackData {.discardable.}
method setRaceTrackData*(this: NullRaceTrackGeographicMap, raceTrackData: RaceTrackData)


var NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticValue: NullRaceTrackGeographicMap
var NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticSet = false
var NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticFailed = false
proc NULL_RACE_TRACK_GEOGRAPHIC_MAPStatic*(t: typedesc[NullRaceTrackGeographicMap]): NullRaceTrackGeographicMap =
    if not NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticSet:
        NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticSet = true
        try:
            NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticValue = newNullRaceTrackGeographicMap()
        except JException:
            NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticFailed = true
            raise
    elif NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRaceTrackGeographicMap")
    NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPStaticValue


proc initNullRaceTrackGeographicMap*(this: NullRaceTrackGeographicMap) =
    discard

proc newNullRaceTrackGeographicMap*(): NullRaceTrackGeographicMap =
    result = jnewNamed(NullRaceTrackGeographicMap(), "org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap")
    initNullRaceTrackGeographicMap(result)

method getId*(this: NullRaceTrackGeographicMap): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getName*(this: NullRaceTrackGeographicMap): string {.discardable.} =
        raise newJException("RuntimeException", "")

method reset*(this: NullRaceTrackGeographicMap) =
        raise newJException("RuntimeException", "")

method getAllBinaryTiledLayer*(this: NullRaceTrackGeographicMap): AllBinaryTiledLayer {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellPositionsAt*(this: NullRaceTrackGeographicMap, layer: Layer, currentCellPositionArray: JArray[JArray[GeographicMapCellPosition]], cellPositionArray: JArray[JArray[GeographicMapCellPosition]]): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellPositionAtXY*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellPositionAtXYNoThrow*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellTypeFromMapCellTypeInt*(this: NullRaceTrackGeographicMap, cellTypeId: int32): int32 {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellTypeAtXY*(this: NullRaceTrackGeographicMap, x: int32, y: int32): GeographicMapCellType {.discardable.} =
        raise newJException("RuntimeException", "")

method getCellTypeAt*(this: NullRaceTrackGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellType {.discardable.} =
        raise newJException("RuntimeException", "")

method getGeographicMapCellPositionFactory*(this: NullRaceTrackGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.} =
        raise newJException("RuntimeException", "")

method getGeographicMapCellPositionFactoryInterface*(this: NullRaceTrackGeographicMap): GeographicMapCellPositionFactoryInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getForegroundBasicColor*(this: NullRaceTrackGeographicMap): BasicColor {.discardable.} =
        raise newJException("RuntimeException", "")

method getBackgroundBasicColor*(this: NullRaceTrackGeographicMap): BasicColor {.discardable.} =
        raise newJException("RuntimeException", "")

method getRaceTrackInfo*(this: NullRaceTrackGeographicMap): RaceTrackInfo {.discardable.} =
        raise newJException("RuntimeException", "")

method setRaceTrackInfo*(this: NullRaceTrackGeographicMap, aRaceTrackInfo: RaceTrackInfo) =
        raise newJException("RuntimeException", "")

method getRaceTrackData*(this: NullRaceTrackGeographicMap): RaceTrackData {.discardable.} =
        raise newJException("RuntimeException", "")

method setRaceTrackData*(this: NullRaceTrackGeographicMap, raceTrackData: RaceTrackData) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckNullRaceTrackGeographicMap() {.used.} =
        discard NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAPStatic


when defined(jClinits):
    proc jclinitNullRaceTrackGeographicMap*() =
        discard NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAPStatic


