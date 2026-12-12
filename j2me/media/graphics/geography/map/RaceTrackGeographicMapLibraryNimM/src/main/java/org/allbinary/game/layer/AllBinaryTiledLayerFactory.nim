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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface as AllBinaryTiledLayerFactoryInterfaceModule
export AllBinaryTiledLayerFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule

type
    AllBinaryTiledLayerFactory* = ref object of AllBinaryTiledLayerFactoryInterface

proc newAllBinaryTiledLayerFactory*(): AllBinaryTiledLayerFactory
method getInstance*(this: AllBinaryTiledLayerFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.discardable.}
method getMiniInstance*(this: AllBinaryTiledLayerFactory, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.discardable.}

import javax/microedition/lcdui/game/TiledLayer as TiledLayerModule
export TiledLayerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/TiledLayerFactory as TiledLayerFactoryModule
export TiledLayerFactoryModule
import org/allbinary/game/layer/AllBinaryJ2METiledLayer as AllBinaryJ2METiledLayerModule
export AllBinaryJ2METiledLayerModule


proc initAllBinaryTiledLayerFactory*(this: AllBinaryTiledLayerFactory) =
    discard

proc newAllBinaryTiledLayerFactory*(): AllBinaryTiledLayerFactory =
    result = jnewNamed(AllBinaryTiledLayerFactory(), "org.allbinary.game.layer.AllBinaryTiledLayerFactory")
    initAllBinaryTiledLayerFactory(result)

method getInstance*(this: AllBinaryTiledLayerFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.discardable.} =
        var allbinaryTiledLayer: AllBinaryTiledLayer = nil
        let tiledLayer: TiledLayer = newTiledLayerFactory().getInstance(raceTrackData)
        allbinaryTiledLayer = newAllBinaryJ2METiledLayer(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue())
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray())
        return allbinaryTiledLayer

method getMiniInstance*(this: AllBinaryTiledLayerFactory, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.discardable.} =
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let tiledLayer: TiledLayer = newTiledLayerFactory().getMiniInstance(raceTrackData)
        let allbinaryTiledLayer: AllBinaryTiledLayer = newAllBinaryJ2METiledLayer(smallIntegerSingletonFactory.getAt(raceTrackData.getId().intValue() +% 100 +% 1), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue())
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray())
        return allbinaryTiledLayer

