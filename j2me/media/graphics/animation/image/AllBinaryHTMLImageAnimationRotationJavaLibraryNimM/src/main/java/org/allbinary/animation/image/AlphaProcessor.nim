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
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/animation/image/AlphaBaseProcessor as AlphaBaseProcessorModule
export AlphaBaseProcessorModule

type
    AlphaProcessor* = ref object of AlphaBaseProcessor

proc newAlphaProcessor*(): AlphaProcessor
proc getInstance*(t: typedesc[AlphaProcessor]): AlphaProcessor {.discardable.}
method setAlpha*(this: AlphaProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: int32)


var AlphaProcessor_instanceCValue: AlphaProcessor
var AlphaProcessor_instanceCSet = false
var AlphaProcessor_instanceCFailed = false
proc instanceC*(t: typedesc[AlphaProcessor]): AlphaProcessor =
    if not AlphaProcessor_instanceCSet:
        AlphaProcessor_instanceCSet = true
        try:
            AlphaProcessor_instanceCValue = newAlphaProcessor()
        except JException:
            AlphaProcessor_instanceCFailed = true
            raise
    elif AlphaProcessor_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AlphaProcessor")
    AlphaProcessor_instanceCValue


proc initAlphaProcessor*(this: AlphaProcessor) =
    initAlphaBaseProcessor(this)

proc newAlphaProcessor*(): AlphaProcessor =
    result = jnewNamed(AlphaProcessor(), "org.allbinary.animation.image.AlphaProcessor")
    initAlphaProcessor(result)

proc getInstance*(t: typedesc[AlphaProcessor]): AlphaProcessor {.discardable.} =
        return AlphaProcessor.instanceC

method setAlpha*(this: AlphaProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: int32) =
        imageModifierUtil.setAlpha3(imageToShow, float32(alpha))

when defined(jStaticCheck):
    proc jStaticCheckAlphaProcessor() {.used.} =
        discard AlphaProcessor.getInstance()
        discard AlphaProcessor.instanceC


when defined(jClinits):
    proc jclinitAlphaProcessor*() =
        discard AlphaProcessor.instanceC


when declared(newAlphaProcessorHook0):
    newAlphaProcessorHook0 = proc (): AlphaBaseProcessor = newAlphaProcessor()

