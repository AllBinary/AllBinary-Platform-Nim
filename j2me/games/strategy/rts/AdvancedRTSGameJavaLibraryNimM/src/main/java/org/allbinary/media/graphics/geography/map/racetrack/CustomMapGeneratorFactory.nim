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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory as CustomMapGeneratorBaseFactoryModule
export CustomMapGeneratorBaseFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase as CustomMapGeneratorBaseModule
export CustomMapGeneratorBaseModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule

type
    CustomMapGeneratorFactory* = ref object of CustomMapGeneratorBaseFactory

proc newCustomMapGeneratorFactory*(): CustomMapGeneratorFactory
method create*(this: CustomMapGeneratorFactory, raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGeneratorBase {.discardable.}

import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator as CustomMapGeneratorModule
export CustomMapGeneratorModule


proc initCustomMapGeneratorFactory*(this: CustomMapGeneratorFactory) =
    initCustomMapGeneratorBaseFactory(this)

proc newCustomMapGeneratorFactory*(): CustomMapGeneratorFactory =
    result = jnewNamed(CustomMapGeneratorFactory(), "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorFactory")
    initCustomMapGeneratorFactory(result)

method create*(this: CustomMapGeneratorFactory, raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGeneratorBase {.discardable.} =
        return newCustomMapGenerator(raceTrackGeographicMap)

when declared(newCustomMapGeneratorFactoryHook0):
    newCustomMapGeneratorFactoryHook0 = proc (): CustomMapGeneratorBaseFactory = newCustomMapGeneratorFactory()

