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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

type
    ImageCopyUtil* = ref object of JObject
        logUtil*: LogUtil
        imageUtil*: ImageUtil
        imageCreationUtil*: ImageCreationUtil
        anchor*: int32

proc newImageCopyUtil*(): ImageCopyUtil
proc initImageCopyUtil*(this: ImageCopyUtil)
proc getInstance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil {.discardable.}
method createImageForRotation*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageScale*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, canvasScale: float32, resize: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/microemu/device/j2se/J2SEImmutableImage as J2SEImmutableImageModule
export J2SEImmutableImageModule

var ImageCopyUtil_instanceValue: ImageCopyUtil
var ImageCopyUtil_instanceSet = false
var ImageCopyUtil_instanceFailed = false
proc instance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil =
    if not ImageCopyUtil_instanceSet:
        ImageCopyUtil_instanceSet = true
        try:
            ImageCopyUtil_instanceValue = newImageCopyUtil()
        except JException:
            ImageCopyUtil_instanceFailed = true
            raise
    elif ImageCopyUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCopyUtil")
    ImageCopyUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageCopyUtil(this: ImageCopyUtil) =
    this.logUtil = LogUtil.getInstance()
    this.imageUtil = ImageUtil.getInstance()
    this.imageCreationUtil = ImageCreationUtil.getInstance()
    this.anchor = Anchor.TOP_LEFT
    discard

proc getInstance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil {.discardable.} =
        return ImageCopyUtil.instance

proc initImageCopyUtil*(this: ImageCopyUtil) =
        this.initFieldsImageCopyUtil()
        discard

proc newImageCopyUtil*(): ImageCopyUtil =
    result = jnewNamed(ImageCopyUtil(), "org.allbinary.media.image.ImageCopyUtil")
    initImageCopyUtil(result)

method createImageForRotation*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.createImage(originalImage)

method createImage*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCreationUtil.createImageWH(originalImage.getWidth(), originalImage.getHeight())
        if image.isMutable():
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor)
            return image
        else:
            raise newJException("Exception", "Not Mutable")

method createImageScale*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, canvasScale: float32, resize: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var newWidth: int32 = jToInt32(float64((float32(float32(originalImage.getWidth())) * canvasScale)))
        var newHeight: int32 = jToInt32(float64((float32(float32(originalImage.getHeight())) * canvasScale)))
        if resize:
            if newWidth < newHeight:
                newWidth = newHeight
            if newHeight < newWidth:
                newHeight = newWidth
        let originalBufferedImage: BufferedImage = this.imageUtil.getBufferedImage(originalImage)
        let bufferedImage: BufferedImage = this.imageUtil.createBufferedImageWithLargerCanvas(originalBufferedImage, newWidth, newHeight)
        let image: J2SEImmutableImage = newJ2SEImmutableImage(bufferedImage)
        return image

when defined(jStaticCheck):
    proc jStaticCheckImageCopyUtil() {.used.} =
        discard ImageCopyUtil.getInstance()
        discard ImageCopyUtil.instance


when defined(jClinits):
    proc jclinitImageCopyUtil*() =
        discard ImageCopyUtil.instance


