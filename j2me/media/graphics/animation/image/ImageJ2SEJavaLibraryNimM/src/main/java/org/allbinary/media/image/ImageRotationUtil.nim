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
import org/allbinary/media/image/ImageJ2SERotationUtil as ImageJ2SERotationUtilModule
export ImageJ2SERotationUtilModule

type
    ImageRotationUtil* = ref object of JObject
        imageJ2SERotationUtil*: ImageJ2SERotationUtil

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32) {.base.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/microemu/device/j2se/J2SEImmutableImage as J2SEImmutableImageModule
export J2SEImmutableImageModule
import org/microemu/device/j2se/J2SEMutableImage as J2SEMutableImageModule
export J2SEMutableImageModule
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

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
    this.imageJ2SERotationUtil = ImageJ2SERotationUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.} =
        return ImageRotationUtil.instance

proc initImageRotationUtil*(this: ImageRotationUtil) =
        this.initFieldsImageRotationUtil()
        discard

proc newImageRotationUtil*(): ImageRotationUtil =
    result = jnewNamed(ImageRotationUtil(), "org.allbinary.media.image.ImageRotationUtil")
    initImageRotationUtil(result)

method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32) {.base.} =
        if image.isMutable():
            let j2seImage: J2SEMutableImage = J2SEMutableImage(JObject(image))
            let newBufferedImage: BufferedImage = BufferedImage(JObject(j2seImage.getImage()))
            var originalAwtImage: Image = nil
            if originalImage.isMutable():
                var originalJ2SEImage: J2SEMutableImage = J2SEMutableImage(JObject(originalImage))
                originalAwtImage = Image(JObject(originalJ2SEImage.getImage()))
                discard
            else:
                let originalJ2SEImage: J2SEImmutableImage = J2SEImmutableImage(JObject(originalImage))
                originalAwtImage = Image(JObject(originalJ2SEImage.getImage()))
            this.imageJ2SERotationUtil.rotateImage(originalAwtImage, newBufferedImage, totalAngle)
            discard
        else:
            PreLogUtil.putOE("Not Mutable", this, "getRotatedImage", newJException("Exception", ""))

method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        if image.isMutable():
            var originalAwtImage: Image = nil
            if originalImage.isMutable():
                var originalJ2SEImage: J2SEMutableImage = J2SEMutableImage(JObject(originalImage))
                originalAwtImage = Image(JObject(originalJ2SEImage.getImage()))
                discard
            else:
                var originalJ2SEImage: J2SEImmutableImage = J2SEImmutableImage(JObject(originalImage))
                originalAwtImage = Image(JObject(originalJ2SEImage.getImage()))
            var j2seImage: J2SEMutableImage = J2SEMutableImage(JObject(image))
            var newBufferedImage: BufferedImage = BufferedImage(JObject(j2seImage.getImage()))
            var bufferedImage: BufferedImage = this.imageJ2SERotationUtil.createRotatedImage(originalAwtImage, newBufferedImage, rotationInDegrees)
            return image
        else:
            raise newJException("Exception", "Not Mutable")

when defined(jStaticCheck):
    proc jStaticCheckImageRotationUtil() {.used.} =
        discard ImageRotationUtil.getInstance()
        discard ImageRotationUtil.instance


when defined(jClinits):
    proc jclinitImageRotationUtil*() =
        discard ImageRotationUtil.instance


