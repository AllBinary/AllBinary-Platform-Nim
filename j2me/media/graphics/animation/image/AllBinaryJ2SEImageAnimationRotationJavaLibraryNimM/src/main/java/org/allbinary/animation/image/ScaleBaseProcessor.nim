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
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

type
    ScaleBaseProcessor* = ref object of JObject

proc newScaleBaseProcessor*(): ScaleBaseProcessor
proc getInstance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor {.discardable.}
method update*(this: ScaleBaseProcessor, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], imageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.}


var ScaleBaseProcessor_instanceValue: ScaleBaseProcessor
var ScaleBaseProcessor_instanceSet = false
var ScaleBaseProcessor_instanceFailed = false
proc instance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor =
    if not ScaleBaseProcessor_instanceSet:
        ScaleBaseProcessor_instanceSet = true
        try:
            ScaleBaseProcessor_instanceValue = newScaleBaseProcessor()
        except JException:
            ScaleBaseProcessor_instanceFailed = true
            raise
    elif ScaleBaseProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ScaleBaseProcessor")
    ScaleBaseProcessor_instanceValue


proc initScaleBaseProcessor*(this: ScaleBaseProcessor) =
    discard

proc newScaleBaseProcessor*(): ScaleBaseProcessor =
    result = jnewNamed(ScaleBaseProcessor(), "org.allbinary.animation.image.ScaleBaseProcessor")
    initScaleBaseProcessor(result)

proc getInstance*(t: typedesc[ScaleBaseProcessor]): ScaleBaseProcessor {.discardable.} =
        return ScaleBaseProcessor.instance

method update*(this: ScaleBaseProcessor, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], imageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckScaleBaseProcessor() {.used.} =
        discard ScaleBaseProcessor.getInstance()
        discard ScaleBaseProcessor.instance


when defined(jClinits):
    proc jclinitScaleBaseProcessor*() =
        discard ScaleBaseProcessor.instance


