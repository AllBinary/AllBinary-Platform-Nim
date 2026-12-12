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
# package org.allbinary.graphics.color

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    ColorTemperatureUtil* = ref object of JObject
        basicColorFactory*: BasicColorFactory

proc newColorTemperatureUtil*(): ColorTemperatureUtil
proc getInstance*(t: typedesc[ColorTemperatureUtil]): ColorTemperatureUtil {.discardable.}
method getBasicColor*(this: ColorTemperatureUtil, thirdTemp: int32): BasicColor {.base, discardable.}


var ColorTemperatureUtil_instanceValue: ColorTemperatureUtil
var ColorTemperatureUtil_instanceSet = false
var ColorTemperatureUtil_instanceFailed = false
proc instance*(t: typedesc[ColorTemperatureUtil]): ColorTemperatureUtil =
    if not ColorTemperatureUtil_instanceSet:
        ColorTemperatureUtil_instanceSet = true
        try:
            ColorTemperatureUtil_instanceValue = newColorTemperatureUtil()
        except JException:
            ColorTemperatureUtil_instanceFailed = true
            raise
    elif ColorTemperatureUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorTemperatureUtil")
    ColorTemperatureUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsColorTemperatureUtil(this: ColorTemperatureUtil) =
    this.basicColorFactory = BasicColorFactory.getInstance()
    discard

proc initColorTemperatureUtil*(this: ColorTemperatureUtil) =
    this.initFieldsColorTemperatureUtil()

proc newColorTemperatureUtil*(): ColorTemperatureUtil =
    result = jnewNamed(ColorTemperatureUtil(), "org.allbinary.graphics.color.ColorTemperatureUtil")
    initColorTemperatureUtil(result)

proc getInstance*(t: typedesc[ColorTemperatureUtil]): ColorTemperatureUtil {.discardable.} =
        return ColorTemperatureUtil.instance

method getBasicColor*(this: ColorTemperatureUtil, thirdTemp: int32): BasicColor {.base, discardable.} =
        var basicColor: BasicColor = this.basicColorFactory.RED
        if thirdTemp > 3700:
            basicColor = this.basicColorFactory.PURPLE
            discard
        elif thirdTemp > 3200:
            basicColor = this.basicColorFactory.BLUE
            discard
        elif thirdTemp > 2700:
            basicColor = this.basicColorFactory.PUCE
            discard
        elif thirdTemp > 2200:
            basicColor = this.basicColorFactory.WHITE
            discard
        elif thirdTemp > 1700:
            basicColor = this.basicColorFactory.GREEN
            discard
        elif thirdTemp > 1200:
            basicColor = this.basicColorFactory.YELLOW
            discard
        elif thirdTemp > 700:
            basicColor = this.basicColorFactory.ORANGE
        return basicColor

when defined(jStaticCheck):
    proc jStaticCheckColorTemperatureUtil() {.used.} =
        discard ColorTemperatureUtil.getInstance()
        discard ColorTemperatureUtil.instance


when defined(jClinits):
    proc jclinitColorTemperatureUtil*() =
        discard ColorTemperatureUtil.instance


