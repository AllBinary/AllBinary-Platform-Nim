#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud as GameNotificationHudModule
export GameNotificationHudModule
import org/allbinary/game/combat/destroy/event/DestroyedEvent as DestroyedEventModule
export DestroyedEventModule
import org/allbinary/game/input/PlayerGameInput as PlayerGameInputModule
export PlayerGameInputModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/audio/Sound as SoundModule
export SoundModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/PlayerOwnedRTSLayers as PlayerOwnedRTSLayersModule
export PlayerOwnedRTSLayersModule

type
    NullRTSLayer* = ref object of NullPathFindingLayer

converter jAsRTSPlayerLayerInterface*(value: NullRTSLayer): RTSPlayerLayerInterface = cast[RTSPlayerLayerInterface](value)
converter jAsGameNotificationHudCompositeInterface*(value: NullRTSLayer): GameNotificationHudCompositeInterface = cast[GameNotificationHudCompositeInterface](value)
converter jAsBuildMenuCompositeInterface*(value: NullRTSLayer): BuildMenuCompositeInterface = cast[BuildMenuCompositeInterface](value)
converter jAsPlayerGameInputCompositeInterface*(value: NullRTSLayer): PlayerGameInputCompositeInterface = cast[PlayerGameInputCompositeInterface](value)
converter jAsGameInputInterface*(value: NullRTSLayer): GameInputInterface = cast[GameInputInterface](value)
converter jAsNamedInterface*(value: NullRTSLayer): NamedInterface = cast[NamedInterface](value)
converter jAsDestroyedEventListenerInterface*(value: NullRTSLayer): DestroyedEventListenerInterface = cast[DestroyedEventListenerInterface](value)
converter jAsEventListenerInterface*(value: NullRTSLayer): EventListenerInterface = cast[EventListenerInterface](value)
converter jAsTickableInterface*(value: NullRTSLayer): TickableInterface = cast[TickableInterface](value)
converter jAsPathFindingLayerInterface*(value: NullRTSLayer): PathFindingLayerInterface = cast[PathFindingLayerInterface](value)
converter jAsWaypointLayerInterface*(value: NullRTSLayer): WaypointLayerInterface = cast[WaypointLayerInterface](value)
converter jAsGameKeyEventSourceInterface*(value: NullRTSLayer): GameKeyEventSourceInterface = cast[GameKeyEventSourceInterface](value)
converter jAsGroupInterfaceCompositeInterface*(value: NullRTSLayer): GroupInterfaceCompositeInterface = cast[GroupInterfaceCompositeInterface](value)
converter jAsDestroyableInterface*(value: NullRTSLayer): DestroyableInterface = cast[DestroyableInterface](value)
proc newNullRTSLayer*(): NullRTSLayer
method getName*(this: NullRTSLayer): string {.discardable.}
method processInput*(this: NullRTSLayer, layerManager: AllBinaryLayerManager)
method initInputProcessors*(this: NullRTSLayer)
method getGameNotificationHud*(this: NullRTSLayer): GameNotificationHud {.discardable.}
method getCurrentScrollSelectionForm*(this: NullRTSLayer): ScrollSelectionForm {.discardable.}
method setCurrentScrollSelectionForm*(this: NullRTSLayer, currentScrollSelectionForm: ScrollSelectionForm)
method getBuildingScrollSelectionForm*(this: NullRTSLayer): ScrollSelectionForm {.discardable.}
method getPlayerGameInput*(this: NullRTSLayer): PlayerGameInput {.discardable.}
method onEvent*(this: NullRTSLayer, eventObject: AllBinaryEventObject)
method onDestroyed*(this: NullRTSLayer, destroyedEvent: DestroyedEvent)
method processTick*(this: NullRTSLayer, allBinaryLayerManager: AllBinaryLayerManager)
method getCapital*(this: NullRTSLayer): Capital {.discardable.}
method getRTSFormInput*(this: NullRTSLayer): RTSFormInput {.discardable.}
method add*(this: NullRTSLayer, sound: Sound)
method getPlayerOwnedRTSLayers*(this: NullRTSLayer): PlayerOwnedRTSLayers {.discardable.}
method implmentsArtificialIntelligenceCompositeInterface*(this: NullRTSLayer): bool {.discardable.}

