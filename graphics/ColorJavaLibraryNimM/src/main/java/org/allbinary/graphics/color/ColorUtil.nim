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
# package org.allbinary.graphics.color

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/color/Color as ColorModule
export ColorModule

type
    ColorUtil* = ref object of JObject

proc newColorUtil*(): ColorUtil
proc getInstance*(t: typedesc[ColorUtil]): ColorUtil {.discardable.}
method isGreyishOrWhiteLike*(this: ColorUtil, color: Color): bool {.base, discardable.}
method isDark*(this: ColorUtil, color: Color): bool {.base, discardable.}


var ColorUtil_instanceValue: ColorUtil
var ColorUtil_instanceSet = false
var ColorUtil_instanceFailed = false
proc instance*(t: typedesc[ColorUtil]): ColorUtil =
    if not ColorUtil_instanceSet:
        ColorUtil_instanceSet = true
        try:
            ColorUtil_instanceValue = newColorUtil()
        except JException:
            ColorUtil_instanceFailed = true
            raise
    elif ColorUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorUtil")
    ColorUtil_instanceValue


proc initColorUtil*(this: ColorUtil) =
    discard

proc newColorUtil*(): ColorUtil =
    result = jnewNamed(ColorUtil(), "org.allbinary.graphics.color.ColorUtil")
    initColorUtil(result)

proc getInstance*(t: typedesc[ColorUtil]): ColorUtil {.discardable.} =
        return ColorUtil.instance

method isGreyishOrWhiteLike*(this: ColorUtil, color: Color): bool {.base, discardable.} =
        if abs(color.getRed() - color.getGreen()) > 20 or abs(color.getRed() - color.getBlue()) > 20 or abs(color.getGreen() - color.getBlue()) > 20:
            return false
        return true

method isDark*(this: ColorUtil, color: Color): bool {.base, discardable.} =
        if color.getRed() < 0x77 and color.getRed() < 0x77 and color.getRed() < 0x77:
            return true
        return false

when defined(jStaticCheck):
    proc jStaticCheckColorUtil() {.used.} =
        discard ColorUtil.getInstance()
        discard ColorUtil.instance


when defined(jClinits):
    proc jclinitColorUtil*() =
        discard ColorUtil.instance


