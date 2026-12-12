#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/input/LayerPositionFinderInterface as LayerPositionFinderInterfaceModule
export LayerPositionFinderInterfaceModule

type
    RTSGameLayerPositionFinder* = ref object of LayerPositionFinderInterface

proc newRTSGameLayerPositionFinder*(): RTSGameLayerPositionFinder
proc initRTSGameLayerPositionFinder*(this: RTSGameLayerPositionFinder)
proc getInstance*(t: typedesc[RTSGameLayerPositionFinder]): RTSGameLayerPositionFinder {.discardable.}
method getLayerInterface*(this: RTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.}

import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule

var RTSGameLayerPositionFinder_instanceValue: RTSGameLayerPositionFinder
var RTSGameLayerPositionFinder_instanceSet = false
var RTSGameLayerPositionFinder_instanceFailed = false
proc instance*(t: typedesc[RTSGameLayerPositionFinder]): RTSGameLayerPositionFinder =
    if not RTSGameLayerPositionFinder_instanceSet:
        RTSGameLayerPositionFinder_instanceSet = true
        try:
            RTSGameLayerPositionFinder_instanceValue = newRTSGameLayerPositionFinder()
        except JException:
            RTSGameLayerPositionFinder_instanceFailed = true
            raise
    elif RTSGameLayerPositionFinder_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSGameLayerPositionFinder")
    RTSGameLayerPositionFinder_instanceValue


proc getInstance*(t: typedesc[RTSGameLayerPositionFinder]): RTSGameLayerPositionFinder {.discardable.} =
        return RTSGameLayerPositionFinder.instance

proc initRTSGameLayerPositionFinder*(this: RTSGameLayerPositionFinder) =
        discard
        discard

proc newRTSGameLayerPositionFinder*(): RTSGameLayerPositionFinder =
    result = jnewNamed(RTSGameLayerPositionFinder(), "org.allbinary.game.input.RTSGameLayerPositionFinder")
    initRTSGameLayerPositionFinder(result)

method getLayerInterface*(this: RTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.} =
        return DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)

when defined(jStaticCheck):
    proc jStaticCheckRTSGameLayerPositionFinder() {.used.} =
        discard RTSGameLayerPositionFinder.getInstance()
        discard RTSGameLayerPositionFinder.instance


when defined(jClinits):
    proc jclinitRTSGameLayerPositionFinder*() =
        discard RTSGameLayerPositionFinder.instance


