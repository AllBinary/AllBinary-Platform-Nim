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
import org/allbinary/input/automation/Point as PointModule
export PointModule
import org/allbinary/input/automation/Rectangle as RectangleModule
export RectangleModule

type
    PointHelper* = ref object of JObject

proc newPointHelper*(): PointHelper
proc initPointHelper*(this: PointHelper)
proc getCenterPoint*(t: typedesc[PointHelper], rectangle: Rectangle): Point {.discardable.}

var PointHelper_twoValue: float64
var PointHelper_twoSet = false
var PointHelper_twoFailed = false
proc two*(t: typedesc[PointHelper]): float64 =
    if not PointHelper_twoSet:
        PointHelper_twoSet = true
        try:
            PointHelper_twoValue = 2.0
        except JException:
            PointHelper_twoFailed = true
            raise
    elif PointHelper_twoFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PointHelper")
    PointHelper_twoValue

import org/allbinary/input/automation/PointFactory as PointFactoryModule
export PointFactoryModule


proc initPointHelper*(this: PointHelper) =
        discard
        discard

proc newPointHelper*(): PointHelper =
    result = jnewNamed(PointHelper(), "org.allbinary.input.automation.PointHelper")
    initPointHelper(result)

proc getCenterPoint*(t: typedesc[PointHelper], rectangle: Rectangle): Point {.discardable.} =
        var x: float64 = float64(float64(rectangle.getX())) + float64(float64(rectangle.getWidth())) / PointHelper.two
        var y: float64 = float64(float64(rectangle.getY())) + float64(float64(rectangle.getHeight())) / PointHelper.two
        return PointFactory.getInstance(jToInt32(float64(x)), jToInt32(float64(y)))

when defined(jStaticCheck):
    proc jStaticCheckPointHelper() {.used.} =
        discard PointHelper.getCenterPoint(default(Rectangle))


