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
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import playn/html/HTMLPlaynUtil as HTMLPlaynUtilModule
export HTMLPlaynUtilModule

type
    ImageScaleUtil* = ref object of JObject
        playnUtil*: HTMLPlaynUtil

proc newImageScaleUtil*(): ImageScaleUtil
proc initImageScaleUtil*(this: ImageScaleUtil)
proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.}
method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageInternal*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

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
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

var ImageScaleUtil_instanceValue: ImageScaleUtil
var ImageScaleUtil_instanceSet = false
var ImageScaleUtil_instanceFailed = false
proc instance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil =
    if not ImageScaleUtil_instanceSet:
        ImageScaleUtil_instanceSet = true
        try:
            ImageScaleUtil_instanceValue = newImageScaleUtil()
        except JException:
            ImageScaleUtil_instanceFailed = true
            raise
    elif ImageScaleUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageScaleUtil")
    ImageScaleUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageScaleUtil(this: ImageScaleUtil) =
    this.playnUtil = HTMLPlaynUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.} =
        return ImageScaleUtil.instance

proc initImageScaleUtil*(this: ImageScaleUtil) =
        this.initFieldsImageScaleUtil()
        discard

proc newImageScaleUtil*(): ImageScaleUtil =
    result = jnewNamed(ImageScaleUtil(), "org.allbinary.media.image.ImageScaleUtil")
    initImageScaleUtil(result)

method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)

method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let scaleX: float32 = scaleNominatorX / scaleDenominatorX
        let scaleY: float32 = scaleNominatorY / scaleDenominatorY
        return this.createImage(imageCache, originalImage, scaleX, scaleY, cached)

method createImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.createImageInternal(originalImage, scaleX, scaleY)

method createImageInternal*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCreationUtil.getInstance().createImageWH(jToInt32(float64((float32(float32(originalImage.getWidth())) * scaleX))), jToInt32(float64((float32(float32(originalImage.getHeight())) * scaleY))))
        if image.isMutable():
            var originalPlayNImage: CoreImage = nil
            if originalImage.isMutable():
                let originalHTMLImage: PlaynMutableImage = PlaynMutableImage(JObject(originalImage))
                originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
                discard
            else:
                let originalHTMLImage: PlaynImmutableImage = PlaynImmutableImage(JObject(originalImage))
                originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
            let htmlImage: PlaynMutableImage = PlaynMutableImage(JObject(image))
            let canvasImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
            let canvas: Canvas = this.playnUtil.getCanvas(canvasImage)
            canvas.drawScale(originalPlayNImage, 0, 0, image.getWidth(), image.getHeight(), 0, 0, originalImage.getWidth(), originalImage.getHeight())
            return image
        else:
            raise newJException("Exception", "Not Mutable")

when defined(jStaticCheck):
    proc jStaticCheckImageScaleUtil() {.used.} =
        discard ImageScaleUtil.getInstance()
        discard ImageScaleUtil.instance


when defined(jClinits):
    proc jclinitImageScaleUtil*() =
        discard ImageScaleUtil.instance


