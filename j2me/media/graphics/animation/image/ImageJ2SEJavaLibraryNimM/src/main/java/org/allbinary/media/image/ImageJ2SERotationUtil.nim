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
import java/awt/Image as ImageModule
export ImageModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule
import org/allbinary/media/image/ImageJ2SEUtil as ImageJ2SEUtilModule
export ImageJ2SEUtilModule

type
    ImageJ2SERotationUtil* = ref object of JObject
        imageUtil*: ImageUtil
        imageJ2SEUtil*: ImageJ2SEUtil
        TWO_PIE*: float64

proc newImageJ2SERotationUtil*(): ImageJ2SERotationUtil
proc initImageJ2SERotationUtil*(this: ImageJ2SERotationUtil)
proc getInstance*(t: typedesc[ImageJ2SERotationUtil]): ImageJ2SERotationUtil {.discardable.}
method getRotatedImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, totalAngle: int32): BufferedImage {.base, discardable.}
method getRotatedImageRadians*(this: ImageJ2SERotationUtil, bufferedImage: Image, radians: float64): BufferedImage {.base, discardable.}
method drawRotatedImageRadians*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, g: Graphics2D, radians: float64): BufferedImage {.base, discardable.}
method rotateImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, totalAngle: int32): BufferedImage {.base, discardable.}
method createRotatedImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, totalAngle: int32): BufferedImage {.base, discardable.}
method getRotatedImages*(this: ImageJ2SERotationUtil, bufferedImage: Image, numberOfFrames: int32, totalAngle: int32): JArray[BufferedImage] {.base, discardable.}
method createSpriteImage*(this: ImageJ2SERotationUtil, bufferedImageArray: JArray[BufferedImage]): BufferedImage {.base, discardable.}


var ImageJ2SERotationUtil_instanceValue: ImageJ2SERotationUtil
var ImageJ2SERotationUtil_instanceSet = false
var ImageJ2SERotationUtil_instanceFailed = false
proc instance*(t: typedesc[ImageJ2SERotationUtil]): ImageJ2SERotationUtil =
    if not ImageJ2SERotationUtil_instanceSet:
        ImageJ2SERotationUtil_instanceSet = true
        try:
            ImageJ2SERotationUtil_instanceValue = newImageJ2SERotationUtil()
        except JException:
            ImageJ2SERotationUtil_instanceFailed = true
            raise
    elif ImageJ2SERotationUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageJ2SERotationUtil")
    ImageJ2SERotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageJ2SERotationUtil(this: ImageJ2SERotationUtil) =
    this.imageUtil = ImageUtil.getInstance()
    this.imageJ2SEUtil = ImageJ2SEUtil.getInstance()
    this.TWO_PIE = 2 *% Math.PI
    discard

proc getInstance*(t: typedesc[ImageJ2SERotationUtil]): ImageJ2SERotationUtil {.discardable.} =
        return ImageJ2SERotationUtil.instance

proc initImageJ2SERotationUtil*(this: ImageJ2SERotationUtil) =
        this.initFieldsImageJ2SERotationUtil()
        discard

proc newImageJ2SERotationUtil*(): ImageJ2SERotationUtil =
    result = jnewNamed(ImageJ2SERotationUtil(), "org.allbinary.media.image.ImageJ2SERotationUtil")
    initImageJ2SERotationUtil(result)

method getRotatedImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, totalAngle: int32): BufferedImage {.base, discardable.} =
        return this.getRotatedImageRadians(bufferedImage, this.TWO_PIE * float64(float64(totalAngle)) / float64(360.0))

method getRotatedImageRadians*(this: ImageJ2SERotationUtil, bufferedImage: Image, radians: float64): BufferedImage {.base, discardable.} =
        let newBufferedImage: BufferedImage = this.imageUtil.create(bufferedImage.getWidth(nil), bufferedImage.getHeight(nil))
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, newBufferedImage.createGraphics(), radians)

method drawRotatedImageRadians*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, g: Graphics2D, radians: float64): BufferedImage {.base, discardable.} =
        g.rotate(radians, newBufferedImage.getWidth(nil) div 2, newBufferedImage.getHeight(nil) div 2)
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(nil), bufferedImage.getHeight(nil), nil)
        g.dispose()
        return newBufferedImage

method rotateImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, totalAngle: int32): BufferedImage {.base, discardable.} =
        let g: Graphics2D = newBufferedImage.createGraphics()
        g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR)
        g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight())
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, this.TWO_PIE * float64(float64(totalAngle)) / float64(360.0))

method createRotatedImage*(this: ImageJ2SERotationUtil, bufferedImage: Image, newBufferedImage: BufferedImage, totalAngle: int32): BufferedImage {.base, discardable.} =
        let g: Graphics2D = newBufferedImage.createGraphics()
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, this.TWO_PIE * float64(float64(totalAngle)) / float64(360.0))

method getRotatedImages*(this: ImageJ2SERotationUtil, bufferedImage: Image, numberOfFrames: int32, totalAngle: int32): JArray[BufferedImage] {.base, discardable.} =
        let bufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](numberOfFrames, default(BufferedImage))
        let arc: float64 = (this.TWO_PIE) * float64(float64(totalAngle)) / float64(360.0)
        let size: int32 = bufferedImageArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let radians: float64 = (arc / float64(float64(size))) * float64(float64(index))
                bufferedImageArray[index] = this.getRotatedImageRadians(bufferedImage, radians)
        return bufferedImageArray

method createSpriteImage*(this: ImageJ2SERotationUtil, bufferedImageArray: JArray[BufferedImage]): BufferedImage {.base, discardable.} =
        var columns: int32 = 9
        var rows: int32 = 0
        let size: int32 = bufferedImageArray.length
        if size < columns:
            columns = size
        rows = (size div columns)
        if size mod columns != 0:
            rows = rows +% 1
        let firstBufferedImage: BufferedImage = bufferedImageArray[0]
        let bufferedImage: BufferedImage = this.imageUtil.create(firstBufferedImage.getWidth(nil) *% columns, firstBufferedImage.getHeight(nil) *% rows)
        let g: Graphics2D = bufferedImage.createGraphics()
        var columnIndex: int32 = 0
        var rowIndex: int32 = 0
        var nextBufferedImage: BufferedImage = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if index div 9 != 0 and index mod 9 == 0:
                    rowIndex = rowIndex +% 1
                    columnIndex = 0
                nextBufferedImage = bufferedImageArray[index]
                g.drawImage(nextBufferedImage, nextBufferedImage.getWidth(nil) *% columnIndex, nextBufferedImage.getHeight(nil) *% rowIndex, nextBufferedImage.getWidth(nil), nextBufferedImage.getHeight(nil), nil)
                columnIndex = columnIndex +% 1
        g.dispose()
        return bufferedImage

when defined(jStaticCheck):
    proc jStaticCheckImageJ2SERotationUtil() {.used.} =
        discard ImageJ2SERotationUtil.getInstance()
        discard ImageJ2SERotationUtil.instance


when defined(jClinits):
    proc jclinitImageJ2SERotationUtil*() =
        discard ImageJ2SERotationUtil.instance


