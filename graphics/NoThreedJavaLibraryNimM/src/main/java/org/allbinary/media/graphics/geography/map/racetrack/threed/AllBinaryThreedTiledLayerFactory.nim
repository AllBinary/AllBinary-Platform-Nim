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
# package org.allbinary.media.graphics.geography.map.racetrack.threed

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule

type
    AllBinaryThreedTiledLayerFactory* = ref object of JObject

proc newAllBinaryThreedTiledLayerFactory*(): AllBinaryThreedTiledLayerFactory
proc getInstance*(t: typedesc[AllBinaryThreedTiledLayerFactory]): AllBinaryThreedTiledLayerFactory {.discardable.}
method getInstance*(this: AllBinaryThreedTiledLayerFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.base, discardable.}


var AllBinaryThreedTiledLayerFactory_instanceValue: AllBinaryThreedTiledLayerFactory
var AllBinaryThreedTiledLayerFactory_instanceSet = false
var AllBinaryThreedTiledLayerFactory_instanceFailed = false
proc instance*(t: typedesc[AllBinaryThreedTiledLayerFactory]): AllBinaryThreedTiledLayerFactory =
    if not AllBinaryThreedTiledLayerFactory_instanceSet:
        AllBinaryThreedTiledLayerFactory_instanceSet = true
        try:
            AllBinaryThreedTiledLayerFactory_instanceValue = newAllBinaryThreedTiledLayerFactory()
        except JException:
            AllBinaryThreedTiledLayerFactory_instanceFailed = true
            raise
    elif AllBinaryThreedTiledLayerFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllBinaryThreedTiledLayerFactory")
    AllBinaryThreedTiledLayerFactory_instanceValue


proc initAllBinaryThreedTiledLayerFactory*(this: AllBinaryThreedTiledLayerFactory) =
    discard

proc newAllBinaryThreedTiledLayerFactory*(): AllBinaryThreedTiledLayerFactory =
    result = jnewNamed(AllBinaryThreedTiledLayerFactory(), "org.allbinary.media.graphics.geography.map.racetrack.threed.AllBinaryThreedTiledLayerFactory")
    initAllBinaryThreedTiledLayerFactory(result)

proc getInstance*(t: typedesc[AllBinaryThreedTiledLayerFactory]): AllBinaryThreedTiledLayerFactory {.discardable.} =
        return AllBinaryThreedTiledLayerFactory.instance

method getInstance*(this: AllBinaryThreedTiledLayerFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData): AllBinaryTiledLayer {.base, discardable.} =
        raise newJException("Exception", "No Threed")

when defined(jStaticCheck):
    proc jStaticCheckAllBinaryThreedTiledLayerFactory() {.used.} =
        discard AllBinaryThreedTiledLayerFactory.getInstance()
        discard AllBinaryThreedTiledLayerFactory.instance


when defined(jClinits):
    proc jclinitAllBinaryThreedTiledLayerFactory*() =
        discard AllBinaryThreedTiledLayerFactory.instance


