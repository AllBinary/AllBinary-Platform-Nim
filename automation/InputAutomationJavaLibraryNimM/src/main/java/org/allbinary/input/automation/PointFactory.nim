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

type
    PointFactory* = ref object of JObject

proc newPointFactory*(): PointFactory
proc initPointFactory*(this: PointFactory)
proc getInstance*(t: typedesc[PointFactory], x: int32, y: int32): Point {.discardable.}


var PointFactory_pointArrayValue: JArray[JArray[Point]]
var PointFactory_pointArraySet = false
var PointFactory_pointArrayFailed = false
proc pointArray*(t: typedesc[PointFactory]): JArray[JArray[Point]] =
    if not PointFactory_pointArraySet:
        PointFactory_pointArraySet = true
        try:
            PointFactory_pointArrayValue = newJArrayOf[JArray[Point]](3000, proc (): JArray[Point] = newJArray[Point](3000, default(Point)))
        except JException:
            PointFactory_pointArrayFailed = true
            raise
    elif PointFactory_pointArrayFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PointFactory")
    PointFactory_pointArrayValue
proc `pointArray=`*(t: typedesc[PointFactory], value: JArray[JArray[Point]]) =
    PointFactory_pointArraySet = true
    PointFactory_pointArrayValue = value


proc initPointFactory*(this: PointFactory) =
        discard
        discard

proc newPointFactory*(): PointFactory =
    result = jnewNamed(PointFactory(), "org.allbinary.input.automation.PointFactory")
    initPointFactory(result)

proc getInstance*(t: typedesc[PointFactory], x: int32, y: int32): Point {.discardable.} =
        var point: Point = PointFactory.pointArray[x][y]
        if (jIsNil(point)):
            PointFactory.pointArray[x][y] = newPoint(x, y)
            point = PointFactory.pointArray[x][y]
        return point

when defined(jStaticCheck):
    proc jStaticCheckPointFactory() {.used.} =
        discard PointFactory.getInstance(default(int32), default(int32))
        discard PointFactory.pointArray


when defined(jClinits):
    proc jclinitPointFactory*() =
        discard PointFactory.pointArray


