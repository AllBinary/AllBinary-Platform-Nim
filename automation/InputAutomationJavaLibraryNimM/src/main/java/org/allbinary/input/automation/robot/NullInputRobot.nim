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
# package org.allbinary.input.automation.robot

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/input/automation/AbstractInputRobot as AbstractInputRobotModule
export AbstractInputRobotModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/input/automation/robot/Point as PointModule
export PointModule
import org/allbinary/input/automation/robot/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/input/automation/robot/Color as ColorModule
export ColorModule

type
    NullInputRobot* = ref object of AbstractInputRobot
        logUtilOfNullInputRobot*: LogUtil

converter jAsInputRobotInterface*(value: NullInputRobot): InputRobotInterface = cast[InputRobotInterface](value)
proc newNullInputRobot*(): NullInputRobot
proc initNullInputRobot*(this: NullInputRobot)
method getName*(this: NullInputRobot): string {.base, discardable.}
method getHelpSet*(this: NullInputRobot): HelpSet {.discardable.}
method getMousePoint*(this: NullInputRobot): Point {.base, discardable.}
method keyPress*(this: NullInputRobot, keycode: int32) {.base.}
method keyRelease*(this: NullInputRobot, keycode: int32) {.base.}
method mouseMove*(this: NullInputRobot, x: int32, y: int32)
method mousePress*(this: NullInputRobot, buttons: int32) {.base.}
method mouseRelease*(this: NullInputRobot, buttons: int32) {.base.}
method createScreenCapture*(this: NullInputRobot, screenRect: Rectangle): BufferedImage {.base, discardable.}
method delay*(this: NullInputRobot, ms: int32) {.base.}
method getAutoDelay*(this: NullInputRobot): int32 {.base, discardable.}
method getPixelColor*(this: NullInputRobot, x: int32, y: int32): Color {.base, discardable.}
method isAutoWaitForIdle*(this: NullInputRobot): bool {.base, discardable.}
method mouseWheel*(this: NullInputRobot, wheelAmt: int32) {.base.}
method setAutoDelay*(this: NullInputRobot, ms: int32) {.base.}
method setAutoWaitForIdle*(this: NullInputRobot, isOn: bool) {.base.}
method toString*(this: NullInputRobot): string {.discardable.}
method waitForIdle*(this: NullInputRobot) {.base.}
method mouseMove*(this: NullInputRobot, point: Point)
method mouseMoveToTarget*(this: NullInputRobot, rectangle: Rectangle)
method mouseMoveToTarget*(this: NullInputRobot, rectangle: Rectangle, x: int32, y: int32)

var NullInputRobot_LIBRARY_NAMEValue: string
var NullInputRobot_LIBRARY_NAMESet = false
var NullInputRobot_LIBRARY_NAMEFailed = false
proc LIBRARY_NAME*(t: typedesc[NullInputRobot]): string =
    if not NullInputRobot_LIBRARY_NAMESet:
        NullInputRobot_LIBRARY_NAMESet = true
        try:
            NullInputRobot_LIBRARY_NAMEValue = "null"
        except JException:
            NullInputRobot_LIBRARY_NAMEFailed = true
            raise
    elif NullInputRobot_LIBRARY_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullInputRobot")
    NullInputRobot_LIBRARY_NAMEValue

var NullInputRobot_NAMEValue: string
var NullInputRobot_NAMESet = false
var NullInputRobot_NAMEFailed = false
proc NAME*(t: typedesc[NullInputRobot]): string =
    if not NullInputRobot_NAMESet:
        NullInputRobot_NAMESet = true
        try:
            NullInputRobot_NAMEValue = "NULL"
        except JException:
            NullInputRobot_NAMEFailed = true
            raise
    elif NullInputRobot_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullInputRobot")
    NullInputRobot_NAMEValue

import org/allbinary/input/automation/PointFactory as PointFactoryModule
export PointFactoryModule


# Java field initializers run after the base initializer
proc initFieldsNullInputRobot(this: NullInputRobot) =
    this.logUtilOfNullInputRobot = LogUtil.getInstance()
    discard

proc initNullInputRobot*(this: NullInputRobot) =
        initAbstractInputRobot(this, nil)
        this.initFieldsNullInputRobot()

proc newNullInputRobot*(): NullInputRobot =
    result = jnewNamed(NullInputRobot(), "org.allbinary.input.automation.robot.NullInputRobot")
    initNullInputRobot(result)

method getName*(this: NullInputRobot): string {.base, discardable.} =
        return NullInputRobot.NAME

method getHelpSet*(this: NullInputRobot): HelpSet {.discardable.} =
        return nil

method getMousePoint*(this: NullInputRobot): Point {.base, discardable.} =
        return PointFactory.getInstance(0, 0)

method keyPress*(this: NullInputRobot, keycode: int32) {.base.} =
        this.logUtilOfNullInputRobot.putF(jstr("KeyCode: ") & jstr(keycode), this, "keyPress")

method keyRelease*(this: NullInputRobot, keycode: int32) {.base.} =
        this.logUtilOfNullInputRobot.putF(jstr("KeyCode: ") & jstr(keycode), this, "keyRelease")

method mouseMove*(this: NullInputRobot, x: int32, y: int32) =
        this.logUtilOfNullInputRobot.putF(jstr(jstr(jstr("X: ") & jstr(x)) & jstr(" Y: ")) & jstr(y), this, "mouseMove")

method mousePress*(this: NullInputRobot, buttons: int32) {.base.} =
        this.logUtilOfNullInputRobot.putF(jstr("Buttons: ") & jstr(buttons), this, "mousePress")

method mouseRelease*(this: NullInputRobot, buttons: int32) {.base.} =
        this.logUtilOfNullInputRobot.putF(jstr("Buttons: ") & jstr(buttons), this, "mouseRelease")

method createScreenCapture*(this: NullInputRobot, screenRect: Rectangle): BufferedImage {.base, discardable.} =
        return nil

method delay*(this: NullInputRobot, ms: int32) {.base.} =
        discard

method getAutoDelay*(this: NullInputRobot): int32 {.base, discardable.} =
        return -1

method getPixelColor*(this: NullInputRobot, x: int32, y: int32): Color {.base, discardable.} =
        return nil

method isAutoWaitForIdle*(this: NullInputRobot): bool {.base, discardable.} =
        return false

method mouseWheel*(this: NullInputRobot, wheelAmt: int32) {.base.} =
        discard

method setAutoDelay*(this: NullInputRobot, ms: int32) {.base.} =
        discard

method setAutoWaitForIdle*(this: NullInputRobot, isOn: bool) {.base.} =
        discard

method toString*(this: NullInputRobot): string {.discardable.} =
        return "DirectXWindowsInputRobot"

method waitForIdle*(this: NullInputRobot) {.base.} =
        discard

method mouseMove*(this: NullInputRobot, point: Point) =
        jSuperStatement(procCall(AbstractInputRobot(this).mouseMove(point)))

method mouseMoveToTarget*(this: NullInputRobot, rectangle: Rectangle) =
        jSuperStatement(procCall(AbstractInputRobot(this).mouseMoveToTarget(rectangle)))

method mouseMoveToTarget*(this: NullInputRobot, rectangle: Rectangle, x: int32, y: int32) =
        jSuperStatement(procCall(AbstractInputRobot(this).mouseMoveToTarget(rectangle, x, y)))

when declared(newNullInputRobotHook0):
    newNullInputRobotHook0 = proc (): AbstractInputRobot = newNullInputRobot()

