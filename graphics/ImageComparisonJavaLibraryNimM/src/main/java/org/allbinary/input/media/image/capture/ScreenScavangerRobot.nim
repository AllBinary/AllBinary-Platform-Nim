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
# package org.allbinary.input.media.image.capture

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/Rectangle as RectangleModule
export RectangleModule
import java/awt/Toolkit as ToolkitModule
export ToolkitModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    ScreenScavangerRobot* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newScreenScavangerRobot*(): ScreenScavangerRobot
proc initScreenScavangerRobot*(this: ScreenScavangerRobot)
method getScreenAsBufferedImages*(this: ScreenScavangerRobot): JArray[BufferedImage] {.base, discardable.}

import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule


# Java field initializers run after the base initializer
proc initFieldsScreenScavangerRobot(this: ScreenScavangerRobot) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initScreenScavangerRobot*(this: ScreenScavangerRobot) =
        this.initFieldsScreenScavangerRobot()
        discard

proc newScreenScavangerRobot*(): ScreenScavangerRobot =
    result = jnewNamed(ScreenScavangerRobot(), "org.allbinary.input.media.image.capture.ScreenScavangerRobot")
    initScreenScavangerRobot(result)

method getScreenAsBufferedImages*(this: ScreenScavangerRobot): JArray[BufferedImage] {.base, discardable.} =
        this.logUtil.putF(this.commonStrings.START, this, "getScreenAsBufferedImages")
        let dimScreenSize: Dimension = Toolkit.getDefaultToolkit().getScreenSize()
        let rectScreenSize: Rectangle = newRectangle(dimScreenSize)
        let robotHashtable: ABHashtable = InputRobotFactory.getInstance().get()
        var bufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](1, default(BufferedImage))
        var index: int32 = 0
        let inputRobotInterface: InputRobotInterface = InputRobotInterface(JObject(robotHashtable.get("Java Robot")))
        bufferedImageArray[index] = inputRobotInterface.createScreenCapture(rectScreenSize)
        this.logUtil.putF("Finish", this, "getScreenAsBufferedImages")
        return bufferedImageArray

