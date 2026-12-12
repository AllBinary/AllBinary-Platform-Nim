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
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/RTSLayerEvent as RTSLayerEventModule
export RTSLayerEventModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/waypoint/WaypointLayer as WaypointLayerModule
export WaypointLayerModule
import org/allbinary/graphics/form/item/ABCustomItem as ABCustomItemModule
export ABCustomItemModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/hud/event/GameNotificationEvent as GameNotificationEventModule
export GameNotificationEventModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule

type
    WaypointRTSFormInput* = ref object of RTSFormInput
        WAYPOINT_EVENT*: RTSLayerEvent
        dragToSpotGameNotificationEvent*: GameNotificationEvent
        spotTakenGameNotificationEvent*: GameNotificationEvent
        buildingCollisionGameNotificationEvent*: GameNotificationEvent
        roadCollisionGameNotificationEvent*: GameNotificationEvent
        newWaypointGameNotificationEvent*: GameNotificationEvent
        noMoneyGameNotificationEvent*: GameNotificationEvent
        isPrimaryWaypointCreator*: bool
        stickyAssociatedRtsLayer*: PathFindingLayerInterface

proc newWaypointRTSFormInput*(groupInterface: JArray[Group], isPrimaryWaypointCreator: bool): WaypointRTSFormInput
proc initWaypointRTSFormInput*(this: WaypointRTSFormInput, groupInterface: JArray[Group], isPrimaryWaypointCreator: bool)
method setAllBinaryGameLayerManager*(this: WaypointRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager)
method processAtPoint*(this: WaypointRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint)
method processCellPosition*(this: WaypointRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method processStickyGameSpecific*(this: WaypointRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32)
method attemptBuild*(this: WaypointRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32): bool {.base, discardable.}
method addWayPoint*(this: WaypointRTSFormInput, layerInterface: WaypointLayer) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/game/input/RTSPlayerGameInput as RTSPlayerGameInputModule
export RTSPlayerGameInputModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface as AdvancedRTSPlayerLayerInterfaceModule
export AdvancedRTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/RTSGameStrings as RTSGameStringsModule
export RTSGameStringsModule
import org/allbinary/game/layer/RTSLayerUtil as RTSLayerUtilModule
export RTSLayerUtilModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule
import org/allbinary/game/layer/waypoint/WaypointCellPositionHistory as WaypointCellPositionHistoryModule
export WaypointCellPositionHistoryModule
import org/allbinary/game/layer/waypoint/event/WaypointEventHandlerFactory as WaypointEventHandlerFactoryModule
export WaypointEventHandlerFactoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/layer/NullRTSLayer as NullRTSLayerModule
export NullRTSLayerModule
import org/allbinary/game/layer/hud/event/GameNotificationEventHandler as GameNotificationEventHandlerModule
export GameNotificationEventHandlerModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/media/audio/ErrorSound as ErrorSoundModule
export ErrorSoundModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellTypeFactory as RaceTrackGeographicMapCellTypeFactoryModule
export RaceTrackGeographicMapCellTypeFactoryModule
import org/allbinary/game/input/form/PrimaryWaypointHelper as PrimaryWaypointHelperModule
export PrimaryWaypointHelperModule


# Java field initializers run after the base initializer
proc initFieldsWaypointRTSFormInput(this: WaypointRTSFormInput) =
    this.WAYPOINT_EVENT = newRTSLayerEvent(NullRTSLayer.NULL_RTS_LAYERStatic)
    
    
    
    
    
    
    
    this.stickyAssociatedRtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    discard

proc initWaypointRTSFormInput*(this: WaypointRTSFormInput, groupInterface: JArray[Group], isPrimaryWaypointCreator: bool) =
        initRTSFormInput(this, groupInterface)
        this.initFieldsWaypointRTSFormInput()
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator
        let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
        let basicColorFactory: BasicColorFactory = BasicColorFactory.getInstance()
        this.dragToSpotGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.spotTakenGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.buildingCollisionGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.roadCollisionGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.newWaypointGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE)

proc newWaypointRTSFormInput*(groupInterface: JArray[Group], isPrimaryWaypointCreator: bool): WaypointRTSFormInput =
    result = jnewNamed(WaypointRTSFormInput(), "org.allbinary.game.input.form.WaypointRTSFormInput")
    initWaypointRTSFormInput(result, groupInterface, isPrimaryWaypointCreator)

method setAllBinaryGameLayerManager*(this: WaypointRTSFormInput, allBinaryGameLayerManager: AllBinaryGameLayerManager) =
        jSuperStatement(procCall(RTSFormInput(this).setAllBinaryGameLayerManager(allBinaryGameLayerManager)))
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(allBinaryGameLayerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())

