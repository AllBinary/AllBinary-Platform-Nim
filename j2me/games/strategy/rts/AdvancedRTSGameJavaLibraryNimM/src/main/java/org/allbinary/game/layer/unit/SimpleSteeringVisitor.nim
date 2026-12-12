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
import org/allbinary/game/layer/unit/CollidableUnitBehavior as CollidableUnitBehaviorModule

type
    SimpleSteeringVisitor* = ref object of SteeringVisitor
        jouter*: CollidableUnitBehavior

proc newSimpleSteeringVisitor*(jouter: CollidableUnitBehavior): SimpleSteeringVisitor
method visit*(this: SimpleSteeringVisitor, anyType: JObject): JObject {.discardable.}

import org/allbinary/game/layer/CollidableCompositeLayer as CollidableCompositeLayerModule
export CollidableCompositeLayerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


proc initSimpleSteeringVisitor*(this: SimpleSteeringVisitor, jouter: CollidableUnitBehavior) =
    this.jouter = jouter
    initSteeringVisitor(this)

proc newSimpleSteeringVisitor*(jouter: CollidableUnitBehavior): SimpleSteeringVisitor =
    result = jnewNamed(SimpleSteeringVisitor(), "org.allbinary.game.layer.unit.SimpleSteeringVisitor")
    initSimpleSteeringVisitor(result, jouter)

method visit*(this: SimpleSteeringVisitor, anyType: JObject): JObject {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            let ownerLayer: CollidableCompositeLayer = CollidableCompositeLayer(JObject(anyType))
            if this.getList().size() > 0:
                let allbinaryLayer: CollidableCompositeLayer = CollidableCompositeLayer(JObject(this.getList().get(0)))
                var clear: bool = this.jouter.steer(ownerLayer, allbinaryLayer)
                if clear:
                    this.getList().clear()
                    return NullUtil.getInstance().NULL_OBJECT
                return BooleanFactory.getInstance().TRUE
            return NullUtil.getInstance().NULL_OBJECT
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            logUtil.put(commonStrings.EXCEPTION, this, "visit", e)
            return NullUtil.getInstance().NULL_OBJECT

