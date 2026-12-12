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
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/transition/shake/ShakeAnimationListener as ShakeAnimationListenerModule
export ShakeAnimationListenerModule
import org/allbinary/game/combat/destroy/event/DestroyedEvent as DestroyedEventModule
export DestroyedEventModule
import org/allbinary/game/combat/destroy/event/DestroyedEventListenerInterface as DestroyedEventListenerInterfaceModule
export DestroyedEventListenerInterfaceModule
import org/allbinary/game/health/Health as HealthModule
export HealthModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/layer/waypoint/Waypoint2LogHelper as Waypoint2LogHelperModule
export Waypoint2LogHelperModule
import org/allbinary/game/layer/waypoint/WaypointLogHelper as WaypointLogHelperModule
export WaypointLogHelperModule
import org/allbinary/game/layer/waypoint/WaypointRunnableLogHelper as WaypointRunnableLogHelperModule
export WaypointRunnableLogHelperModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/game/tick/TickableInterface as TickableInterfaceModule
export TickableInterfaceModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/AllBinaryVibrationME as AllBinaryVibrationMEModule
export AllBinaryVibrationMEModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/game/layer/AdvancedRTSProperties as AdvancedRTSPropertiesModule
export AdvancedRTSPropertiesModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule

type
    AdvancedRTSGameLayer* = ref object of RTSLayer
        shakeListener*: ShakeAnimationListener
        vibration*: AllBinaryVibrationME
        duration*: int32
        parentLayer*: PathFindingLayerInterface
        waypointBehaviorBase*: TickableInterface

converter jAsDestroyedEventListenerInterface*(value: AdvancedRTSGameLayer): DestroyedEventListenerInterface = cast[DestroyedEventListenerInterface](value)
converter jAsEventListenerInterface*(value: AdvancedRTSGameLayer): EventListenerInterface = cast[EventListenerInterface](value)
proc newAdvancedRTSGameLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): AdvancedRTSGameLayer
proc initAdvancedRTSGameLayer*(this: AdvancedRTSGameLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase)
proc createSimulated*(t: typedesc[AdvancedRTSGameLayer]): AdvancedRTSGameLayer {.discardable.}
method updateWaypointBehavior*(this: AdvancedRTSGameLayer, geographicMapInterface: BasicGeographicMap)
method initVisibility*(this: AdvancedRTSGameLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) {.base.}
method construct*(this: AdvancedRTSGameLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface)
method setDestroyed*(this: AdvancedRTSGameLayer, destroyed: bool)
method getParentLayer*(this: AdvancedRTSGameLayer): PathFindingLayerInterface {.discardable.}
method setParentLayer*(this: AdvancedRTSGameLayer, parentLayer: PathFindingLayerInterface) {.base.}
method getWaypointBehavior*(this: AdvancedRTSGameLayer): WaypointBehaviorBase {.discardable.}
method setWaypointBehavior*(this: AdvancedRTSGameLayer, unitWaypointHelper: WaypointBehaviorBase) {.base.}
method getWaypointLogHelper*(this: AdvancedRTSGameLayer): WaypointLogHelper {.discardable.}
method getWaypoint2LogHelper*(this: AdvancedRTSGameLayer): Waypoint2LogHelper {.discardable.}
method getWaypointRunnableLogHelper*(this: AdvancedRTSGameLayer): WaypointRunnableLogHelper {.discardable.}
method shouldAddWaypointFromBuilding*(this: AdvancedRTSGameLayer): bool {.discardable.}
method isWaypointListEmptyOrOnlyTargets*(this: AdvancedRTSGameLayer): bool {.discardable.}
method buildingChase*(this: AdvancedRTSGameLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.}
method getSurroundingGeographicMapCellPositionList*(this: AdvancedRTSGameLayer): BasicArrayList {.discardable.}
method setSelected*(this: AdvancedRTSGameLayer, selected: bool)
method onDestroyed*(this: AdvancedRTSGameLayer, destroyedEvent: DestroyedEvent)

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/animation/NullIndexedAnimationFactory as NullIndexedAnimationFactoryModule
export NullIndexedAnimationFactoryModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/game/GameTypeFactory as GameTypeFactoryModule
export GameTypeFactoryModule
import org/allbinary/game/combat/destroy/event/DestroyedEventHandler as DestroyedEventHandlerModule
export DestroyedEventHandlerModule
import org/allbinary/game/identification/GroupFactory as GroupFactoryModule
export GroupFactoryModule
import org/allbinary/game/input/event/GameKeyEventFactory as GameKeyEventFactoryModule
export GameKeyEventFactoryModule
import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule
import org/allbinary/game/layer/building/event/BuildingEventHandler as BuildingEventHandlerModule
export BuildingEventHandlerModule
import org/allbinary/game/layer/waypoint/Waypoint2SelectedLogHelper as Waypoint2SelectedLogHelperModule
export Waypoint2SelectedLogHelperModule
import org/allbinary/game/layer/waypoint/WaypointBase as WaypointBaseModule
export WaypointBaseModule
import org/allbinary/game/layer/waypoint/WaypointRunnableSelectedLogHelper as WaypointRunnableSelectedLogHelperModule
export WaypointRunnableSelectedLogHelperModule
import org/allbinary/game/layer/waypoint/WaypointSelectedLogHelper as WaypointSelectedLogHelperModule
export WaypointSelectedLogHelperModule
import org/allbinary/game/tick/NullTickable as NullTickableModule
export NullTickableModule
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/graphics/RectangleFactory as RectangleFactoryModule
export RectangleFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/math/FrameUtil as FrameUtilModule
export FrameUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil as GeographicMapDirectionUtilModule
export GeographicMapDirectionUtilModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface as AdvancedRTSPlayerLayerInterfaceModule
export AdvancedRTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/RTSLayerUtil as RTSLayerUtilModule
export RTSLayerUtilModule


