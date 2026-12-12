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
    NullRTSGameLayerPositionFinder* = ref object of LayerPositionFinderInterface

proc newNullRTSGameLayerPositionFinder*(): NullRTSGameLayerPositionFinder
proc initNullRTSGameLayerPositionFinder*(this: NullRTSGameLayerPositionFinder)
proc getInstance*(t: typedesc[NullRTSGameLayerPositionFinder]): NullRTSGameLayerPositionFinder {.discardable.}
method getLayerInterface*(this: NullRTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.}

import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule

var NullRTSGameLayerPositionFinder_instanceValue: NullRTSGameLayerPositionFinder
var NullRTSGameLayerPositionFinder_instanceSet = false
var NullRTSGameLayerPositionFinder_instanceFailed = false
proc instance*(t: typedesc[NullRTSGameLayerPositionFinder]): NullRTSGameLayerPositionFinder =
    if not NullRTSGameLayerPositionFinder_instanceSet:
        NullRTSGameLayerPositionFinder_instanceSet = true
        try:
            NullRTSGameLayerPositionFinder_instanceValue = newNullRTSGameLayerPositionFinder()
        except JException:
            NullRTSGameLayerPositionFinder_instanceFailed = true
            raise
    elif NullRTSGameLayerPositionFinder_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRTSGameLayerPositionFinder")
    NullRTSGameLayerPositionFinder_instanceValue


proc getInstance*(t: typedesc[NullRTSGameLayerPositionFinder]): NullRTSGameLayerPositionFinder {.discardable.} =
        return NullRTSGameLayerPositionFinder.instance

proc initNullRTSGameLayerPositionFinder*(this: NullRTSGameLayerPositionFinder) =
        discard
        discard

proc newNullRTSGameLayerPositionFinder*(): NullRTSGameLayerPositionFinder =
    result = jnewNamed(NullRTSGameLayerPositionFinder(), "org.allbinary.game.input.form.NullRTSGameLayerPositionFinder")
    initNullRTSGameLayerPositionFinder(result)

method getLayerInterface*(this: NullRTSGameLayerPositionFinder, geographicMapCellPosition: GeographicMapCellPosition): AllBinaryLayer {.discardable.} =
        var layerInterface: AllBinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(geographicMapCellPosition)
        return layerInterface

when defined(jStaticCheck):
    proc jStaticCheckNullRTSGameLayerPositionFinder() {.used.} =
        discard NullRTSGameLayerPositionFinder.getInstance()
        discard NullRTSGameLayerPositionFinder.instance


when defined(jClinits):
    proc jclinitNullRTSGameLayerPositionFinder*() =
        discard NullRTSGameLayerPositionFinder.instance


