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
import org/allbinary/input/automation/robot/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/input/automation/robot/Color as ColorModule
export ColorModule
import org/allbinary/input/automation/robot/Point as PointModule
export PointModule

type
    InputRobotInterface* = ref object of JObject

proc newInputRobotInterface*(): InputRobotInterface = InputRobotInterface()



method getName*(this: InputRobotInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getHelpSet*(this: InputRobotInterface): HelpSet {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHelpSet")

method createScreenCapture*(this: InputRobotInterface, screenRect: Rectangle): BufferedImage {.base, discardable.} =
        raise newJException("AbstractMethodError", "createScreenCapture")

method delay*(this: InputRobotInterface, ms: int32) {.base.} =
        raise newJException("AbstractMethodError", "delay")

method getAutoDelay*(this: InputRobotInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAutoDelay")

method getPixelColor*(this: InputRobotInterface, x: int32, y: int32): Color {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPixelColor")

method isAutoWaitForIdle*(this: InputRobotInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isAutoWaitForIdle")

method keyPress*(this: InputRobotInterface, keycode: int32) {.base.} =
        raise newJException("AbstractMethodError", "keyPress")

method keyRelease*(this: InputRobotInterface, keycode: int32) {.base.} =
        raise newJException("AbstractMethodError", "keyRelease")

method getMousePoint*(this: InputRobotInterface): Point {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMousePoint")

method mouseMove*(this: InputRobotInterface, x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseMove")

method mousePress*(this: InputRobotInterface, buttons: int32) {.base.} =
        raise newJException("AbstractMethodError", "mousePress")

method mouseRelease*(this: InputRobotInterface, buttons: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseRelease")

method mouseWheel*(this: InputRobotInterface, wheelAmt: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseWheel")

method setAutoDelay*(this: InputRobotInterface, ms: int32) {.base.} =
        raise newJException("AbstractMethodError", "setAutoDelay")

method setAutoWaitForIdle*(this: InputRobotInterface, isOn: bool) {.base.} =
        raise newJException("AbstractMethodError", "setAutoWaitForIdle")

method toString*(this: InputRobotInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

method waitForIdle*(this: InputRobotInterface) {.base.} =
        raise newJException("AbstractMethodError", "waitForIdle")

method mouseMove*(this: InputRobotInterface, point: Point) {.base.} =
        raise newJException("AbstractMethodError", "mouseMove")

method mouseMoveToTarget*(this: InputRobotInterface, rectangle: Rectangle) {.base.} =
        raise newJException("AbstractMethodError", "mouseMoveToTarget")

method mouseMoveToTarget*(this: InputRobotInterface, rectangle: Rectangle, x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseMoveToTarget")

