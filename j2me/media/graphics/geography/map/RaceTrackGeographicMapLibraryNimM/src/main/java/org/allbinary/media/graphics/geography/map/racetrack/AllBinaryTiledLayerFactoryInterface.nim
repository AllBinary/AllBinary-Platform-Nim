# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule

type
    AllBinaryTiledLayerFactoryInterface* = ref object of JObject

proc newAllBinaryTiledLayerFactoryInterface*(): AllBinaryTiledLayerFactoryInterface = AllBinaryTiledLayerFactoryInterface()



method getInstance*(this: AllBinaryTiledLayerFactoryInterface, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getMiniInstance*(this: AllBinaryTiledLayerFactoryInterface, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMiniInstance")

