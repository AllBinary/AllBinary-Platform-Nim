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
# package org.allbinary.game.input.form

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/input/form/BuildingRTSFormInput as BuildingRTSFormInputModule
export BuildingRTSFormInputModule

type
    BuildingAdvancedRTSFormInput* = ref object of BuildingRTSFormInput
        atLeastOneHouseGameNotificationEvent*: GameNotificationEvent
        BUILD_BUILDING_RTS_LAYER_EVENT*: RTSLayerEvent

proc newBuildingAdvancedRTSFormInput*(groupInterface: JArray[Group], isUnitProducer: bool): BuildingAdvancedRTSFormInput
proc initBuildingAdvancedRTSFormInput*(this: BuildingAdvancedRTSFormInput, groupInterface: JArray[Group], isUnitProducer: bool)
method setAllBinaryGameLayerManager*(this: BuildingAdvancedRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method isPositionBlocked*(this: BuildingAdvancedRTSFormInput): bool {.discardable.}
method isBuildAttemptValid*(this: BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerInterface: RTSLayer): bool {.discardable.}
method add*(this: BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer)

import org/allbinary/game/layer/AdvancedPlayerOwnedRTSLayers as AdvancedPlayerOwnedRTSLayersModule
export AdvancedPlayerOwnedRTSLayersModule
import org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface as AdvancedRTSPlayerLayerInterfaceModule
export AdvancedRTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/building/event/BuildingEventHandler as BuildingEventHandlerModule
export BuildingEventHandlerModule
import org/allbinary/game/layer/building/event/LocalPlayerBuildingEventHandler as LocalPlayerBuildingEventHandlerModule
export LocalPlayerBuildingEventHandlerModule
import org/allbinary/game/layer/waypoint/WaypointCellPositionHistory as WaypointCellPositionHistoryModule
export WaypointCellPositionHistoryModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule


# Java field initializers run after the base initializer
proc initFieldsBuildingAdvancedRTSFormInput(this: BuildingAdvancedRTSFormInput) =
    
    this.BUILD_BUILDING_RTS_LAYER_EVENT = newRTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic)
    discard

proc initBuildingAdvancedRTSFormInput*(this: BuildingAdvancedRTSFormInput, groupInterface: JArray[Group], isUnitProducer: bool) =
        initBuildingRTSFormInput(this, groupInterface, isUnitProducer)
        this.initFieldsBuildingAdvancedRTSFormInput()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.atLeastOneHouseGameNotificationEvent = newGameNotificationEvent(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)

proc newBuildingAdvancedRTSFormInput*(groupInterface: JArray[Group], isUnitProducer: bool): BuildingAdvancedRTSFormInput =
    result = jnewNamed(BuildingAdvancedRTSFormInput(), "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput")
    initBuildingAdvancedRTSFormInput(result, groupInterface, isUnitProducer)

method setAllBinaryGameLayerManager*(this: BuildingAdvancedRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(BuildingRTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method isPositionBlocked*(this: BuildingAdvancedRTSFormInput): bool {.discardable.} =
        if DropCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) or WaypointCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()):
            return true
        else:
            return false

method isBuildAttemptValid*(this: BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerInterface: RTSLayer): bool {.discardable.} =
        var advancedRTSPlayerLayerInterface: AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))
        var advancedPlayerOwnedRTSLayers: AdvancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers()
        var totalHouses: int32 = advancedPlayerOwnedRTSLayers.getHouseList().size()
        if totalHouses < 1 and layerInterface.getName().indexOf(" House") < 0:
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.atLeastOneHouseGameNotificationEvent)
            return false
        return procCall(BuildingRTSFormInput(this).isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface))

method add*(this: BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer) =
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface)
        BuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT)
        if (AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))).isLocalPlayer():
            LocalPlayerBuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT)
        jSuperStatement(procCall(BuildingRTSFormInput(this).add(rtsPlayerLayerInterface, layerManager, layerInterface)))

when declared(newBuildingAdvancedRTSFormInputHook2):
    newBuildingAdvancedRTSFormInputHook2 = proc (groupInterface: JArray[Group], isUnitProducer: bool): BuildingRTSFormInput = newBuildingAdvancedRTSFormInput(groupInterface, isUnitProducer)

