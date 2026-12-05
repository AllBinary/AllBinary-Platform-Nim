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
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as ImageModule
export ImageModule

type
    ScaleBaseProcessor* = ref object of JObject

proc newScaleBaseProcessor*(): ScaleBaseProcessor
proc getInstance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor {.discardable.}
method update*(this: ScaleBaseProcessor, originalImage: Image, originalImageArray: JArray[Image], imageToShowArray: JArray[Image], index: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.}


var ScaleBaseProcessor_instanceValue: ScaleBaseProcessor
var ScaleBaseProcessor_instanceSet = false
proc instance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor =
    if not ScaleBaseProcessor_instanceSet:
        ScaleBaseProcessor_instanceSet = true
        ScaleBaseProcessor_instanceValue = newScaleBaseProcessor()
    ScaleBaseProcessor_instanceValue


proc initScaleBaseProcessor*(this: ScaleBaseProcessor) =
    discard

proc newScaleBaseProcessor*(): ScaleBaseProcessor =
    result = ScaleBaseProcessor()
    initScaleBaseProcessor(result)

proc getInstance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor {.discardable.} =
        return ScaleBaseProcessor.instance

method update*(this: ScaleBaseProcessor, originalImage: Image, originalImageArray: JArray[Image], imageToShowArray: JArray[Image], index: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckScaleBaseProcessor() {.used.} =
        discard ScaleBaseProcessor.getInstance()
        discard ScaleBaseProcessor.instance