method processAtPoint*(this: WaypointRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, point: GPoint) =
        jSuperStatement(procCall(RTSFormInput(this).process(layerManager)))
        if this.isStickyItemSelected() or (jSame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
            if this.isStickyItemSelected() and (jSame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())):
                let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(layerManager))
                let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                var x: int32 = point.getX() +% allBinaryTiledLayer.getXP()
                var y: int32 = point.getY() +% allBinaryTiledLayer.getYP()
                let geographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
                discard
            else:
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                    GameNotificationEventHandler.getInstance().fireEvent(this.dragToSpotGameNotificationEvent)
        else:
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent)

method processCellPosition*(this: WaypointRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        var itemIndex: int32 = this.getSelectedStickyItemIndex()
        if this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance():
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition)
            discard
        else:
            let cellPoint: GPoint = geographicMapCellPosition.getPoint()
            let rtsLayer: RTSLayer = RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]))
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP())
            let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(rtsLayer.allBinaryGameLayerManagerP))
            let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, RTSLayer(JObject(this.newUnconstructedRTSLayerInterfaceArray[itemIndex])), itemIndex)

method processStickyGameSpecific*(this: WaypointRTSFormInput, associatedRtsLayer: CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, item: ABCustomItem, index: int32) =
        this.logUtil.putF(jstr("Set Sticking Item: ") & jstr(item), this, "processSticky")
        this.setSelectedStickyItem(item)
        this.setSelectedStickyItemIndex(index)
        this.setStickyItemSelected(true)
        this.stickyAssociatedRtsLayer = RTSLayer(JObject(associatedRtsLayer))
        this.getHashtable().put(Layer.ID, associatedRtsLayer)

method attemptBuild*(this: WaypointRTSFormInput, rtsPlayerLayerInterface: RTSPlayerLayerInterface, layerManager: AllBinaryLayerManager, layerInterface: RTSLayer, itemIndex: int32): bool {.base, discardable.} =
        this.logUtil.putF(jstr("Layer: ") & jstr(layerInterface), this, "attemptBuild")
        if (jIsNil(layerInterface)):
            this.logUtil.put("Layer was null", this, "attemptBuild", newJException("Exception", ""))
            return false
        var geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase
        var list: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        if DropCellPositionHistory.getInstance().anyCellPositionWithDrop(list) or WaypointCellPositionHistory.getInstance().anyCellPositionWithDrop(list):
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent)
            return false
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(layerManager))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let raceTrackGeographicMapCellTypeFactory: RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(JObject(geographicMapInterface.getGeographicMapCellTypeFactory()))
        var geographicMapCellType: GeographicMapCellType = nil
        block:
            var index: int32 = list.size()
            while jPreDecrement(index) >= 0:
                geographicMapCellType = geographicMapInterface.getCellTypeAt(GeographicMapCellPosition(JObject(list.get(index))))
                if raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType):
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance())
                    if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                        GameNotificationEventHandler.getInstance().fireEvent(this.roadCollisionGameNotificationEvent)
                    return false
        var cost: int32 = layerInterface.getCost()
        var capital: Capital = rtsPlayerLayerInterface.getCapital()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(capital.getTotalMoney())
        this.logUtil.putF(stringBuffer.toString(), this, "attemptBuild")
        if cost <= capital.getTotalMoney():
            layerInterface.construct(rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance()
            capital.removeMoney(cost)
            WaypointCellPositionHistory.getInstance().addList(list, layerInterface)
            let geographicMapCellPosition: GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP())
            let waypointLayer: WaypointLayer = WaypointLayer(JObject(layerInterface))
            this.addWayPoint(waypointLayer)
            let rtsPlayerGameInput: RTSPlayerGameInput = RTSPlayerGameInput(JObject(rtsPlayerLayerInterface.getPlayerGameInput()))
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition)
            let advancedRTSPlayerLayerInterface: AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface)
            layerManager.append(layerInterface)
            let waypointAvancedRTSGameLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(waypointLayer))
            rtsPlayerLayerInterface.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.newWaypointGameNotificationEvent)
            return true
        else:
            rtsPlayerLayerInterface.add(ErrorSound.getInstance())
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()):
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent)
            return false

method addWayPoint*(this: WaypointRTSFormInput, layerInterface: WaypointLayer) {.base.} =
        let stickyAssociatedAdvandedRtsLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(this.stickyAssociatedRtsLayer))
        let list: BasicArrayList = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList()
        RTSLayerUtil.getInstance().destroyAndClear(list)
        list.add(layerInterface)
        if this.isPrimaryWaypointCreator:
            PrimaryWaypointHelper.getInstance().setWaypointLayer(layerInterface)
        this.WAYPOINT_EVENT.setRtsLayer(layerInterface)
        WaypointEventHandlerFactory.getInstance(layerInterface.getGroupInterface()[0]).fireEvent(this.WAYPOINT_EVENT)

when declared(newWaypointRTSFormInputHook2):
    newWaypointRTSFormInputHook2 = proc (groupInterface: JArray[Group], isPrimaryWaypointCreator: bool): RTSFormInput = newWaypointRTSFormInput(groupInterface, isPrimaryWaypointCreator)

