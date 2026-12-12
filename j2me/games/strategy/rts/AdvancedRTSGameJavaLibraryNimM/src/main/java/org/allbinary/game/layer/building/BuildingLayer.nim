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
# package org.allbinary.game.layer.building

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/input/form/RTSFormInput as RTSFormInputModule
export RTSFormInputModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/game/layer/AdvancedRTSProperties as AdvancedRTSPropertiesModule
export AdvancedRTSPropertiesModule
import org/allbinary/game/layer/RTSPlayerLayerInterface as RTSPlayerLayerInterfaceModule
export RTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/ProceduralAnimationInterfaceFactoryInterface as ProceduralAnimationInterfaceFactoryInterfaceModule
export ProceduralAnimationInterfaceFactoryInterfaceModule
import org/allbinary/animation/RotationAnimationInterfaceCompositeInterface as RotationAnimationInterfaceCompositeInterfaceModule
export RotationAnimationInterfaceCompositeInterfaceModule
import org/allbinary/game/combat/damage/DamageFloaters as DamageFloatersModule
export DamageFloatersModule
import org/allbinary/game/health/Health as HealthModule
export HealthModule
import org/allbinary/game/identification/Group as GroupModule
export GroupModule
import org/allbinary/game/tracking/TrackingEvent as TrackingEventModule
export TrackingEventModule
import org/allbinary/game/tracking/TrackingEventListenerInterface as TrackingEventListenerInterfaceModule
export TrackingEventListenerInterfaceModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/allbinary/game/multiplayer/layer/RemoteInfo as RemoteInfoModule
export RemoteInfoModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/animation/RotationAnimation as RotationAnimationModule
export RotationAnimationModule
import org/allbinary/game/layer/building/BuildingPropertiesFactory as BuildingPropertiesFactoryModule
export BuildingPropertiesFactoryModule

type
    BuildingLayer* = ref object of AdvancedRTSGameLayer
        buildingLevelCost*: int32
        productivity*: int32
        efficiency*: int32
        efficiencyPerLevel*: int32
        trackingEvent*: TrackingEvent
        damageFloaters*: DamageFloaters
        damageFloatersPaintableInterface*: Paintable
        healthBar*: Paintable
        pathsHashtable*: ABHashtable
        local*: bool
        timeDelayHelper*: TimeDelayHelper

