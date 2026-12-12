#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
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
import org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap as BaseRaceTrackGeographicMapModule
export BaseRaceTrackGeographicMapModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule

type
    AdvancedRTSLayerUtil* = ref object of JObject

proc newAdvancedRTSLayerUtil*(): AdvancedRTSLayerUtil
proc getInstance*(t: typedesc[AdvancedRTSLayerUtil]): AdvancedRTSLayerUtil {.discardable.}
method createFakeRTSLayerHashtable*(this: AdvancedRTSLayerUtil, baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap): ABHashtable {.base, discardable.}

import org/allbinary/game/layer/waypoint/WorkWaypoint as WorkWaypointModule
export WorkWaypointModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/game/layer/RTSLayerUtil as RTSLayerUtilModule
export RTSLayerUtilModule

var AdvancedRTSLayerUtil_instanceValue: AdvancedRTSLayerUtil
var AdvancedRTSLayerUtil_instanceSet = false
var AdvancedRTSLayerUtil_instanceFailed = false
proc instance*(t: typedesc[AdvancedRTSLayerUtil]): AdvancedRTSLayerUtil =
    if not AdvancedRTSLayerUtil_instanceSet:
        AdvancedRTSLayerUtil_instanceSet = true
        try:
            AdvancedRTSLayerUtil_instanceValue = newAdvancedRTSLayerUtil()
        except JException:
            AdvancedRTSLayerUtil_instanceFailed = true
            raise
    elif AdvancedRTSLayerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvancedRTSLayerUtil")
    AdvancedRTSLayerUtil_instanceValue


proc initAdvancedRTSLayerUtil*(this: AdvancedRTSLayerUtil) =
    discard

proc newAdvancedRTSLayerUtil*(): AdvancedRTSLayerUtil =
    result = jnewNamed(AdvancedRTSLayerUtil(), "org.allbinary.game.layer.AdvancedRTSLayerUtil")
    initAdvancedRTSLayerUtil(result)

proc getInstance*(t: typedesc[AdvancedRTSLayerUtil]): AdvancedRTSLayerUtil {.discardable.} =
        return AdvancedRTSLayerUtil.instance

method createFakeRTSLayerHashtable*(this: AdvancedRTSLayerUtil, baseRaceTrackGeographicMap: BaseRaceTrackGeographicMap): ABHashtable {.base, discardable.} =
        let hashtable: ABHashtable = RTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap)
        hashtable.put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance().getAt(50))
        return hashtable

when defined(jStaticCheck):
    proc jStaticCheckAdvancedRTSLayerUtil() {.used.} =
        discard AdvancedRTSLayerUtil.getInstance()
        discard AdvancedRTSLayerUtil.instance


when defined(jClinits):
    proc jclinitAdvancedRTSLayerUtil*() =
        discard AdvancedRTSLayerUtil.instance


