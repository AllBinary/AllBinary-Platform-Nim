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
    ChangeColorProcessor* = ref object of ModifierBaseProcessor

proc newChangeColorProcessor*(): ChangeColorProcessor
proc getInstance*(t: typedesc[ChangeColorProcessor]): ChangeColorProcessor {.discardable.}
method updateColor*(this: ChangeColorProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor)


var ChangeColorProcessor_instanceCValue: ChangeColorProcessor
var ChangeColorProcessor_instanceCSet = false
var ChangeColorProcessor_instanceCFailed = false
proc instanceC*(t: typedesc[ChangeColorProcessor]): ChangeColorProcessor =
    if not ChangeColorProcessor_instanceCSet:
        ChangeColorProcessor_instanceCSet = true
        try:
            ChangeColorProcessor_instanceCValue = newChangeColorProcessor()
        except JException:
            ChangeColorProcessor_instanceCFailed = true
            raise
    elif ChangeColorProcessor_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ChangeColorProcessor")
    ChangeColorProcessor_instanceCValue


proc initChangeColorProcessor*(this: ChangeColorProcessor) =
    initModifierBaseProcessor(this)

proc newChangeColorProcessor*(): ChangeColorProcessor =
    result = jnewNamed(ChangeColorProcessor(), "org.allbinary.animation.image.ChangeColorProcessor")
    initChangeColorProcessor(result)

proc getInstance*(t: typedesc[ChangeColorProcessor]): ChangeColorProcessor {.discardable.} =
        return ChangeColorProcessor.instanceC

method updateColor*(this: ChangeColorProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor) =
        imageModifierUtil.changeColor(originalImage, imageToShow, index, basicColor)

when defined(jStaticCheck):
    proc jStaticCheckChangeColorProcessor() {.used.} =
        discard ChangeColorProcessor.getInstance()
        discard ChangeColorProcessor.instanceC


when defined(jClinits):
    proc jclinitChangeColorProcessor*() =
        discard ChangeColorProcessor.instanceC


when declared(newChangeColorProcessorHook0):
    newChangeColorProcessorHook0 = proc (): ModifierBaseProcessor = newChangeColorProcessor()