converter jAsRotationAnimationInterfaceCompositeInterface*(value: BuildingLayer): RotationAnimationInterfaceCompositeInterface = cast[RotationAnimationInterfaceCompositeInterface](value)
converter jAsIndexedAnimationInterfaceCompositeInterface*(value: BuildingLayer): IndexedAnimationInterfaceCompositeInterface = cast[IndexedAnimationInterfaceCompositeInterface](value)
converter jAsTrackingEventListenerInterface*(value: BuildingLayer): TrackingEventListenerInterface = cast[TrackingEventListenerInterface](value)
converter jAsEventListenerInterface*(value: BuildingLayer): EventListenerInterface = cast[EventListenerInterface](value)
proc newBuildingLayer*(remoteInfo: RemoteInfo, buildingPropertiesFactory: BuildingPropertiesFactory, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): BuildingLayer
proc initBuildingLayer*(this: BuildingLayer, remoteInfo: RemoteInfo, buildingPropertiesFactory: BuildingPropertiesFactory, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32)
proc createSimulated*(t: typedesc[BuildingLayer]): BuildingLayer {.discardable.}
method initVisibility*(this: BuildingLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface)
method construct*(this: BuildingLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface)
method onMovement*(this: BuildingLayer, trackingEvent: TrackingEvent)
method processBuiltTick*(this: BuildingLayer, allBinaryLayerManager: AllBinaryLayerManager)
method calculateEfficiency*(this: BuildingLayer): int32 {.base, discardable.}
method getCost*(this: BuildingLayer): int32 {.discardable.}
method getDowngradeCost*(this: BuildingLayer): int32 {.discardable.}
method getUpgradeCost*(this: BuildingLayer): int32 {.discardable.}
method downgrade*(this: BuildingLayer)
method upgrade*(this: BuildingLayer)
method getBuildingLevelCost*(this: BuildingLayer): int32 {.base, discardable.}
method setBuildingLevelCost*(this: BuildingLayer, buildingLevelCost: int32) {.base.}
method getProductivity*(this: BuildingLayer): int32 {.base, discardable.}
method setProductivity*(this: BuildingLayer, productivity: int32) {.base.}
method getEfficiency*(this: BuildingLayer): int32 {.base, discardable.}
method setEfficiency*(this: BuildingLayer, efficiency: int32) {.base.}
method generateMoveOutOfBuildAreaPaths*(this: BuildingLayer) {.base.}
method getMoveOutOfBuildAreaPath*(this: BuildingLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.}
method getEndGeographicMapCellPositionList*(this: BuildingLayer): BasicArrayList {.discardable.}
method shouldHandleStartSameAsEnd*(this: BuildingLayer): bool {.discardable.}
method paint*(this: BuildingLayer, graphics: Graphics)
method damage*(this: BuildingLayer, damage: int32, damageType: int32)
method getDamage*(this: BuildingLayer, damageType: int32): int32 {.discardable.}
method addVisibility*(this: BuildingLayer) {.base.}
method removeVisibility*(this: BuildingLayer) {.base.}
method setDestroyed*(this: BuildingLayer, destroyed: bool)
method createHudPaintable*(this: BuildingLayer): SelectionHudPaintable {.discardable.}
method getHudPaintable*(this: BuildingLayer): SelectionHudPaintable {.discardable.}
method getType*(this: BuildingLayer): int32 {.discardable.}
proc getStaticType*(t: typedesc[BuildingLayer]): int32 {.discardable.}
method getRotationAnimationInterface*(this: BuildingLayer): RotationAnimation {.discardable.}
method setFrame*(this: BuildingLayer, index: int32)

import org/allbinary/ag/weapon/media/audio/ExplosionBasicSound as ExplosionBasicSoundModule
export ExplosionBasicSoundModule
import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/animation/NullIndexedAnimationFactory as NullIndexedAnimationFactoryModule
export NullIndexedAnimationFactoryModule
import org/allbinary/game/identification/GroupFactory as GroupFactoryModule
export GroupFactoryModule
import org/allbinary/game/input/form/NullRTSFormInputFactory as NullRTSFormInputFactoryModule
export NullRTSFormInputFactoryModule
import org/allbinary/game/input/form/VisibleCellPositionsSingleton as VisibleCellPositionsSingletonModule
export VisibleCellPositionsSingletonModule
import org/allbinary/game/layer/AdvancedRTSPlayerLayerInterface as AdvancedRTSPlayerLayerInterfaceModule
export AdvancedRTSPlayerLayerInterfaceModule
import org/allbinary/game/layer/CollidableRTSBehavior as CollidableRTSBehaviorModule
export CollidableRTSBehaviorModule
import org/allbinary/game/layer/RTSLayerUtil as RTSLayerUtilModule
export RTSLayerUtilModule
import org/allbinary/game/layer/waypoint/Waypoint as WaypointModule
export WaypointModule
import org/allbinary/game/view/TileLayerPositionIntoViewPosition as TileLayerPositionIntoViewPositionModule
export TileLayerPositionIntoViewPositionModule
import org/allbinary/graphics/RectangleFactory as RectangleFactoryModule
export RectangleFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/direction/Direction as DirectionModule
export DirectionModule
import org/allbinary/direction/DirectionFactory as DirectionFactoryModule
export DirectionFactoryModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaBase as GeographicMapCellPositionAreaBaseModule
export GeographicMapCellPositionAreaBaseModule
import org/allbinary/game/layer/NullPathFindingLayer as NullPathFindingLayerModule
export NullPathFindingLayerModule
import org/allbinary/game/tracking/TrackingEventHandler as TrackingEventHandlerModule
export TrackingEventHandlerModule
import org/allbinary/media/audio/SecondaryPlayerQueueFactory as SecondaryPlayerQueueFactoryModule
export SecondaryPlayerQueueFactoryModule
import org/allbinary/media/audio/SelectSound as SelectSoundModule
export SelectSoundModule
import org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil as GeographicMapDirectionUtilModule
export GeographicMapDirectionUtilModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/util/BasicArrayListS as BasicArrayListSModule
export BasicArrayListSModule
import org/allbinary/game/layer/building/SimulatedBuildingPropertiesFactory as SimulatedBuildingPropertiesFactoryModule
export SimulatedBuildingPropertiesFactoryModule
import org/allbinary/game/layer/building/BuildingInfoHudPaintable as BuildingInfoHudPaintableModule
export BuildingInfoHudPaintableModule


