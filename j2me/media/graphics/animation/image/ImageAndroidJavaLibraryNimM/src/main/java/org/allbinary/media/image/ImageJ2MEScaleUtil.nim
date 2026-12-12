#[
 
  AllBinary Open License Version 1
  Copyright (c) 2023 AllBinary
  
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
    ImageJ2MEScaleUtil* = ref object of JObject

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil
proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil)
proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.}
method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], width: int32, height: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method scale*(this: ImageJ2MEScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/media/image/ImageScaleUtil as ImageScaleUtilModule
export ImageScaleUtilModule

var ImageJ2MEScaleUtil_instanceValue: ImageJ2MEScaleUtil
var ImageJ2MEScaleUtil_instanceSet = false
var ImageJ2MEScaleUtil_instanceFailed = false
proc instance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil =
    if not ImageJ2MEScaleUtil_instanceSet:
        ImageJ2MEScaleUtil_instanceSet = true
        try:
            ImageJ2MEScaleUtil_instanceValue = newImageJ2MEScaleUtil()
        except JException:
            ImageJ2MEScaleUtil_instanceFailed = true
            raise
    elif ImageJ2MEScaleUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageJ2MEScaleUtil")
    ImageJ2MEScaleUtil_instanceValue


proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.} =
        return ImageJ2MEScaleUtil.instance

proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil) =
        discard
        discard

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil =
    result = jnewNamed(ImageJ2MEScaleUtil(), "org.allbinary.media.image.ImageJ2MEScaleUtil")
    initImageJ2MEScaleUtil(result)

method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], width: int32, height: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        block:
            var index: int32 = 0
            while index < images.length:
                defer: index = index +% 1
                var image: JQ_javax_microedition_lcdui_ImageModule.Image = images[index]
                images[index] = ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, float32(width) / float32(2'f32), float32(image.getWidth()), float32(height), float32(image.getHeight()), false)
        return images

method scale*(this: ImageJ2MEScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return ImageScaleUtil.getInstance().createImage2(GameFeatureImageCacheFactory.getInstance(), image, float32(width), float32(image.getWidth()), float32(height), float32(image.getHeight()), false)

when defined(jStaticCheck):
    proc jStaticCheckImageJ2MEScaleUtil() {.used.} =
        discard ImageJ2MEScaleUtil.getInstance()
        discard ImageJ2MEScaleUtil.instance


when defined(jClinits):
    proc jclinitImageJ2MEScaleUtil*() =
        discard ImageJ2MEScaleUtil.instance


