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
import org/allbinary/game/layer/SteeringVisitor as SteeringVisitorModule
export SteeringVisitorModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/unit/UnitWaypointBehavior2 as UnitWaypointBehavior2Module

type
    BuildingSteeringVisitor* = ref object of SteeringVisitor
        jouter*: UnitWaypointBehavior2
        positionList*: BasicArrayList

proc newBuildingSteeringVisitor*(jouter: UnitWaypointBehavior2): BuildingSteeringVisitor
method visit*(this: BuildingSteeringVisitor, anyType: JObject): JObject {.discardable.}
method getPositionList*(this: BuildingSteeringVisitor): BasicArrayList {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule


# Java field initializers run after the base initializer
proc initFieldsBuildingSteeringVisitor(this: BuildingSteeringVisitor) =
    this.positionList = newBasicArrayListD()
    discard

proc initBuildingSteeringVisitor*(this: BuildingSteeringVisitor, jouter: UnitWaypointBehavior2) =
    this.jouter = jouter
    initSteeringVisitor(this)
    this.initFieldsBuildingSteeringVisitor()

proc newBuildingSteeringVisitor*(jouter: UnitWaypointBehavior2): BuildingSteeringVisitor =
    result = jnewNamed(BuildingSteeringVisitor(), "org.allbinary.game.layer.unit.BuildingSteeringVisitor")
    initBuildingSteeringVisitor(result, jouter)

method visit*(this: BuildingSteeringVisitor, anyType: JObject): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            if this.getList().size() > 0:
                let allbinaryLayer: AllBinaryLayer = AllBinaryLayer(JObject(this.getList().get(0)))
                let cellPosition: GeographicMapCellPosition = GeographicMapCellPosition(JObject(this.getPositionList().get(0)))
                let clear: bool = this.jouter.buildingChase(allbinaryLayer, cellPosition)
                if clear:
                    this.getList().clear()
                    this.positionList.clear()
                    return NullUtil.getInstance().NULL_OBJECT
                return BooleanFactory.getInstance().FALSE
            return NullUtil.getInstance().NULL_OBJECT
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
            return NullUtil.getInstance().NULL_OBJECT

method getPositionList*(this: BuildingSteeringVisitor): BasicArrayList {.base, discardable.} =
        return this.positionList