import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule

var NullRTSLayer_NULL_RTS_LAYERStaticValue: NullRTSLayer
var NullRTSLayer_NULL_RTS_LAYERStaticSet = false
var NullRTSLayer_NULL_RTS_LAYERStaticFailed = false
proc NULL_RTS_LAYERStatic*(t: typedesc[NullRTSLayer]): NullRTSLayer =
    if not NullRTSLayer_NULL_RTS_LAYERStaticSet:
        NullRTSLayer_NULL_RTS_LAYERStaticSet = true
        try:
            NullRTSLayer_NULL_RTS_LAYERStaticValue = newNullRTSLayer()
        except JException:
            NullRTSLayer_NULL_RTS_LAYERStaticFailed = true
            raise
    elif NullRTSLayer_NULL_RTS_LAYERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullRTSLayer")
    NullRTSLayer_NULL_RTS_LAYERStaticValue


proc initNullRTSLayer*(this: NullRTSLayer) =
    initNullPathFindingLayer(this)

proc newNullRTSLayer*(): NullRTSLayer =
    result = jnewNamed(NullRTSLayer(), "org.allbinary.game.layer.NullRTSLayer")
    initNullRTSLayer(result)

method getName*(this: NullRTSLayer): string {.discardable.} =
        raise newJException("RuntimeException", "")

method processInput*(this: NullRTSLayer, layerManager: AllBinaryLayerManager) =
        raise newJException("RuntimeException", "")

method initInputProcessors*(this: NullRTSLayer) =
        raise newJException("RuntimeException", "")

method getGameNotificationHud*(this: NullRTSLayer): GameNotificationHud {.discardable.} =
        raise newJException("RuntimeException", "")

method getCurrentScrollSelectionForm*(this: NullRTSLayer): ScrollSelectionForm {.discardable.} =
        raise newJException("RuntimeException", "")

method setCurrentScrollSelectionForm*(this: NullRTSLayer, currentScrollSelectionForm: ScrollSelectionForm) =
        raise newJException("RuntimeException", "")

method getBuildingScrollSelectionForm*(this: NullRTSLayer): ScrollSelectionForm {.discardable.} =
        raise newJException("RuntimeException", "")

method getPlayerGameInput*(this: NullRTSLayer): PlayerGameInput {.discardable.} =
        raise newJException("RuntimeException", "")

method onEvent*(this: NullRTSLayer, eventObject: AllBinaryEventObject) =
        raise newJException("RuntimeException", "")

method onDestroyed*(this: NullRTSLayer, destroyedEvent: DestroyedEvent) =
        raise newJException("RuntimeException", "")

method processTick*(this: NullRTSLayer, allBinaryLayerManager: AllBinaryLayerManager) =
        raise newJException("RuntimeException", "")

method getCapital*(this: NullRTSLayer): Capital {.discardable.} =
        raise newJException("RuntimeException", "")

method getRTSFormInput*(this: NullRTSLayer): RTSFormInput {.discardable.} =
        return NullRTSFormInputFactory.getInstance()

method add*(this: NullRTSLayer, sound: Sound) =
        raise newJException("RuntimeException", "")

method getPlayerOwnedRTSLayers*(this: NullRTSLayer): PlayerOwnedRTSLayers {.discardable.} =
        raise newJException("RuntimeException", "")

method implmentsArtificialIntelligenceCompositeInterface*(this: NullRTSLayer): bool {.discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckNullRTSLayer() {.used.} =
        discard NullRTSLayer.NULL_RTS_LAYERStatic


when defined(jClinits):
    proc jclinitNullRTSLayer*() =
        discard NullRTSLayer.NULL_RTS_LAYERStatic


when declared(newNullRTSLayerHook0):
    newNullRTSLayerHook0 = proc (): NullPathFindingLayer = newNullRTSLayer()

