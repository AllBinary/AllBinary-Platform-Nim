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
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import android/graphics/Matrix as MatrixModule
export MatrixModule

type
    ImageRotationUtil* = ref object of JObject
        matrix*: Matrix
        anchor*: int32

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: Image, rotationInDegrees: int32): Image {.base, discardable.}

import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import android/graphics/Bitmap as BitmapModule
export BitmapModule
import android/graphics/Canvas as CanvasModule
export CanvasModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

var ImageRotationUtil_instanceValue: ImageRotationUtil
var ImageRotationUtil_instanceSet = false
proc instance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil =
    if not ImageRotationUtil_instanceSet:
        ImageRotationUtil_instanceSet = true
        ImageRotationUtil_instanceValue = newImageRotationUtil()
    ImageRotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageRotationUtil(this: ImageRotationUtil) =
    this.matrix = newMatrix()
    this.anchor = Anchor.TOP_LEFT
    discard

proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.} =
        return ImageRotationUtil.instance

proc initImageRotationUtil*(this: ImageRotationUtil) =
        this.initFieldsImageRotationUtil()
        discard

proc newImageRotationUtil*(): ImageRotationUtil =
    result = ImageRotationUtil()
    initImageRotationUtil(result)

method createRotatedImage*(this: ImageRotationUtil, originalImage: Image, rotationInDegrees: int32): Image {.base, discardable.} =
        let image: Image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        if image.isMutable():
            let bitmap: Bitmap = (AndroidImageInterface(JObject(image))).getBitmap()
            let width: int32 = bitmap.getWidth()
            let height: int32 = bitmap.getHeight()
            this.matrix.setRotate(float32(rotationInDegrees), float32((ashr(width, 1))), float32((ashr(height, 1))))
            let canvas: Canvas = (AndroidImageInterface(JObject(image))).getCanvas()
            canvas.concat(this.matrix)
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor)
            return image
        else:
            raise newJException("Exception", "Not Mutable")

when defined(jStaticCheck):
    proc jStaticCheckImageRotationUtil() {.used.} =
        discard ImageRotationUtil.getInstance()
        discard ImageRotationUtil.instance


