#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/LayerPositionFinderInterface as LayerPositionFinderInterfaceModule
export LayerPositionFinderInterfaceModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    AdvancedRTSGameLayerPositionFinder* = ref object of LayerPositionFinderInterface

proc newAdvancedRTSGameLayerPositionFinder*(): AdvancedRTSGameLayerPositionFinder
proc initAdvancedRTSGameLayerPositionFinder*(this: AdvancedRTSGameLayerPositionFinder)
proc getInstance*(t: typedesc[AdvancedRTSGameLayerPositionFinder]): AdvancedRTSGameLayerPositionFinder {.discardable.}
method getLayerInterface*(this: AdvancedRTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.}

import org/allbinary/game/layer/waypoint/WaypointCellPositionHistory as WaypointCellPositionHistoryModule
export WaypointCellPositionHistoryModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule

var AdvancedRTSGameLayerPositionFinder_instanceValue: AdvancedRTSGameLayerPositionFinder
var AdvancedRTSGameLayerPositionFinder_instanceSet = false
var AdvancedRTSGameLayerPositionFinder_instanceFailed = false
proc instance*(t: typedesc[AdvancedRTSGameLayerPositionFinder]): AdvancedRTSGameLayerPositionFinder =
    if not AdvancedRTSGameLayerPositionFinder_instanceSet:
        AdvancedRTSGameLayerPositionFinder_instanceSet = true
        try:
            AdvancedRTSGameLayerPositionFinder_instanceValue = newAdvancedRTSGameLayerPositionFinder()
        except JException:
            AdvancedRTSGameLayerPositionFinder_instanceFailed = true
            raise
    elif AdvancedRTSGameLayerPositionFinder_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvancedRTSGameLayerPositionFinder")
    AdvancedRTSGameLayerPositionFinder_instanceValue


proc getInstance*(t: typedesc[AdvancedRTSGameLayerPositionFinder]): AdvancedRTSGameLayerPositionFinder {.discardable.} =
        return AdvancedRTSGameLayerPositionFinder.instance

proc initAdvancedRTSGameLayerPositionFinder*(this: AdvancedRTSGameLayerPositionFinder) =
        discard
        discard

proc newAdvancedRTSGameLayerPositionFinder*(): AdvancedRTSGameLayerPositionFinder =
    result = jnewNamed(AdvancedRTSGameLayerPositionFinder(), "org.allbinary.game.input.form.AdvancedRTSGameLayerPositionFinder")
    initAdvancedRTSGameLayerPositionFinder(result)

method getLayerInterface*(this: AdvancedRTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.} =
        var layerInterface: AllBinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        if (jSame(layerInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER)):
            layerInterface = WaypointCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        return layerInterface

when defined(jStaticCheck):
    proc jStaticCheckAdvancedRTSGameLayerPositionFinder() {.used.} =
        discard AdvancedRTSGameLayerPositionFinder.getInstance()
        discard AdvancedRTSGameLayerPositionFinder.instance


when defined(jClinits):
    proc jclinitAdvancedRTSGameLayerPositionFinder*() =
        discard AdvancedRTSGameLayerPositionFinder.instance


