#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/automation/Point as PointModule
export PointModule
import org/allbinary/input/automation/Rectangle as RectangleModule
export RectangleModule

type
    AbstractInputRobot* = ref object of JObject
        logUtil*: LogUtil
        helpSet*: HelpSet

proc newAbstractInputRobot*(helpSet: HelpSet): AbstractInputRobot
proc initAbstractInputRobot*(this: AbstractInputRobot, helpSet: HelpSet)
method getHelpSet*(this: AbstractInputRobot): HelpSet {.base, discardable.}
method mouseMove*(this: AbstractInputRobot, point: Point) {.base.}
method mouseMoveToTarget*(this: AbstractInputRobot, rectangle: Rectangle, x: int32, y: int32) {.base.}
method mouseMoveToTarget*(this: AbstractInputRobot, rectangle: Rectangle) {.base.}
method mouseMove*(this: AbstractInputRobot, x: int32, y: int32) {.base.}
method setHelpSet*(this: AbstractInputRobot, helpSet: HelpSet) {.base.}

import org/allbinary/input/automation/PointHelper as PointHelperModule
export PointHelperModule


# Java field initializers run after the base initializer
proc initFieldsAbstractInputRobot(this: AbstractInputRobot) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initAbstractInputRobot*(this: AbstractInputRobot, helpSet: HelpSet) =
        this.initFieldsAbstractInputRobot()
        this.setHelpSet(helpSet)

proc newAbstractInputRobot*(helpSet: HelpSet): AbstractInputRobot =
    result = jnewNamed(AbstractInputRobot(), "org.allbinary.input.automation.AbstractInputRobot")
    initAbstractInputRobot(result, helpSet)

method getHelpSet*(this: AbstractInputRobot): HelpSet {.base, discardable.} =
        return this.helpSet

method mouseMove*(this: AbstractInputRobot, point: Point) {.base.} =
        this.mouseMove(point.x, point.y)
        this.logUtil.putF(jstr(jstr(jstr("Moved Mouse To: x: ") & jstr(point.x)) & jstr(" y: ")) & jstr(point.y), this, "moveMouse")

method mouseMoveToTarget*(this: AbstractInputRobot, rectangle: Rectangle, x: int32, y: int32) {.base.} =
        var point: Point = PointHelper.getCenterPoint(rectangle)
        this.mouseMove(point.x +% x, point.y +% y)
        this.logUtil.putF(jstr(jstr(jstr(jstr(jstr("Moved Mouse To: x: ") & jstr(point.x)) & jstr(" y: ")) & jstr(point.y)) & jstr(" in the middle of: ")) & jstr(rectangle), this, "moveMouseToTarget")

method mouseMoveToTarget*(this: AbstractInputRobot, rectangle: Rectangle) {.base.} =
        this.mouseMoveToTarget(rectangle, 0, 0)

method mouseMove*(this: AbstractInputRobot, x: int32, y: int32) {.base.} =
        raise newJException("RuntimeException", "")

method setHelpSet*(this: AbstractInputRobot, helpSet: HelpSet) {.base.} =
        this.helpSet = helpSet

