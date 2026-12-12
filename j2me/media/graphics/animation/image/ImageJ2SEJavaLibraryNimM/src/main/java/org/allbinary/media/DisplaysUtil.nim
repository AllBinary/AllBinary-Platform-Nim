#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Dimension as DimensionModule
export DimensionModule
import java/awt/DisplayMode as DisplayModeModule
export DisplayModeModule
import java/awt/GraphicsDevice as GraphicsDeviceModule
export GraphicsDeviceModule
import java/awt/GraphicsEnvironment as GraphicsEnvironmentModule
export GraphicsEnvironmentModule
import java/awt/Toolkit as ToolkitModule
export ToolkitModule
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule

type
    DisplaysUtil* = ref object of JObject

proc newDisplaysUtil*(): DisplaysUtil
proc getInstance*(t: typedesc[DisplaysUtil]): DisplaysUtil {.discardable.}
method getPrimaryScreenSize*(this: DisplaysUtil): Rectangle {.base, discardable.}
method getScreenSizesAsRectangleArray*(this: DisplaysUtil): JArray[Rectangle] {.base, discardable.}

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule

var DisplaysUtil_instanceValue: DisplaysUtil
var DisplaysUtil_instanceSet = false
var DisplaysUtil_instanceFailed = false
proc instance*(t: typedesc[DisplaysUtil]): DisplaysUtil =
    if not DisplaysUtil_instanceSet:
        DisplaysUtil_instanceSet = true
        try:
            DisplaysUtil_instanceValue = newDisplaysUtil()
        except JException:
            DisplaysUtil_instanceFailed = true
            raise
    elif DisplaysUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplaysUtil")
    DisplaysUtil_instanceValue


proc initDisplaysUtil*(this: DisplaysUtil) =
    discard

proc newDisplaysUtil*(): DisplaysUtil =
    result = jnewNamed(DisplaysUtil(), "org.allbinary.media.DisplaysUtil")
    initDisplaysUtil(result)

proc getInstance*(t: typedesc[DisplaysUtil]): DisplaysUtil {.discardable.} =
        return DisplaysUtil.instance

method getPrimaryScreenSize*(this: DisplaysUtil): Rectangle {.base, discardable.} =
        let dimension: Dimension = Toolkit.getDefaultToolkit().getScreenSize()
        return newRectangle(PointFactory.getInstance().ZERO_ZERO, dimension.width, dimension.height)

method getScreenSizesAsRectangleArray*(this: DisplaysUtil): JArray[Rectangle] {.base, discardable.} =
        let graphicsEnvironment: GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment()
        let graphicsDeviceArray: JArray[GraphicsDevice] = graphicsEnvironment.getScreenDevices()
        var graphicsDevice: GraphicsDevice = nil
        var displayMode: DisplayMode = nil
        var rectangle: Rectangle = nil
        let size: int32 = graphicsDeviceArray.length
        let rectangleArray: JArray[Rectangle] = newJArray[Rectangle](size, default(Rectangle))
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                graphicsDevice = graphicsDeviceArray[index]
                displayMode = graphicsDevice.getDisplayMode()
                rectangle = newRectangle(PointFactory.getInstance().ZERO_ZERO, displayMode.getWidth(), displayMode.getHeight())
                rectangleArray[index] = rectangle
        return rectangleArray

when defined(jStaticCheck):
    proc jStaticCheckDisplaysUtil() {.used.} =
        discard DisplaysUtil.getInstance()
        discard DisplaysUtil.instance


when defined(jClinits):
    proc jclinitDisplaysUtil*() =
        discard DisplaysUtil.instance


