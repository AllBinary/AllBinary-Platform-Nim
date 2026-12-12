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
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/CollidableCompositeLayer as CollidableCompositeLayerModule
export CollidableCompositeLayerModule
import org/allbinary/game/layer/CollidableRTSBehavior as CollidableRTSBehaviorModule
export CollidableRTSBehaviorModule
import org/allbinary/game/layer/geographic/map/LayerPartialCellPositionsUtil as LayerPartialCellPositionsUtilModule
export LayerPartialCellPositionsUtilModule
import org/allbinary/game/layer/unit/SimpleSteeringVisitor as SimpleSteeringVisitorModule
export SimpleSteeringVisitorModule
import org/allbinary/game/layer/unit/UnitLayer as UnitLayerModule
export UnitLayerModule

type
    CollidableUnitBehavior* = ref object of CollidableRTSBehavior
        layerPartialCellPositionsUtil*: LayerPartialCellPositionsUtil
        simpleSteeringVisitor*: SimpleSteeringVisitor

proc newCollidableUnitBehavior*(collidable: bool): CollidableUnitBehavior
proc initCollidableUnitBehavior*(this: CollidableUnitBehavior, collidable: bool)
method collideNone*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer)
method steer*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer): bool {.base, discardable.}
method chase*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer) {.base.}
method collideUnit*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, unitLayer: UnitLayer) {.base.}

import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import org/allbinary/game/layer/SteeringVisitor as SteeringVisitorModule
export SteeringVisitorModule
import org/allbinary/game/layer/AdvancedRTSGameLayer as AdvancedRTSGameLayerModule
export AdvancedRTSGameLayerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/input/event/GameKeyEventFactory as GameKeyEventFactoryModule
export GameKeyEventFactoryModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/layer/TiledLayerUtil as TiledLayerUtilModule
export TiledLayerUtilModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory as DropCellPositionHistoryModule
export DropCellPositionHistoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsCollidableUnitBehavior(this: CollidableUnitBehavior) =
    this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance()
    this.simpleSteeringVisitor = newSimpleSteeringVisitor(this)
    discard

proc initCollidableUnitBehavior*(this: CollidableUnitBehavior, collidable: bool) =
        initCollidableRTSBehavior(this, collidable)
        this.initFieldsCollidableUnitBehavior()

proc newCollidableUnitBehavior*(collidable: bool): CollidableUnitBehavior =
    result = jnewNamed(CollidableUnitBehavior(), "org.allbinary.game.layer.unit.CollidableUnitBehavior")
    initCollidableUnitBehavior(result, collidable)

method collideNone*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer) =
        this.chase(ownerLayer, collidableInterfaceCompositeInterface)
        let rtsLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(collidableInterfaceCompositeInterface))
        if rtsLayer.getType() == UnitLayer.getStaticType():
            this.collideUnit(ownerLayer, UnitLayer(JObject(rtsLayer)))

method steer*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer): bool {.base, discardable.} =
        let ownerUnitLayer: UnitLayer = UnitLayer(JObject(ownerLayer))
        let unitLayer: UnitLayer = UnitLayer(JObject(collidableInterfaceCompositeInterface))
        let angleInfo2: AngleInfo = unitLayer.getRotationAnimationInterface().getAngleInfoP()
        let angleInfo: AngleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP()
        let angle: int32 = angleInfo.getAngle() -% angleInfo2.getAngle()
        if angle < 90 or angle > 270:
            return true
        elif angle >= 90 or angle <= 270:
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory.getInstance().getInstanceForKey(ownerUnitLayer, Canvas.RIGHT))
            return false
        raise newJException("Exception", "Error")

method chase*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer) {.base.} =
        let rtsLayer: AdvancedRTSGameLayer = AdvancedRTSGameLayer(JObject(collidableInterfaceCompositeInterface))
        if rtsLayer.getType() == UnitLayer.getStaticType():
            if (not this.simpleSteeringVisitor.getList().contains(collidableInterfaceCompositeInterface)):
                this.simpleSteeringVisitor.getList().add(collidableInterfaceCompositeInterface)
            let ownerUnitLayer: UnitLayer = UnitLayer(JObject(ownerLayer))
            let list: BasicArrayList = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList()
            if (not list.contains(this.simpleSteeringVisitor)):
                list.add(this.simpleSteeringVisitor)

method collideUnit*(this: CollidableUnitBehavior, ownerLayer: CollidableCompositeLayer, unitLayer: UnitLayer) {.base.} =
        let ownerUnitLayer: UnitLayer = UnitLayer(JObject(ownerLayer))
        let partialPositionList: BasicArrayList = UnitLayer.getPartialpositionlist()
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(ownerUnitLayer.allBinaryGameLayerManagerP))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        let basicGeographicMap: BasicGeographicMap = geographicMapInterface
        let dropCellPositionHistory: DropCellPositionHistory = DropCellPositionHistory.getInstance()
        let tiledLayerUtil: TiledLayerUtil = TiledLayerUtil.getInstance()
        let tiledLayer: AllBinaryTiledLayer = basicGeographicMap.getAllBinaryTiledLayer()
        if ownerLayer.getXP() < unitLayer.getXP() and ownerLayer.getX2() > unitLayer.getXP():
            let diff: int32 = ownerLayer.getWidth() +% 1
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList)
            if (not dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)):
                var x: int32 = unitLayer.getXP() -% diff
                var y: int32 = ownerLayer.getYP()
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList)
            if (not dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)):
                var x: int32 = unitLayer.getXP() +% diff
                var y: int32 = unitLayer.getYP()
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight())
                unitLayer.setPosition(x, y, unitLayer.getZP())
        if ownerLayer.getYP() < unitLayer.getYP() and ownerLayer.getY2() > unitLayer.getYP():
            var diff: int32 = ownerLayer.getHeight() +% 1
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList)
            if (not dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)):
                var x: int32 = ownerLayer.getXP()
                var y: int32 = unitLayer.getYP() -% diff
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList)
            if (not dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)):
                var x: int32 = unitLayer.getXP()
                var y: int32 = unitLayer.getYP() +% diff
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth())
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight())
                unitLayer.setPosition(x, y, unitLayer.getZP())

when declared(newCollidableUnitBehaviorHook1):
    newCollidableUnitBehaviorHook1 = proc (collidable: bool): CollidableRTSBehavior = newCollidableUnitBehavior(collidable)