# Java field initializers run after the base initializer
proc initFieldsAdvancedRTSGameLayer(this: AdvancedRTSGameLayer) =
    
    
    
    this.parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic
    this.waypointBehaviorBase = NullTickable.getInstance()
    discard

proc createSimulated*(t: typedesc[AdvancedRTSGameLayer]): AdvancedRTSGameLayer {.discardable.} =
        let nullAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        let nullIndexedAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return newAdvancedRTSGameLayer(RemoteInfo.REMOTE_INFOStatic, NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, newTileLayerPositionIntoViewPosition())

proc initAdvancedRTSGameLayer*(this: AdvancedRTSGameLayer, remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase) =
        initRTSLayer(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        this.initFieldsAdvancedRTSGameLayer()
        this.setVisible(false)
        this.setWaypointBehavior(newWaypointBehaviorBase())
        this.shakeListener = advancedRTSProperties.shakeListener
        this.vibration = advancedRTSProperties.vibration
        this.duration = advancedRTSProperties.duration
        this.setParentLayer(parentLayer)

proc newAdvancedRTSGameLayer*(remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): AdvancedRTSGameLayer =
    result = jnewNamed(AdvancedRTSGameLayer(), "org.allbinary.game.layer.AdvancedRTSGameLayer")
    initAdvancedRTSGameLayer(result, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)

method updateWaypointBehavior*(this: AdvancedRTSGameLayer, geographicMapInterface: BasicGeographicMap) =
        jSuperStatement(procCall(RTSLayer(this).updateWaypointBehavior(geographicMapInterface)))
        this.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP)

method initVisibility*(this: AdvancedRTSGameLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) {.base.} =
        var advancedRTSPlayerLayerInterface: AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))
        if advancedRTSPlayerLayerInterface.isLocalPlayer() or advancedRTSPlayerLayerInterface.getGameType() == GameTypeFactory.getInstance().BOT:
            this.setVisible(true)
            discard
        else:
            this.setVisible(false)

method construct*(this: AdvancedRTSGameLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) =
        jSuperStatement(procCall(RTSLayer(this).construct(rtsPlayerLayerInterface)))
        this.initVisibility(rtsPlayerLayerInterface)
        BuildingEventHandler.getInstance().addListenerInterface(this.getWaypointBehavior().getWaypoint())

method setDestroyed*(this: AdvancedRTSGameLayer, destroyed: bool) =
        jSuperStatement(procCall(RTSLayer(this).setDestroyed(destroyed)))
        if this.isDestroyed():
            BuildingEventHandler.getInstance().removeListener(this.getWaypointBehavior().getWaypoint())
            BuildingEventHandler.getInstance().removeListener(this)
            DestroyedEventHandler.getInstance().addListener(this)
            RTSLayerUtil.getInstance().destroyAndClear(this.getWaypointBehavior().getOwnedWaypointList())

method getParentLayer*(this: AdvancedRTSGameLayer): PathFindingLayerInterface {.discardable.} =
        return this.parentLayer

method setParentLayer*(this: AdvancedRTSGameLayer, parentLayer: PathFindingLayerInterface) {.base.} =
        this.parentLayer = parentLayer

method getWaypointBehavior*(this: AdvancedRTSGameLayer): WaypointBehaviorBase {.discardable.} =
        return WaypointBehaviorBase(JObject(this.waypointBehaviorBase))

