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

type
    AlphaBaseProcessor* = ref object of JObject

proc newAlphaBaseProcessor*(): AlphaBaseProcessor
proc getInstance*(t: typedesc[AlphaBaseProcessor]): AlphaBaseProcessor {.discardable.}
method setAlpha*(this: AlphaBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: int32) {.base.}


var AlphaBaseProcessor_instanceValue: AlphaBaseProcessor
var AlphaBaseProcessor_instanceSet = false
var AlphaBaseProcessor_instanceFailed = false
proc instance*(t: typedesc[AlphaBaseProcessor]): AlphaBaseProcessor =
    if not AlphaBaseProcessor_instanceSet:
        AlphaBaseProcessor_instanceSet = true
        try:
            AlphaBaseProcessor_instanceValue = newAlphaBaseProcessor()
        except JException:
            AlphaBaseProcessor_instanceFailed = true
            raise
    elif AlphaBaseProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AlphaBaseProcessor")
    AlphaBaseProcessor_instanceValue


proc initAlphaBaseProcessor*(this: AlphaBaseProcessor) =
    discard

proc newAlphaBaseProcessor*(): AlphaBaseProcessor =
    result = jnewNamed(AlphaBaseProcessor(), "org.allbinary.animation.image.AlphaBaseProcessor")
    initAlphaBaseProcessor(result)

proc getInstance*(t: typedesc[AlphaBaseProcessor]): AlphaBaseProcessor {.discardable.} =
        return AlphaBaseProcessor.instance

method setAlpha*(this: AlphaBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: int32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckAlphaBaseProcessor() {.used.} =
        discard AlphaBaseProcessor.getInstance()
        discard AlphaBaseProcessor.instance


when defined(jClinits):
    proc jclinitAlphaBaseProcessor*() =
        discard AlphaBaseProcessor.instance