# Java field initializers run after the base initializer
proc initFieldsBuildingLayer(this: BuildingLayer) =
    this.buildingLevelCost = 0
    this.productivity = 0
    
    
    
    
    
    
    
    this.local = false
    this.timeDelayHelper = newTimeDelayHelper(3000)
    discard

proc createSimulated*(t: typedesc[BuildingLayer]): BuildingLayer {.discardable.} =
        let nullAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
        let nullIndexedAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
        return newBuildingLayer(RemoteInfo.REMOTE_INFOStatic, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0)

proc initBuildingLayer*(this: BuildingLayer, remoteInfo: RemoteInfo, buildingPropertiesFactory: BuildingPropertiesFactory, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32) =
        initAdvancedRTSGameLayer(this, remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYERStatic, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, newTileLayerPositionIntoViewPosition())
        this.initFieldsBuildingLayer()
        this.setCollidableInferface(newCollidableRTSBehavior(true))
        this.getWaypointBehavior().setWaypoint(newWaypoint(this, SelectSound.getInstance()))
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters(this)
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface
        this.healthBar = buildingPropertiesFactory.getHealthBar(this)
        this.pathsHashtable = buildingPropertiesFactory.getHashtable()
        this.setMaxLevel(30)
        this.setProductivity(1)
        this.setEfficiency(this.calculateEfficiency())
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this)
        this.efficiency = this.efficiencyPerLevel
        this.generateMoveOutOfBuildAreaPaths()
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent(this)

proc newBuildingLayer*(remoteInfo: RemoteInfo, buildingPropertiesFactory: BuildingPropertiesFactory, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): BuildingLayer =
    result = jnewNamed(BuildingLayer(), "org.allbinary.game.layer.building.BuildingLayer")
    initBuildingLayer(result, remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

method initVisibility*(this: BuildingLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) =
        let advancedRTSPlayerLayerInterface: AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(JObject(rtsPlayerLayerInterface))
        if advancedRTSPlayerLayerInterface.isLocalPlayer():
            this.local = true
            this.addVisibility()
            discard
        else:
            this.local = false
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).initVisibility(rtsPlayerLayerInterface)))

method construct*(this: BuildingLayer, rtsPlayerLayerInterface: RTSPlayerLayerInterface) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).construct(rtsPlayerLayerInterface)))
        TrackingEventHandler.getInstance().addListenerInterface(this)

method onMovement*(this: BuildingLayer, trackingEvent: TrackingEvent) =
        try:
            let layerInterface: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(trackingEvent.getLayerInterface()))
            if layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0]:
                layerInterface.onMovementFound(this.trackingEvent)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e)

method processBuiltTick*(this: BuildingLayer, allBinaryLayerManager: AllBinaryLayerManager) =
        if this.getHealthInterface().isDamaged():
            this.setAnimationInterface(this.destroyAnimationInterface)
        if (not this.getHealthInterface().isAlive()):
            if this.isReadyForExplosion():
                let currentFrame: int32 = this.destroyAnimationInterface.getFrame()
                let size: int32 = this.destroyAnimationInterface.getSize() -% 1
                if currentFrame == size and (not this.timeDelayHelper.isTimeTNT()):
                    if (not this.getHealthInterface().isAlive()):
                        this.setDestroyed(true)
                else:
                    this.destroyAnimationInterface.nextFrame()
            else:
                this.setAnimationInterface(this.destroyAnimationInterface)
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                this.shakeListener.onSmallShakeEvent()
                this.vibration.vibrate(this.duration, 0, 0)
                this.timeDelayHelper.setStartTimeTNT()
                this.setReadyForExplosion(true)
        else:
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).processBuiltTick(allBinaryLayerManager)))
        this.indexedButShouldBeRotationAnimationInterface.nextFrame()

