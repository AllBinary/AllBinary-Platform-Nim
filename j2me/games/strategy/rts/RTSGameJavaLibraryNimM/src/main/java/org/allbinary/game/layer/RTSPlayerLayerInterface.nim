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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHudCompositeInterface as GameNotificationHudCompositeInterfaceModule
export GameNotificationHudCompositeInterfaceModule
import org/allbinary/game/input/BuildMenuCompositeInterface as BuildMenuCompositeInterfaceModule
export BuildMenuCompositeInterfaceModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface as DestroyedEventListenerInterfaceModule
export DestroyedEventListenerInterfaceModule
import org/allbinary/game/input/PlayerGameInputCompositeInterface as PlayerGameInputCompositeInterfaceModule
export PlayerGameInputCompositeInterfaceModule
import org/allbinary/game/tick/TickableInterface as TickableInterfaceModule
export TickableInterfaceModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/PlayerOwnedRTSLayers as PlayerOwnedRTSLayersModule
export PlayerOwnedRTSLayersModule

type
    RTSPlayerLayerInterface* = ref object of GameNotificationHudCompositeInterface

converter jAsBuildMenuCompositeInterface*(value: RTSPlayerLayerInterface): BuildMenuCompositeInterface = cast[BuildMenuCompositeInterface](value)
converter jAsPlayerGameInputCompositeInterface*(value: RTSPlayerLayerInterface): PlayerGameInputCompositeInterface = cast[PlayerGameInputCompositeInterface](value)
converter jAsGameInputInterface*(value: RTSPlayerLayerInterface): GameInputInterface = cast[GameInputInterface](value)
converter jAsNamedInterface*(value: RTSPlayerLayerInterface): NamedInterface = cast[NamedInterface](value)
converter jAsDestroyedEventListenerInterface*(value: RTSPlayerLayerInterface): DestroyedEventListenerInterface = cast[DestroyedEventListenerInterface](value)
converter jAsEventListenerInterface*(value: RTSPlayerLayerInterface): EventListenerInterface = cast[EventListenerInterface](value)
converter jAsTickableInterface*(value: RTSPlayerLayerInterface): TickableInterface = cast[TickableInterface](value)
converter jAsPathFindingLayerInterface*(value: RTSPlayerLayerInterface): PathFindingLayerInterface = cast[PathFindingLayerInterface](value)
converter jAsWaypointLayerInterface*(value: RTSPlayerLayerInterface): WaypointLayerInterface = cast[WaypointLayerInterface](value)
converter jAsGameKeyEventSourceInterface*(value: RTSPlayerLayerInterface): GameKeyEventSourceInterface = cast[GameKeyEventSourceInterface](value)
converter jAsGroupInterfaceCompositeInterface*(value: RTSPlayerLayerInterface): GroupInterfaceCompositeInterface = cast[GroupInterfaceCompositeInterface](value)
converter jAsDestroyableInterface*(value: RTSPlayerLayerInterface): DestroyableInterface = cast[DestroyableInterface](value)
proc newRTSPlayerLayerInterface*(): RTSPlayerLayerInterface = RTSPlayerLayerInterface()



method getCapital*(this: RTSPlayerLayerInterface): Capital {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCapital")

method getRTSFormInput*(this: RTSPlayerLayerInterface): RTSFormInput {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRTSFormInput")

method add*(this: RTSPlayerLayerInterface, sound: Sound) {.base.} =
        raise newJException("AbstractMethodError", "add")

method getPlayerOwnedRTSLayers*(this: RTSPlayerLayerInterface): PlayerOwnedRTSLayers {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPlayerOwnedRTSLayers")

method implmentsArtificialIntelligenceCompositeInterface*(this: RTSPlayerLayerInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "implmentsArtificialIntelligenceCompositeInterface")

