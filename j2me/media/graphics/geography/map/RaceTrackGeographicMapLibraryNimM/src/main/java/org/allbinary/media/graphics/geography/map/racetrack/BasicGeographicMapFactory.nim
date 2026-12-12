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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule
import org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface as AllBinaryTiledLayerFactoryInterfaceModule
export AllBinaryTiledLayerFactoryInterfaceModule

type
    BasicGeographicMapFactory* = ref object of JObject

proc newBasicGeographicMapFactory*(): BasicGeographicMapFactory
method getInstance*(this: BasicGeographicMapFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BasicGeographicMap {.base, discardable.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory as GeographicMapCellPositionBaseFactoryModule
export GeographicMapCellPositionBaseFactoryModule


proc initBasicGeographicMapFactory*(this: BasicGeographicMapFactory) =
    discard

proc newBasicGeographicMapFactory*(): BasicGeographicMapFactory =
    result = jnewNamed(BasicGeographicMapFactory(), "org.allbinary.media.graphics.geography.map.racetrack.BasicGeographicMapFactory")
    initBasicGeographicMapFactory(result)

method getInstance*(this: BasicGeographicMapFactory, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory: GeographicMapCellTypeFactory): BasicGeographicMap {.base, discardable.} =
        return newBasicGeographicMap(SmallIntegerSingletonFactory.getInstance().getAt(raceTrackInfo.getId().intValue() +% 100 +% 1), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayerFactoryInterface.getMiniInstance(raceTrackData), BasicColorFactory.getInstance().CLEAR_COLOR, BasicColorFactory.getInstance().CLEAR_COLOR, geographicMapCellPositionFactoryInterface, newGeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory)