method calculateEfficiency*(this: BuildingLayer): int32 {.base, discardable.} =
        return this.efficiencyPerLevel

method getCost*(this: BuildingLayer): int32 {.discardable.} =
        let total: int64 = RTSLayerUtil.getInstance().getCostExponential(int64((this.getLevel() *% this.getBuildingLevelCost())))
        return jToInt32(total)

method getDowngradeCost*(this: BuildingLayer): int32 {.discardable.} =
        let downgradeCost: int64 = RTSLayerUtil.getInstance().getCostExponential(int64(((this.getLevel() -% 1) *% this.getBuildingLevelCost())))
        this.logUtil.putF(jstr("Cost: ") & jstr(downgradeCost), this, "getDowngradeCost")
        return jToInt32(downgradeCost) *% 9 div 10

method getUpgradeCost*(this: BuildingLayer): int32 {.discardable.} =
        let upgradeCost: int64 = RTSLayerUtil.getInstance().getCostExponential(int64(((this.getLevel() +% 1) *% this.getBuildingLevelCost())))
        return jToInt32(upgradeCost)

method downgrade*(this: BuildingLayer) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).downgrade()))
        this.setProductivity(this.getProductivity() -% 1)
        this.setEfficiency(this.getEfficiency() -% this.calculateEfficiency())
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() -% ((this.getLevel() +% 1) *% 100))

method upgrade*(this: BuildingLayer) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).upgrade()))
        this.setProductivity(this.getProductivity() +% 1)
        this.setEfficiency(this.getEfficiency() +% this.calculateEfficiency())
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() +% (this.getLevel() *% 100))

method getBuildingLevelCost*(this: BuildingLayer): int32 {.base, discardable.} =
        return this.buildingLevelCost

method setBuildingLevelCost*(this: BuildingLayer, buildingLevelCost: int32) {.base.} =
        this.buildingLevelCost = buildingLevelCost

method getProductivity*(this: BuildingLayer): int32 {.base, discardable.} =
        return this.productivity

method setProductivity*(this: BuildingLayer, productivity: int32) {.base.} =
        this.productivity = productivity

method getEfficiency*(this: BuildingLayer): int32 {.base, discardable.} =
        return this.efficiency

method setEfficiency*(this: BuildingLayer, efficiency: int32) {.base.} =
        this.efficiency = efficiency

method generateMoveOutOfBuildAreaPaths*(this: BuildingLayer) {.base.} =
        let occupyList: BasicArrayList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        let surroundList: BasicArrayList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
        let NO_DIRECTION: Direction = DirectionFactory.getInstance().NO_DIRECTION
        let geographicMapDirectionUtil: GeographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
        var pathsList: BasicArrayList = nil
        var occupyGeographicMapCellPosition: GeographicMapCellPosition = nil
        var surroundGeographicMapCellPosition: GeographicMapCellPosition = nil
        var list: BasicArrayList = nil
        block:
            var index2: int32 = occupyList.size() -% 1
            while index2 >= 0:
                defer: index2 = index2 -% 1
                pathsList = newBasicArrayListD()
                occupyGeographicMapCellPosition = GeographicMapCellPosition(JObject(occupyList.get(index2)))
                block:
                    var index: int32 = surroundList.size() -% 1
                    while index >= 0:
                        defer: index = index -% 1
                        surroundGeographicMapCellPosition = GeographicMapCellPosition(JObject(surroundList.get(index)))
                        if (not jSame(geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition), NO_DIRECTION)):
                            list = newBasicArrayListS(1)
                            list.add(surroundGeographicMapCellPosition)
                            pathsList.add(list)
                this.pathsHashtable.put(occupyGeographicMapCellPosition, pathsList)

method getMoveOutOfBuildAreaPath*(this: BuildingLayer, geographicMapCellPosition: GeographicMapCellPosition): BasicArrayList {.discardable.} =
        let pathsList: BasicArrayList = BasicArrayList(JObject(this.pathsHashtable.get(geographicMapCellPosition)))
        return pathsList

