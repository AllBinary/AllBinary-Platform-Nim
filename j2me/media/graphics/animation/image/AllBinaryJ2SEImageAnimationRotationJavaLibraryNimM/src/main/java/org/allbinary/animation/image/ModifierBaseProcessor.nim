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
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule

type
    ModifierBaseProcessor* = ref object of JObject

proc newModifierBaseProcessor*(): ModifierBaseProcessor
proc getInstance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor {.discardable.}
method updateColor*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: Image, imageToShow: Image, index: int32, basicColor: BasicColor) {.base.}
method updateAlpha*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: Image, imageToShow: Image, index: int32, alpha: int32) {.base.}


var ModifierBaseProcessor_instanceValue: ModifierBaseProcessor
var ModifierBaseProcessor_instanceSet = false
proc instance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor =
    if not ModifierBaseProcessor_instanceSet:
        ModifierBaseProcessor_instanceSet = true
        ModifierBaseProcessor_instanceValue = newModifierBaseProcessor()
    ModifierBaseProcessor_instanceValue


proc initModifierBaseProcessor*(this: ModifierBaseProcessor) =
    discard

proc newModifierBaseProcessor*(): ModifierBaseProcessor =
    result = ModifierBaseProcessor()
    initModifierBaseProcessor(result)

proc getInstance*(t: typedesc[ModifierBaseProcessor]): ModifierBaseProcessor {.discardable.} =
        return ModifierBaseProcessor.instance

method updateColor*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: Image, imageToShow: Image, index: int32, basicColor: BasicColor) {.base.} =
        discard

method updateAlpha*(this: ModifierBaseProcessor, imageModifierUtil: ImageModifierUtil, originalImage: Image, imageToShow: Image, index: int32, alpha: int32) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckModifierBaseProcessor() {.used.} =
        discard ModifierBaseProcessor.getInstance()
        discard ModifierBaseProcessor.instance


