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
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/animation/image/ModifierBaseProcessor as ModifierBaseProcessorModule
export ModifierBaseProcessorModule

type
    SetColorProcessor* = ref object of ModifierBaseProcessor

proc newSetColorProcessor*(): SetColorProcessor
proc getInstance*(t: typedesc[SetColorProcessor]): SetColorProcessor {.discardable.}
method updateColor*(this: SetColorProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor)


var SetColorProcessor_instanceCValue: SetColorProcessor
var SetColorProcessor_instanceCSet = false
var SetColorProcessor_instanceCFailed = false
proc instanceC*(t: typedesc[SetColorProcessor]): SetColorProcessor =
    if not SetColorProcessor_instanceCSet:
        SetColorProcessor_instanceCSet = true
        try:
            SetColorProcessor_instanceCValue = newSetColorProcessor()
        except JException:
            SetColorProcessor_instanceCFailed = true
            raise
    elif SetColorProcessor_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SetColorProcessor")
    SetColorProcessor_instanceCValue


proc initSetColorProcessor*(this: SetColorProcessor) =
    initModifierBaseProcessor(this)

proc newSetColorProcessor*(): SetColorProcessor =
    result = jnewNamed(SetColorProcessor(), "org.allbinary.animation.image.SetColorProcessor")
    initSetColorProcessor(result)

proc getInstance*(t: typedesc[SetColorProcessor]): SetColorProcessor {.discardable.} =
        return SetColorProcessor.instanceC

method updateColor*(this: SetColorProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor) =
        imageModifierUtil.setColor(originalImage, imageToShow, index, basicColor)

when defined(jStaticCheck):
    proc jStaticCheckSetColorProcessor() {.used.} =
        discard SetColorProcessor.getInstance()
        discard SetColorProcessor.instanceC


when defined(jClinits):
    proc jclinitSetColorProcessor*() =
        discard SetColorProcessor.instanceC


when declared(newSetColorProcessorHook0):
    newSetColorProcessorHook0 = proc (): ModifierBaseProcessor = newSetColorProcessor()

