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
import playn/core/Canvas as CanvasModule
export CanvasModule
import playn/html/HTMLPlaynUtil as HTMLPlaynUtilModule
export HTMLPlaynUtilModule

type
    ImageRotationUtil* = ref object of JObject
        playnUtil*: HTMLPlaynUtil

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method rotateImageCanvasSurfaceClear*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method rotateImageCanvasSurface*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method drawImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas) {.base.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/microemu/device/playn/PlaynImmutableImage as PlaynImmutableImageModule
export PlaynImmutableImageModule
import org/microemu/device/playn/PlaynMutableImage as PlaynMutableImageModule
export PlaynMutableImageModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule
import playn/core/ImageImpl as ImageImplModule
export ImageImplModule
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
    this.playnUtil = HTMLPlaynUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.} =
        return ImageRotationUtil.instance

proc initImageRotationUtil*(this: ImageRotationUtil) =
        this.initFieldsImageRotationUtil()
        discard

proc newImageRotationUtil*(): ImageRotationUtil =
    result = jnewNamed(ImageRotationUtil(), "org.allbinary.media.image.ImageRotationUtil")
    initImageRotationUtil(result)

method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if image.isMutable():
            let htmlImage: PlaynMutableImage = PlaynMutableImage(JObject(image))
            let canvasImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
            let canvas: Canvas = this.playnUtil.getCanvas(canvasImage)
            canvas.save()
            canvas.clear()
            canvas.translate(originalImage.getWidth() div 2, originalImage.getHeight() div 2)
            let image2: JQ_javax_microedition_lcdui_ImageModule.Image = this.rotateImageCanvasSurface(originalImage, image, canvas, totalAngle)
            this.drawImage(originalImage, image, canvas)
            canvas.restore()
            return image2
        else:
            return nil

method rotateImageCanvasSurfaceClear*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if image.isMutable():
            canvasSurface.translate(-originalImage.getWidth() div 2, -originalImage.getHeight() div 2)
            canvasSurface.clear()
            canvasSurface.translate(originalImage.getWidth() div 2, originalImage.getHeight() div 2)
            return this.rotateImageCanvasSurface(originalImage, image, canvasSurface, totalAngle)
        else:
            return nil

method rotateImageCanvasSurface*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas, totalAngle: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if image.isMutable():
            canvasSurface.rotate(float32(jtoRadians(totalAngle)))
            return image
        else:
            return nil

method drawImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, canvasSurface: Canvas) {.base.} =
        var originalPlayNImage: CoreImage = nil
        if originalImage.isMutable():
            let originalHTMLImage: PlaynMutableImage = PlaynMutableImage(JObject(originalImage))
            originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
            discard
        else:
            let originalHTMLImage: PlaynImmutableImage = PlaynImmutableImage(JObject(originalImage))
            originalPlayNImage = CoreImage(JObject(originalHTMLImage.getImage()))
        canvasSurface.draw(originalPlayNImage, -originalImage.getWidth() div 2, -originalImage.getHeight() div 2)

method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        let rotatedImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.rotateImage(originalImage, image, rotationInDegrees)
        if (jIsNil(rotatedImage)):
            raise newJException("Exception", "Not Mutable")
        return rotatedImage

when defined(jStaticCheck):
    proc jStaticCheckImageRotationUtil() {.used.} =
        discard ImageRotationUtil.getInstance()
        discard ImageRotationUtil.instance


when defined(jClinits):
    proc jclinitImageRotationUtil*() =
        discard ImageRotationUtil.instance