method setWaypointBehavior*(this: AdvancedRTSGameLayer, unitWaypointHelper: WaypointBehaviorBase) {.base.} =
        this.waypointBehaviorBase = unitWaypointHelper

method getWaypointLogHelper*(this: AdvancedRTSGameLayer): WaypointLogHelper {.discardable.} =
        return this.waypointLogHelperP

method getWaypoint2LogHelper*(this: AdvancedRTSGameLayer): Waypoint2LogHelper {.discardable.} =
        return this.waypoint2LogHelperP

method getWaypointRunnableLogHelper*(this: AdvancedRTSGameLayer): WaypointRunnableLogHelper {.discardable.} =
        return this.waypointRunnableLogHelperP

method shouldAddWaypointFromBuilding*(this: AdvancedRTSGameLayer): bool {.discardable.} =
        if (not jSame(this.parentLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic)):
            let parentAdvancedRTSGameLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(this.parentLayer))
            if parentAdvancedRTSGameLayer.getType() != 1:
                return true
        return false

method isWaypointListEmptyOrOnlyTargets*(this: AdvancedRTSGameLayer): bool {.discardable.} =
        if this.getType() != 1:
            return true
        return false

method buildingChase*(this: AdvancedRTSGameLayer, allbinaryLayer: AllBinaryLayer, cellPosition: GeographicMapCellPosition): bool {.discardable.} =
        let geographicMapCellPosition: GeographicMapCellPosition = this.getCurrentGeographicMapCellPosition()
        let buildingDirection: Direction = GeographicMapDirectionUtil.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition)
        let angleInfo: AngleInfo = this.getRotationAnimationInterface().getAngleInfoP()
        let angle: int32 = FrameUtil.getInstance().adjustAngleToFrameAngle(int32(angleInfo.getAngle()) +% 90)
        let gameKeyEventFactory: GameKeyEventFactory = GameKeyEventFactory.getInstance()
        if (jSame(buildingDirection, DirectionFactory.getInstance().UP)):
            this.rtsLayer2LogHelper.buildingAbove(this)
            if angle > 180 and angle < 360:
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if angle <= 190:
                    return true
            else:
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if angle >= 170:
                    return true
        elif (jSame(buildingDirection, DirectionFactory.getInstance().DOWN)):
            this.rtsLayer2LogHelper.buildingDown(this)
            if angle > 180 and angle < 360:
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if angle > 315:
                    return true
            else:
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if angle < 45:
                    return true
        elif (jSame(buildingDirection, DirectionFactory.getInstance().LEFT)):
            this.rtsLayer2LogHelper.buildingLeft()
            if angle > 90 and angle < 270:
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if angle < 135:
                    return true
            else:
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if angle > 45:
                    return true
        elif (jSame(buildingDirection, DirectionFactory.getInstance().RIGHT)):
            this.rtsLayer2LogHelper.buildingRight()
            if angle > 90 and angle < 270:
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT))
                if angle > 225:
                    return true
            else:
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle)
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT))
                if angle < 315 and angle > 180:
                    return true
        else:
            return true
        return false

method getSurroundingGeographicMapCellPositionList*(this: AdvancedRTSGameLayer): BasicArrayList {.discardable.} =
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface)
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()

method setSelected*(this: AdvancedRTSGameLayer, selected: bool) =
        jSuperStatement(procCall(RTSLayer(this).setSelected(selected)))
        if this.debug:
            if selected:
                this.waypointLogHelperP = WaypointSelectedLogHelper.getInstance()
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance()
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance()
                discard
            else:
                this.waypointLogHelperP = WaypointLogHelper.getInstance()
                this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()

method onDestroyed*(this: AdvancedRTSGameLayer, destroyedEvent: DestroyedEvent) =
        try:
            var layerInterface: AllBinaryLayer = destroyedEvent.getLayerInterface()
            if (jSame(layerInterface, this)):
                DestroyedEventHandler.getInstance().removeListener(this)
                var waypoint: WaypointBase = WaypointBase(JObject(this.getWaypointBehavior().getWaypoint()))
                waypoint.reset()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDestroyed", e)

when defined(jStaticCheck):
    proc jStaticCheckAdvancedRTSGameLayer() {.used.} =
        discard AdvancedRTSGameLayer.createSimulated()


when declared(newAdvancedRTSGameLayerHook18):
    newAdvancedRTSGameLayerHook18 = proc (remoteInfo: RemoteInfo, parentLayer: PathFindingLayerInterface, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32, viewPosition: ViewPositionBase): RTSLayer = newAdvancedRTSGameLayer(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)

