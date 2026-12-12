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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    ImageJ2MEScaleUtil* = ref object of JObject
        logUtil*: LogUtil

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil
proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil)
proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.}
method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], width: int32, height: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method scale*(this: ImageJ2MEScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/microemu/device/playn/PlaynImmutableImage as PlaynImmutableImageModule
export PlaynImmutableImageModule
import org/microemu/device/playn/PlaynMutableImage as PlaynMutableImageModule
export PlaynMutableImageModule
import playn/core/Canvas as CanvasModule
export CanvasModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule
import playn/core/ImageImpl as ImageImplModule
export ImageImplModule
import playn/core/PlayN as PlayNModule
export PlayNModule
import playn/html/HtmlGraphics as HtmlGraphicsModule
export HtmlGraphicsModule
import playn/html/HtmlImage as HtmlImageModule
export HtmlImageModule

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


# Java field initializers run after the base initializer
proc initFieldsImageJ2MEScaleUtil(this: ImageJ2MEScaleUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageJ2MEScaleUtil]): ImageJ2MEScaleUtil {.discardable.} =
        return ImageJ2MEScaleUtil.instance

proc initImageJ2MEScaleUtil*(this: ImageJ2MEScaleUtil) =
        this.initFieldsImageJ2MEScaleUtil()
        discard

proc newImageJ2MEScaleUtil*(): ImageJ2MEScaleUtil =
    result = jnewNamed(ImageJ2MEScaleUtil(), "org.allbinary.media.image.ImageJ2MEScaleUtil")
    initImageJ2MEScaleUtil(result)

method scaleArray*(this: ImageJ2MEScaleUtil, images: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], width: int32, height: int32): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        var scaledImages: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](images.length, default(JQ_javax_microedition_lcdui_ImageModule.Image))
        block:
            var index: int32 = images.length
            while jPreDecrement(index) >= 0:
                scaledImages[index] = this.scale(images[index], width, height)
        return scaledImages

method scale*(this: ImageJ2MEScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var originalPlayNImage: CoreImage = nil
        if image.isMutable():
            let originalHTMLImage: PlaynMutableImage = PlaynMutableImage(JObject(image))
            originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
            discard
        else:
            let originalHTMLImage: PlaynImmutableImage = PlaynImmutableImage(JObject(image))
            originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
        let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageWH(width, height)
        let htmlImage: PlaynMutableImage = PlaynMutableImage(JObject(scaledImage))
        let scaledPlayNImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
        let canvas: Canvas = (HtmlGraphics(JObject(PlayN.getInstance().graphics()))).get(HtmlImage(JObject(scaledPlayNImage)))
        canvas.drawScale(originalPlayNImage, 0, 0, scaledImage.getWidth(), scaledImage.getHeight(), 0, 0, image.getWidth(), image.getHeight())
        return scaledImage

when defined(jStaticCheck):
    proc jStaticCheckImageJ2MEScaleUtil() {.used.} =
        discard ImageJ2MEScaleUtil.getInstance()
        discard ImageJ2MEScaleUtil.instance


when defined(jClinits):
    proc jclinitImageJ2MEScaleUtil*() =
        discard ImageJ2MEScaleUtil.instance


