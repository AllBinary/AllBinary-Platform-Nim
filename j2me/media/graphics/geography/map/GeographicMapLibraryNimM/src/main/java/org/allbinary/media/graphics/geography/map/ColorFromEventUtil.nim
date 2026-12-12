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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    ColorFromEventUtil* = ref object of JObject
        YELLOW*: BasicColor
        COLOR_INT*: int32

proc newColorFromEventUtil*(): ColorFromEventUtil
proc getInstance*(t: typedesc[ColorFromEventUtil]): ColorFromEventUtil {.discardable.}
method getForegroundColor*(this: ColorFromEventUtil, gameCanvasInterface: AllBinaryGameCanvas): BasicColor {.base, discardable.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

var ColorFromEventUtil_instanceValue: ColorFromEventUtil
var ColorFromEventUtil_instanceSet = false
var ColorFromEventUtil_instanceFailed = false
proc instance*(t: typedesc[ColorFromEventUtil]): ColorFromEventUtil =
    if not ColorFromEventUtil_instanceSet:
        ColorFromEventUtil_instanceSet = true
        try:
            ColorFromEventUtil_instanceValue = newColorFromEventUtil()
        except JException:
            ColorFromEventUtil_instanceFailed = true
            raise
    elif ColorFromEventUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorFromEventUtil")
    ColorFromEventUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsColorFromEventUtil(this: ColorFromEventUtil) =
    this.YELLOW = BasicColorFactory.getInstance().YELLOW
    this.COLOR_INT = this.YELLOW.intValue()
    discard

proc initColorFromEventUtil*(this: ColorFromEventUtil) =
    this.initFieldsColorFromEventUtil()

proc newColorFromEventUtil*(): ColorFromEventUtil =
    result = jnewNamed(ColorFromEventUtil(), "org.allbinary.media.graphics.geography.map.ColorFromEventUtil")
    initColorFromEventUtil(result)

proc getInstance*(t: typedesc[ColorFromEventUtil]): ColorFromEventUtil {.discardable.} =
        return ColorFromEventUtil.instance

method getForegroundColor*(this: ColorFromEventUtil, gameCanvasInterface: AllBinaryGameCanvas): BasicColor {.base, discardable.} =
        var color: BasicColor = this.YELLOW
        let geographicMapCompositeInterface: GeographicMapCompositeInterface = GeographicMapCompositeInterface(JObject(gameCanvasInterface.getLayerManager()))
        let geographicMapInterface: BasicGeographicMap = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        if (not jIsNil(geographicMapInterface)):
            let foregroundBasicColor: BasicColor = geographicMapInterface.getForegroundBasicColor()
            color = foregroundBasicColor
        return color

when defined(jStaticCheck):
    proc jStaticCheckColorFromEventUtil() {.used.} =
        discard ColorFromEventUtil.getInstance()
        discard ColorFromEventUtil.instance


when defined(jClinits):
    proc jclinitColorFromEventUtil*() =
        discard ColorFromEventUtil.instance


