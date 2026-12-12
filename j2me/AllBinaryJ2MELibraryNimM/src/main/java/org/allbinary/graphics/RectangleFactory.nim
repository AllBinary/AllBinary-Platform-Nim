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
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/Rectangle as RectangleModule
export RectangleModule

type
    RectangleFactory* = ref object of JObject

proc newRectangleFactory*(): RectangleFactory

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule

var RectangleFactory_SINGLETONValue: Rectangle
var RectangleFactory_SINGLETONSet = false
var RectangleFactory_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RectangleFactory]): Rectangle =
    if not RectangleFactory_SINGLETONSet:
        RectangleFactory_SINGLETONSet = true
        try:
            RectangleFactory_SINGLETONValue = newRectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0)
        except JException:
            RectangleFactory_SINGLETONFailed = true
            raise
    elif RectangleFactory_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RectangleFactory")
    RectangleFactory_SINGLETONValue

var RectangleFactory_ARRAY_OF_ARRAYSValue: JArray[JArray[Rectangle]]
var RectangleFactory_ARRAY_OF_ARRAYSSet = false
var RectangleFactory_ARRAY_OF_ARRAYSFailed = false
proc ARRAY_OF_ARRAYS*(t: typedesc[RectangleFactory]): JArray[JArray[Rectangle]] =
    if not RectangleFactory_ARRAY_OF_ARRAYSSet:
        RectangleFactory_ARRAY_OF_ARRAYSSet = true
        try:
            RectangleFactory_ARRAY_OF_ARRAYSValue = newJArrayOf[JArray[Rectangle]](0, proc (): JArray[Rectangle] = newJArray[Rectangle](0, default(Rectangle)))
        except JException:
            RectangleFactory_ARRAY_OF_ARRAYSFailed = true
            raise
    elif RectangleFactory_ARRAY_OF_ARRAYSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RectangleFactory")
    RectangleFactory_ARRAY_OF_ARRAYSValue


proc initRectangleFactory*(this: RectangleFactory) =
    discard

proc newRectangleFactory*(): RectangleFactory =
    result = jnewNamed(RectangleFactory(), "org.allbinary.graphics.RectangleFactory")
    initRectangleFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckRectangleFactory() {.used.} =
        discard RectangleFactory.SINGLETON
        discard RectangleFactory.ARRAY_OF_ARRAYS


when defined(jClinits):
    proc jclinitRectangleFactory*() =
        discard RectangleFactory.SINGLETON
        discard RectangleFactory.ARRAY_OF_ARRAYS


