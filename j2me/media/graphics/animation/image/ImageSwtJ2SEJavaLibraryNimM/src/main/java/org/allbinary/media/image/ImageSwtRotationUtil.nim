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
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/eclipse/swt/graphics/GC as GCModule
export GCModule
import org/eclipse/swt/graphics/Image as ImageModule
export ImageModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule

type
    ImageSwtRotationUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageUtil*: ImageUtil
        gameFeatureFactory*: GameFeatureFactory
        features*: Features
        NO_COPY*: string

proc newImageSwtRotationUtil*(): ImageSwtRotationUtil
proc initImageSwtRotationUtil*(this: ImageSwtRotationUtil)
proc getInstance*(t: typedesc[ImageSwtRotationUtil]): ImageSwtRotationUtil {.discardable.}
method getRotatedImage*(this: ImageSwtRotationUtil, bufferedImage: Image, totalAngle: int32): Image {.base, discardable.}
method getRotatedImage2*(this: ImageSwtRotationUtil, bufferedImage: Image, newBufferedImage: Image, gc: GC, angle: float32): Image {.base, discardable.}
method rotateImage*(this: ImageSwtRotationUtil, originalSwtImage: Image, newSwtImage: Image, gc: GC, totalAngle: int32): Image {.base, discardable.}
method getRotatedImageSWT*(this: ImageSwtRotationUtil, bufferedImage: Image, newSwtImage: Image, gc: GC, totalAngle: int32): Image {.base, discardable.}
method getRotatedImages*(this: ImageSwtRotationUtil, bufferedImage: Image, numberOfFrames: int32, totalAngle: int32): JArray[Image] {.base, discardable.}
method createSpriteImage*(this: ImageSwtRotationUtil, bufferedImageArray: JArray[Image]): Image {.base, discardable.}

import org/eclipse/swt/SWT as SWTModule
export SWTModule
import org/eclipse/swt/graphics/ImageData as ImageDataModule
export ImageDataModule

var ImageSwtRotationUtil_instanceValue: ImageSwtRotationUtil
var ImageSwtRotationUtil_instanceSet = false
proc instance*(t: typedesc[ImageSwtRotationUtil]): ImageSwtRotationUtil =
    if not ImageSwtRotationUtil_instanceSet:
        ImageSwtRotationUtil_instanceSet = true
        ImageSwtRotationUtil_instanceValue = newImageSwtRotationUtil()
    ImageSwtRotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageSwtRotationUtil(this: ImageSwtRotationUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageUtil = ImageUtil.getInstance()
    this.gameFeatureFactory = GameFeatureFactory.getInstance()
    this.features = Features.getInstance()
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
    discard

proc getInstance*(t: typedesc[ImageSwtRotationUtil]): ImageSwtRotationUtil {.discardable.} =
        return ImageSwtRotationUtil.instance

proc initImageSwtRotationUtil*(this: ImageSwtRotationUtil) =
        this.initFieldsImageSwtRotationUtil()
        discard

proc newImageSwtRotationUtil*(): ImageSwtRotationUtil =
    result = ImageSwtRotationUtil()
    initImageSwtRotationUtil(result)

method getRotatedImage*(this: ImageSwtRotationUtil, bufferedImage: Image, totalAngle: int32): Image {.base, discardable.} =
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return bufferedImage
        return bufferedImage

method getRotatedImage2*(this: ImageSwtRotationUtil, bufferedImage: Image, newBufferedImage: Image, gc: GC, angle: float32): Image {.base, discardable.} =
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return bufferedImage
        return bufferedImage

method rotateImage*(this: ImageSwtRotationUtil, originalSwtImage: Image, newSwtImage: Image, gc: GC, totalAngle: int32): Image {.base, discardable.} =
        return this.getRotatedImage2(originalSwtImage, newSwtImage, gc, totalAngle)

method getRotatedImageSWT*(this: ImageSwtRotationUtil, bufferedImage: Image, newSwtImage: Image, gc: GC, totalAngle: int32): Image {.base, discardable.} =
        return this.getRotatedImage2(bufferedImage, newSwtImage, gc, totalAngle)

method getRotatedImages*(this: ImageSwtRotationUtil, bufferedImage: Image, numberOfFrames: int32, totalAngle: int32): JArray[Image] {.base, discardable.} =
        let bufferedImageArray: JArray[Image] = newJArray[Image](numberOfFrames, default(Image))
        var angle: int32 = 0
        let size: int32 = bufferedImageArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                angle = (totalAngle div size) *% index
                bufferedImageArray[index] = this.getRotatedImage(bufferedImage, angle)
        return bufferedImageArray

method createSpriteImage*(this: ImageSwtRotationUtil, bufferedImageArray: JArray[Image]): Image {.base, discardable.} =
        var columns: int32 = 9
        var rows: int32 = 0
        let size: int32 = bufferedImageArray.length
        if size < columns:
            columns = size
        rows = (size div columns)
        if size mod columns != 0:
            rows = rows +% 1
        let firstBufferedImage: Image = bufferedImageArray[0]
        var imageData: ImageData = firstBufferedImage.getImageData()
        let bufferedImage: Image = this.imageUtil.create(imageData.width *% columns, imageData.height *% rows)
        let gc: GC = newGC(bufferedImage)
        gc.setAntialias(SWT.ON)
        gc.setInterpolation(SWT.HIGH)
        var columnIndex: int32 = 0
        var rowIndex: int32 = 0
        var nextBufferedImage: Image = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                if index div 9 != 0 and index mod 9 == 0:
                    rowIndex = rowIndex +% 1
                    columnIndex = 0
                nextBufferedImage = bufferedImageArray[index]
                imageData = nextBufferedImage.getImageData()
                gc.drawImage(bufferedImage, 0, 0, bufferedImage.getBounds().width, bufferedImage.getBounds().height, imageData.width *% columnIndex, imageData.height *% rowIndex, imageData.width, imageData.height)
                columnIndex = columnIndex +% 1
        gc.dispose()
        return bufferedImage

