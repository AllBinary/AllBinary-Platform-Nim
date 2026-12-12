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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/game/TiledLayer as TiledLayerModule
export TiledLayerModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule

type
    TiledLayerFactory* = ref object of JObject

proc newTiledLayerFactory*(): TiledLayerFactory
method getInstance*(this: TiledLayerFactory, raceTrackData: RaceTrackData): TiledLayer {.base, discardable.}
method getMiniInstance*(this: TiledLayerFactory, raceTrackData: RaceTrackData): TiledLayer {.base, discardable.}



proc initTiledLayerFactory*(this: TiledLayerFactory) =
    discard

proc newTiledLayerFactory*(): TiledLayerFactory =
    result = jnewNamed(TiledLayerFactory(), "org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory")
    initTiledLayerFactory(result)

method getInstance*(this: TiledLayerFactory, raceTrackData: RaceTrackData): TiledLayer {.base, discardable.} =
        let mapArray: JArray[JArray[int32]] = raceTrackData.getMapArray()
        return newTiledLayer(mapArray[0].length, mapArray.length, raceTrackData.getTileSetImage(), raceTrackData.getCellWidth(), raceTrackData.getCellHeight())

method getMiniInstance*(this: TiledLayerFactory, raceTrackData: RaceTrackData): TiledLayer {.base, discardable.} =
        let mapArray: JArray[JArray[int32]] = raceTrackData.getMapArray()
        return newTiledLayer(mapArray[0].length, mapArray.length, raceTrackData.getMiniTileSetImage(), raceTrackData.getMiniCellWidth(), raceTrackData.getMiniCellHeight())

