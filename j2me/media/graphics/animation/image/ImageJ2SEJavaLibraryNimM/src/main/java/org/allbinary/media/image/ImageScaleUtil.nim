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
import java/awt/Graphics2D as Graphics2DModule
export Graphics2DModule
import java/awt/geom/AffineTransform as AffineTransformModule
export AffineTransformModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/ImageJ2SEUtil as ImageJ2SEUtilModule
export ImageJ2SEUtilModule
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

type
    ImageScaleUtil* = ref object of JObject
        imageUtil*: ImageUtil
        imageJ2SEUtil*: ImageJ2SEUtil
        imageCreationUtil*: ImageCreationUtil

proc newImageScaleUtil*(): ImageScaleUtil
proc initImageScaleUtil*(this: ImageScaleUtil)
proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.}
method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method scale2*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.}
method scale*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, newMaxSizeImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, clear: bool) {.base.}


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
    this.imageUtil = ImageUtil.getInstance()
    this.imageJ2SEUtil = ImageJ2SEUtil.getInstance()
    this.imageCreationUtil = ImageCreationUtil.getInstance()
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
        let width: int32 = originalImage.getWidth()
        let height: int32 = originalImage.getHeight()
        let scaleX: float32 = scaleNominatorX / scaleDenominatorX
        let scaleY: float32 = scaleNominatorY / scaleDenominatorY
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = nil
        if cached:
            image = imageCache.get(jClassName(this), jToInt32(float64((float32(float32(width)) * scaleX))), jToInt32(float64((float32(float32(height)) * scaleY))))
            discard
        else:
            image = imageCache.get("createImage", jToInt32(float64((float32(float32(width)) * scaleX))), jToInt32(float64((float32(float32(height)) * scaleY))))
        this.scale(originalImage, image, scaleX, scaleY, true)
        return image

method scale2*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.} =
        if maxScaleX * float32(float32(originalImage.getWidth())) > float32(originalImageArray[0].getWidth()) or maxScaleY * float32(float32(originalImage.getHeight())) > float32(originalImageArray[0].getHeight()):
            originalImageArray[0] = this.imageCreationUtil.createImage(originalImage.getWidth(), originalImage.getHeight(), maxScaleX, maxScaleY)
        this.scale(originalImage, originalImageArray[0], scaleX, scaleY, false)

method scale*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, newMaxSizeImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, clear: bool) {.base.} =
        let bufferedImage: BufferedImage = this.imageUtil.getBufferedImage(originalImage)
        let newBufferedImage: BufferedImage = this.imageUtil.getBufferedImage(newMaxSizeImage)
        let at: AffineTransform = AffineTransform.getScaleInstance(scaleX, scaleY)
        let g: Graphics2D = newBufferedImage.createGraphics()
        if clear:
            g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR)
            g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight())
        g.drawRenderedImage(bufferedImage, at)
        g.dispose()

when defined(jStaticCheck):
    proc jStaticCheckImageScaleUtil() {.used.} =
        discard ImageScaleUtil.getInstance()
        discard ImageScaleUtil.instance


when defined(jClinits):
    proc jclinitImageScaleUtil*() =
        discard ImageScaleUtil.instance


