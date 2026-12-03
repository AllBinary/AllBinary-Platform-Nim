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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/GameType as GameTypeModule
export GameTypeModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers as AdvancedPlayerOwnedRTSLayersModule
export AdvancedPlayerOwnedRTSLayersModule

type
    AdvancedRTSPlayerLayerInterface* = ref object of RTSPlayerLayerInterface

proc newAdvancedRTSPlayerLayerInterface*(): AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface()



method getAdvancedPlayerOwnedRTSLayers*(this: AdvancedRTSPlayerLayerInterface): AdvancedPlayerOwnedRTSLayers {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAdvancedPlayerOwnedRTSLayers")

method isLocalPlayer*(this: AdvancedRTSPlayerLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isLocalPlayer")

method getGameType*(this: AdvancedRTSPlayerLayerInterface): GameType {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGameType")

method getDecalBasicColor*(this: AdvancedRTSPlayerLayerInterface): BasicColor {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDecalBasicColor")

