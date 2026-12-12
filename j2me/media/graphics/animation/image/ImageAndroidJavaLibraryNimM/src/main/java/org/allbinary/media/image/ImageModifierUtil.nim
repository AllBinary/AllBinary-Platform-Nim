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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import android/graphics/Paint as PaintModule
export PaintModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    ImageModifierUtil* = ref object of JObject
        paint*: Paint

proc newImageModifierUtil*(): ImageModifierUtil
proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.}
method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method setAlpha*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.}
method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method reset*(this: ImageModifierUtil) {.base.}

import android/graphics/PorterDuff as PorterDuffModule
export PorterDuffModule
import android/graphics/PorterDuffColorFilter as PorterDuffColorFilterModule
export PorterDuffColorFilterModule


# Java field initializers run after the base initializer
proc initFieldsImageModifierUtil(this: ImageModifierUtil) =
    this.paint = newPaint(Paint.ANTI_ALIAS_FLAG)
    discard

proc initImageModifierUtil*(this: ImageModifierUtil) =
    this.initFieldsImageModifierUtil()

proc newImageModifierUtil*(): ImageModifierUtil =
    result = jnewNamed(ImageModifierUtil(), "org.allbinary.media.image.ImageModifierUtil")
    initImageModifierUtil(result)

proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.} =
        return newImageModifierUtil()

method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        this.paint.setColorFilter(newPorterDuffColorFilter(basicColor.intValue(), PorterDuff.Mode.SRC_IN))

method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        this.paint.setColorFilter(newPorterDuffColorFilter(basicColor.intValue(), PorterDuff.Mode.SRC_IN))

method setAlpha*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.} =
        if alphaInt != this.paint.getAlpha():
            this.paint.setAlpha(alphaInt)

method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        return originalImageArray

method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        discard

method reset*(this: ImageModifierUtil) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckImageModifierUtil() {.used.} =
        discard ImageModifierUtil.getInstanceOrCreate()


