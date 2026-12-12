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

type
    ModifierBaseProcessor* = ref object of JObject

proc newModifierBaseProcessor*(): ModifierBaseProcessor
proc getInstance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor {.discardable.}
method updateColor*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor) {.base.}
method updateAlpha*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, alpha: int32) {.base.}


var ModifierBaseProcessor_instanceValue: ModifierBaseProcessor
var ModifierBaseProcessor_instanceSet = false
var ModifierBaseProcessor_instanceFailed = false
proc instance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor =
    if not ModifierBaseProcessor_instanceSet:
        ModifierBaseProcessor_instanceSet = true
        try:
            ModifierBaseProcessor_instanceValue = newModifierBaseProcessor()
        except JException:
            ModifierBaseProcessor_instanceFailed = true
            raise
    elif ModifierBaseProcessor_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ModifierBaseProcessor")
    ModifierBaseProcessor_instanceValue


proc initModifierBaseProcessor*(this: ModifierBaseProcessor) =
    discard

proc newModifierBaseProcessor*(): ModifierBaseProcessor =
    result = jnewNamed(ModifierBaseProcessor(), "org.allbinary.animation.image.ModifierBaseProcessor")
    initModifierBaseProcessor(result)

proc getInstance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor {.discardable.} =
        return ModifierBaseProcessor.instance

method updateColor*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, basicColor: BasicColor) {.base.} =
        discard

method updateAlpha*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, imageToShow: JQ_javax_microedition_lcdui_ImageModule.Image, index: int32, alpha: int32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckModifierBaseProcessor() {.used.} =
        discard ModifierBaseProcessor.getInstance()
        discard ModifierBaseProcessor.instance


when defined(jClinits):
    proc jclinitModifierBaseProcessor*() =
        discard ModifierBaseProcessor.instance


