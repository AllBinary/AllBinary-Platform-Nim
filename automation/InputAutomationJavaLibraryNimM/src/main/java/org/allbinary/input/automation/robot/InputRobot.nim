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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/input/automation/robot/Robot as RobotModule
export RobotModule
import org/allbinary/input/automation/robot/GraphicsDevice as GraphicsDeviceModule
export GraphicsDeviceModule
import org/allbinary/input/automation/robot/Point as PointModule
export PointModule
import org/allbinary/input/automation/robot/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/input/automation/robot/Color as ColorModule
export ColorModule

type
    InputRobot* = ref object of InputRobotInterface
        logUtil*: LogUtil
        robot*: Robot

proc newInputRobot*(graphicsDevice: GraphicsDevice): InputRobot
proc initInputRobot*(this: InputRobot, graphicsDevice: GraphicsDevice)
method getName*(this: InputRobot): string {.discardable.}
method getHelpSet*(this: InputRobot): HelpSet {.discardable.}
method getMousePoint*(this: InputRobot): Point {.discardable.}
method mouseMoveToTarget*(this: InputRobot, rectangle: Rectangle, x: int32, y: int32)
method mouseMove*(this: InputRobot, point: Point)
method mouseMove*(this: InputRobot, x: int32, y: int32)
method mouseMoveToTarget*(this: InputRobot, rectangle: Rectangle)
method createScreenCapture*(this: InputRobot, screenRect: Rectangle): BufferedImage {.discardable.}
method delay*(this: InputRobot, ms: int32)
method getAutoDelay*(this: InputRobot): int32 {.discardable.}
method getPixelColor*(this: InputRobot, x: int32, y: int32): Color {.discardable.}
method isAutoWaitForIdle*(this: InputRobot): bool {.discardable.}
method keyPress*(this: InputRobot, keycode: int32)
method keyRelease*(this: InputRobot, keycode: int32)
method mouseMove*(this: InputRobot, x: int32, y: int32)
method mousePress*(this: InputRobot, buttons: int32)
method mouseRelease*(this: InputRobot, buttons: int32)
method mouseWheel*(this: InputRobot, wheelAmt: int32)
method setAutoDelay*(this: InputRobot, ms: int32)
method setAutoWaitForIdle*(this: InputRobot, isOn: bool)
method toString*(this: InputRobot): string {.discardable.}
method waitForIdle*(this: InputRobot)
method on*(this: InputRobot) {.base.}
method off*(this: InputRobot) {.base.}

var InputRobot_NAMEValue: string
var InputRobot_NAMESet = false
var InputRobot_NAMEFailed = false
proc NAME*(t: typedesc[InputRobot]): string =
    if not InputRobot_NAMESet:
        InputRobot_NAMESet = true
        try:
            InputRobot_NAMEValue = "Java Robot"
        except JException:
            InputRobot_NAMEFailed = true
            raise
    elif InputRobot_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputRobot")
    InputRobot_NAMEValue

import org/allbinary/input/automation/PointHelper as PointHelperModule
export PointHelperModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/input/automation/robot/MouseInfo as MouseInfoModule
export MouseInfoModule


# Java field initializers run after the base initializer
proc initFieldsInputRobot(this: InputRobot) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initInputRobot*(this: InputRobot, graphicsDevice: GraphicsDevice) =
        this.initFieldsInputRobot()
        this.robot = newRobot(graphicsDevice)

proc newInputRobot*(graphicsDevice: GraphicsDevice): InputRobot =
    result = jnewNamed(InputRobot(), "org.allbinary.input.automation.robot.InputRobot")
    initInputRobot(result, graphicsDevice)

method getName*(this: InputRobot): string {.discardable.} =
        return InputRobot.NAME

method getHelpSet*(this: InputRobot): HelpSet {.discardable.} =
        return nil

method getMousePoint*(this: InputRobot): Point {.discardable.} =
        let point: Point = MouseInfo.getPointerInfo().getLocation()
        return point

method mouseMoveToTarget*(this: InputRobot, rectangle: Rectangle, x: int32, y: int32) =
        let point: Point = PointHelper.getCenterPoint(rectangle)
        this.robot.mouseMove(point.x +% x, point.y +% y)
        let message: string = newStringMaker().append("Moved Mouse To: x: ").appendint(point.x).append(" y: ").appendint(point.y).append(" in the middle of: ").append(StringUtil.getInstance().toString(rectangle)).toString()
        this.logUtil.putF(message, this, "moveMouseToTarget")

method mouseMove*(this: InputRobot, point: Point) =
        this.mouseMove(point.x, point.y)

method mouseMove*(this: InputRobot, x: int32, y: int32) =
        this.robot.mouseMove(x, y)
        let message: string = newStringMaker().append("Moved Mouse To: x: ").appendint(x).append(" y: ").appendint(y).toString()
        this.logUtil.putF(message, this, "moveMouse")

method mouseMoveToTarget*(this: InputRobot, rectangle: Rectangle) =
        this.mouseMoveToTarget(rectangle, 0, 0)

method createScreenCapture*(this: InputRobot, screenRect: Rectangle): BufferedImage {.discardable.} =
        return this.robot.createScreenCapture(screenRect)

method delay*(this: InputRobot, ms: int32) =
        this.robot.delay(ms)

method getAutoDelay*(this: InputRobot): int32 {.discardable.} =
        return this.robot.getAutoDelay()

method getPixelColor*(this: InputRobot, x: int32, y: int32): Color {.discardable.} =
        return this.robot.getPixelColor(x, y)

method isAutoWaitForIdle*(this: InputRobot): bool {.discardable.} =
        return this.robot.isAutoWaitForIdle()

method keyPress*(this: InputRobot, keycode: int32) =
        this.robot.keyPress(keycode)

method keyRelease*(this: InputRobot, keycode: int32) =
        this.robot.keyRelease(keycode)

method mouseMove*(this: InputRobot, x: int32, y: int32) =
        this.robot.mouseMove(x, y)

method mousePress*(this: InputRobot, buttons: int32) =
        this.robot.mousePress(buttons)

method mouseRelease*(this: InputRobot, buttons: int32) =
        this.robot.mouseRelease(buttons)

method mouseWheel*(this: InputRobot, wheelAmt: int32) =
        this.robot.mouseWheel(wheelAmt)

method setAutoDelay*(this: InputRobot, ms: int32) =
        this.robot.setAutoDelay(ms)

method setAutoWaitForIdle*(this: InputRobot, isOn: bool) =
        this.robot.setAutoWaitForIdle(isOn)

method toString*(this: InputRobot): string {.discardable.} =
        return this.robot.toString()

method waitForIdle*(this: InputRobot) =
        this.robot.waitForIdle()

method on*(this: InputRobot) {.base.} =
        discard

method off*(this: InputRobot) {.base.} =
        discard

