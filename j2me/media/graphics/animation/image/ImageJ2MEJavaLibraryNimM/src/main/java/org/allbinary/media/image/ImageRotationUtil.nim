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
    ImageRotationUtil* = ref object of JObject
        anchor*: int32

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule

var ImageRotationUtil_instanceValue: ImageRotationUtil
var ImageRotationUtil_instanceSet = false
var ImageRotationUtil_instanceFailed = false
proc instance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil =
    if not ImageRotationUtil_instanceSet:
        ImageRotationUtil_instanceSet = true
        try:
            ImageRotationUtil_instanceValue = newImageRotationUtil()
        except JException:
            ImageRotationUtil_instanceFailed = true
            raise
    elif ImageRotationUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageRotationUtil")
    ImageRotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageRotationUtil(this: ImageRotationUtil) =
    this.anchor = Anchor.TOP_LEFT
    discard

proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.} =
        return ImageRotationUtil.instance

proc initImageRotationUtil*(this: ImageRotationUtil) =
        this.initFieldsImageRotationUtil()
        discard

proc newImageRotationUtil*(): ImageRotationUtil =
    result = jnewNamed(ImageRotationUtil(), "org.allbinary.media.image.ImageRotationUtil")
    initImageRotationUtil(result)

method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return originalImage

when defined(jStaticCheck):
    proc jStaticCheckImageRotationUtil() {.used.} =
        discard ImageRotationUtil.getInstance()
        discard ImageRotationUtil.instance


when defined(jClinits):
    proc jclinitImageRotationUtil*() =
        discard ImageRotationUtil.instance


