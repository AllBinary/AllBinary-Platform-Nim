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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

type
    ImageCompleteUtil* = ref object of JObject

proc newImageCompleteUtil*(): ImageCompleteUtil
proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.}
method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.}


var ImageCompleteUtil_instanceValue: ImageCompleteUtil
var ImageCompleteUtil_instanceSet = false
var ImageCompleteUtil_instanceFailed = false
proc instance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil =
    if not ImageCompleteUtil_instanceSet:
        ImageCompleteUtil_instanceSet = true
        try:
            ImageCompleteUtil_instanceValue = newImageCompleteUtil()
        except JException:
            ImageCompleteUtil_instanceFailed = true
            raise
    elif ImageCompleteUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCompleteUtil")
    ImageCompleteUtil_instanceValue


proc initImageCompleteUtil*(this: ImageCompleteUtil) =
    discard

proc newImageCompleteUtil*(): ImageCompleteUtil =
    result = jnewNamed(ImageCompleteUtil(), "org.allbinary.media.image.ImageCompleteUtil")
    initImageCompleteUtil(result)

proc getInstance*(t: typedesc[ImageCompleteUtil]): ImageCompleteUtil {.discardable.} =
        return ImageCompleteUtil.instance

method waitForImage*(this: ImageCompleteUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, name: string) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckImageCompleteUtil() {.used.} =
        discard ImageCompleteUtil.getInstance()
        discard ImageCompleteUtil.instance


when defined(jClinits):
    proc jclinitImageCompleteUtil*() =
        discard ImageCompleteUtil.instance


