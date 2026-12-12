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
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase as CustomMapGeneratorBaseModule
export CustomMapGeneratorBaseModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap as RaceTrackGeographicMapModule
export RaceTrackGeographicMapModule

type
    CustomMapGeneratorBaseFactory* = ref object of JObject

proc newCustomMapGeneratorBaseFactory*(): CustomMapGeneratorBaseFactory
proc initCustomMapGeneratorBaseFactory*(this: CustomMapGeneratorBaseFactory)
proc getInstance*(t: typedesc[CustomMapGeneratorBaseFactory]): CustomMapGeneratorBaseFactory {.discardable.}
method create*(this: CustomMapGeneratorBaseFactory, raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGeneratorBase {.base, discardable.}


var CustomMapGeneratorBaseFactory_instanceValue: CustomMapGeneratorBaseFactory
var CustomMapGeneratorBaseFactory_instanceSet = false
var CustomMapGeneratorBaseFactory_instanceFailed = false
proc instance*(t: typedesc[CustomMapGeneratorBaseFactory]): CustomMapGeneratorBaseFactory =
    if not CustomMapGeneratorBaseFactory_instanceSet:
        CustomMapGeneratorBaseFactory_instanceSet = true
        try:
            CustomMapGeneratorBaseFactory_instanceValue = newCustomMapGeneratorBaseFactory()
        except JException:
            CustomMapGeneratorBaseFactory_instanceFailed = true
            raise
    elif CustomMapGeneratorBaseFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomMapGeneratorBaseFactory")
    CustomMapGeneratorBaseFactory_instanceValue


proc getInstance*(t: typedesc[CustomMapGeneratorBaseFactory]): CustomMapGeneratorBaseFactory {.discardable.} =
        return CustomMapGeneratorBaseFactory.instance

proc initCustomMapGeneratorBaseFactory*(this: CustomMapGeneratorBaseFactory) =
        discard
        discard

proc newCustomMapGeneratorBaseFactory*(): CustomMapGeneratorBaseFactory =
    result = jnewNamed(CustomMapGeneratorBaseFactory(), "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory")
    initCustomMapGeneratorBaseFactory(result)

method create*(this: CustomMapGeneratorBaseFactory, raceTrackGeographicMap: RaceTrackGeographicMap): CustomMapGeneratorBase {.base, discardable.} =
        return newCustomMapGeneratorBase()

when defined(jStaticCheck):
    proc jStaticCheckCustomMapGeneratorBaseFactory() {.used.} =
        discard CustomMapGeneratorBaseFactory.getInstance()
        discard CustomMapGeneratorBaseFactory.instance


when defined(jClinits):
    proc jclinitCustomMapGeneratorBaseFactory*() =
        discard CustomMapGeneratorBaseFactory.instance


