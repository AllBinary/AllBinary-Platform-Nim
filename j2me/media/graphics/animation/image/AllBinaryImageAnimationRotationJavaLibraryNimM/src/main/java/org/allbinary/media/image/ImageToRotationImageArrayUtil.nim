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
    ImageToRotationImageArrayUtil* = ref object of JObject

proc newImageToRotationImageArrayUtil*(): ImageToRotationImageArrayUtil
proc initImageToRotationImageArrayUtil*(this: ImageToRotationImageArrayUtil)
proc getInstance*(t: typedesc[ImageToRotationImageArrayUtil]): ImageToRotationImageArrayUtil {.discardable.}
method generate*(this: ImageToRotationImageArrayUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleIncrement: int32, totalAngle: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}

import org/allbinary/media/image/ImageRotationUtil as ImageRotationUtilModule
export ImageRotationUtilModule

var ImageToRotationImageArrayUtil_instanceValue: ImageToRotationImageArrayUtil
var ImageToRotationImageArrayUtil_instanceSet = false
var ImageToRotationImageArrayUtil_instanceFailed = false
proc instance*(t: typedesc[ImageToRotationImageArrayUtil]): ImageToRotationImageArrayUtil =
    if not ImageToRotationImageArrayUtil_instanceSet:
        ImageToRotationImageArrayUtil_instanceSet = true
        try:
            ImageToRotationImageArrayUtil_instanceValue = newImageToRotationImageArrayUtil()
        except JException:
            ImageToRotationImageArrayUtil_instanceFailed = true
            raise
    elif ImageToRotationImageArrayUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageToRotationImageArrayUtil")
    ImageToRotationImageArrayUtil_instanceValue


proc getInstance*(t: typedesc[ImageToRotationImageArrayUtil]): ImageToRotationImageArrayUtil {.discardable.} =
        return ImageToRotationImageArrayUtil.instance

proc initImageToRotationImageArrayUtil*(this: ImageToRotationImageArrayUtil) =
        discard
        discard

proc newImageToRotationImageArrayUtil*(): ImageToRotationImageArrayUtil =
    result = jnewNamed(ImageToRotationImageArrayUtil(), "org.allbinary.media.image.ImageToRotationImageArrayUtil")
    initImageToRotationImageArrayUtil(result)

method generate*(this: ImageToRotationImageArrayUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleIncrement: int32, totalAngle: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        let imageRotationUtil: ImageRotationUtil = ImageRotationUtil.getInstance()
        let totalFrames: int32 = totalAngle div angleIncrement
        let imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](totalFrames, default(JQ_javax_microedition_lcdui_ImageModule.Image))
        imageArray[0] = image
        block:
            var index: int32 = 1
            while index < totalFrames:
                defer: index = index +% 1
                imageArray[index] = imageRotationUtil.createRotatedImage(image, index *% angleIncrement)
        return imageArray

when defined(jStaticCheck):
    proc jStaticCheckImageToRotationImageArrayUtil() {.used.} =
        discard ImageToRotationImageArrayUtil.getInstance()
        discard ImageToRotationImageArrayUtil.instance


when defined(jClinits):
    proc jclinitImageToRotationImageArrayUtil*() =
        discard ImageToRotationImageArrayUtil.instance


