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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/LinePathAnimation as LinePathAnimationModule
export LinePathAnimationModule
import org/allbinary/game/layer/PathFindingLayerInterface as PathFindingLayerInterfaceModule
export PathFindingLayerInterfaceModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule

type
    PathAnimation* = ref object of Animation
        logUtil*: LogUtil
        linePathAnimation*: LinePathAnimation
        pathFindingLayer*: PathFindingLayerInterface
        allBinaryGameLayerManagerP*: AllBinaryGameLayerManager
        startColor*: BasicColor
        middleColor*: BasicColor
        endColor*: BasicColor

proc newPathAnimation*(pathFindingLayer: PathFindingLayerInterface, linePathAnimation: LinePathAnimation): PathAnimation
proc initPathAnimation*(this: PathAnimation, pathFindingLayer: PathFindingLayerInterface, linePathAnimation: LinePathAnimation)
method setAllBinaryGameLayerManager*(this: PathAnimation, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.}
method nextFrame*(this: PathAnimation)
method paintXY*(this: PathAnimation, graphics: Graphics, x: int32, y: int32)

import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/displayable/CanvasStrings as CanvasStringsModule
export CanvasStringsModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/WaypointBehaviorBase as WaypointBehaviorBaseModule
export WaypointBehaviorBaseModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule


# Java field initializers run after the base initializer
proc initFieldsPathAnimation(this: PathAnimation) =
    this.logUtil = LogUtil.getInstance()
    
    
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance()
    this.startColor = BasicColorFactory.getInstance().RED
    this.middleColor = BasicColorFactory.getInstance().BLUE
    this.endColor = BasicColorFactory.getInstance().GREEN
    discard

proc initPathAnimation*(this: PathAnimation, pathFindingLayer: PathFindingLayerInterface, linePathAnimation: LinePathAnimation) =
        initAnimation(this)
        this.initFieldsPathAnimation()
        this.pathFindingLayer = pathFindingLayer
        this.linePathAnimation = linePathAnimation

proc newPathAnimation*(pathFindingLayer: PathFindingLayerInterface, linePathAnimation: LinePathAnimation): PathAnimation =
    result = jnewNamed(PathAnimation(), "org.allbinary.game.layer.PathAnimation")
    initPathAnimation(result, pathFindingLayer, linePathAnimation)

method setAllBinaryGameLayerManager*(this: PathAnimation, allBinaryGameLayerManager: AllBinaryGameLayerManager) {.base.} =
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager

method nextFrame*(this: PathAnimation) =
        discard

method paintXY*(this: PathAnimation, graphics: Graphics, x: int32, y: int32) =
        try:
            let waypointBehaviorBase: WaypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior()
            if (not jIsNil(waypointBehaviorBase)):
                let geographicMapCellHistory: GeographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory()
                let list: BasicArrayList = geographicMapCellHistory.getTracked()
                let size: int32 = list.size()
                if size > 0:
                    let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(this.allBinaryGameLayerManagerP))
                    let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
                    let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    var geographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    var nextPoint: GPoint = nil
                    var point: GPoint = nil
                    var start: int32 = size -% 2
                    block:
                        var index: int32 = 0
                        while index < size -% 1:
                            defer: index = index +% 1
                            if index == start:
                                this.setBasicColorP(this.startColor)
                                this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                                discard
                            elif geographicMapCellHistory.isVisited(geographicMapCellPosition):
                                this.setBasicColorP(this.endColor)
                                this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                                discard
                            else:
                                this.setBasicColorP(this.middleColor)
                                this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor())
                            geographicMapCellPosition = GeographicMapCellPosition(JObject(list.get(index)))
                            point = geographicMapCellPosition.getMidPoint()
                            geographicMapCellPosition = GeographicMapCellPosition(JObject(list.get(index +% 1)))
                            nextPoint = geographicMapCellPosition.getMidPoint()
                            this.linePathAnimation.paint(graphics, point, nextPoint, tiledLayer)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF("Cleared Target", this, CanvasStrings.getInstance().PAINT)

when declared(newPathAnimationHook2):
    newPathAnimationHook2 = proc (pathFindingLayer: PathFindingLayerInterface, linePathAnimation: LinePathAnimation): Animation = newPathAnimation(pathFindingLayer, linePathAnimation)