method getEndGeographicMapCellPositionList*(this: BuildingLayer): BasicArrayList {.discardable.} =
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()

method shouldHandleStartSameAsEnd*(this: BuildingLayer): bool {.discardable.} =
        return false

method paint*(this: BuildingLayer, graphics: Graphics) =
        if this.isVisible():
            jSuperStatement(procCall(AdvancedRTSGameLayer(this).paint(graphics)))
            this.damageFloatersPaintableInterface.paint(graphics)
            this.healthBar.paint(graphics)

method damage*(this: BuildingLayer, damage: int32, damageType: int32) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).damage(damage, damageType)))
        this.damageFloaters.add(damage)
        if damage > 0:
            this.getHealthInterface().damage(damage)

method getDamage*(this: BuildingLayer, damageType: int32): int32 {.discardable.} =
        return 0

method addVisibility*(this: BuildingLayer) {.base.} =
        let geographicMapCellPositionArea: GeographicMapCellPositionAreaBase = this.geographicMapCellPositionAreaBase
        let occupyList: BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(occupyList)
        let surroundList: BasicArrayList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(surroundList)

method removeVisibility*(this: BuildingLayer) {.base.} =
        let occupyList: BasicArrayList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(occupyList)
        let surroundList: BasicArrayList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(surroundList)

method setDestroyed*(this: BuildingLayer, destroyed: bool) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setDestroyed(destroyed)))
        if this.isDestroyed():
            DropCellPositionHistory.getInstance().removeAll(this)
            TrackingEventHandler.getInstance().removeListener(this)
            if this.local:
                this.removeVisibility()
            if (not this.getHealthInterface().isAlive()):
                let damage: int32 = this.getHealthInterface().getMaxHealth()
                if damage > 10:
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance())
                    if damage < 100:
                        this.shakeListener.onSmallShakeEvent()
                        this.vibration.vibrate(this.duration, 0, 0)
                        discard
                    elif damage < 1000:
                        this.shakeListener.onMediumShakeEvent()
                        this.vibration.vibrate(this.duration *% 2, 0, 0)
                        discard
                    elif damage < 3000:
                        this.shakeListener.onLargeShakeEvent()
                        this.vibration.vibrate(this.duration *% 4, 0, 0)

method createHudPaintable*(this: BuildingLayer): SelectionHudPaintable {.discardable.} =
        let buildingInfoHudPaintable: BuildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor())
        buildingInfoHudPaintable.setRtsLayer(this)
        return buildingInfoHudPaintable

method getHudPaintable*(this: BuildingLayer): SelectionHudPaintable {.discardable.} =
        let buildingInfoHudPaintable: BuildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
        return buildingInfoHudPaintable

method getType*(this: BuildingLayer): int32 {.discardable.} =
        return BuildingLayer.getStaticType()

proc getStaticType*(t: typedesc[BuildingLayer]): int32 {.discardable.} =
        return 2

method getRotationAnimationInterface*(this: BuildingLayer): RotationAnimation {.discardable.} =
        return procCall(AdvancedRTSGameLayer(this).getRotationAnimationInterface())

method setFrame*(this: BuildingLayer, index: int32) =
        jSuperStatement(procCall(AdvancedRTSGameLayer(this).setFrame(index)))

when defined(jStaticCheck):
    proc jStaticCheckBuildingLayer() {.used.} =
        discard BuildingLayer.createSimulated()
        discard BuildingLayer.getStaticType()


when declared(newBuildingLayerHook17):
    newBuildingLayerHook17 = proc (remoteInfo: RemoteInfo, buildingPropertiesFactory: BuildingPropertiesFactory, advancedRTSProperties: AdvancedRTSProperties, groupInterface: JArray[Group], rootName: string, name: string, healthInterface: Health, rtsFormInput: RTSFormInput, animationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface: AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface: ProceduralAnimationInterfaceFactoryInterface, rectangle: Rectangle, x: int32, y: int32): AdvancedRTSGameLayer = newBuildingLayer(remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)

