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
# package org.allbinary.media.image.comparison

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/pixel/PixelDelta as PixelDeltaModule
export PixelDeltaModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    ImageComparisonResult* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        bufferedImages*: JArray[BufferedImage]
        name*: string
        isSameHeight*: bool
        isSameWidth*: bool
        imageHeight*: int32
        imageWidth*: int32
        nonMatchingPixelVector*: BasicArrayList
        frameOne*: int64
        frameTwo*: int64
        pixelsThatMatch*: int32
        pixelsIgnored*: int32
        tolerance*: int32
        matchingPercent*: float32

proc newImageComparisonResult*(name: string, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32): ImageComparisonResult
proc initImageComparisonResult*(this: ImageComparisonResult, name: string, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32)
method getMatchingPercent*(this: ImageComparisonResult): float32 {.base, discardable.}
method add*(this: ImageComparisonResult, pixel: PixelDelta) {.base.}
method getNonMatchingPixelVector*(this: ImageComparisonResult): BasicArrayList {.base, discardable.}
method toString*(this: ImageComparisonResult): string {.discardable.}
method getBufferedImages*(this: ImageComparisonResult): JArray[BufferedImage] {.base, discardable.}
method getTolerance*(this: ImageComparisonResult): int32 {.base, discardable.}
method setTolerance*(this: ImageComparisonResult, tolerance: int32) {.base.}
method getFrameOne*(this: ImageComparisonResult): int64 {.base, discardable.}
method getFrameTwo*(this: ImageComparisonResult): int64 {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule


# Java field initializers run after the base initializer
proc initFieldsImageComparisonResult(this: ImageComparisonResult) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.bufferedImages = newJArray[BufferedImage](2, default(BufferedImage))
    
    this.isSameHeight = false
    this.isSameWidth = false
    
    
    
    
    
    this.pixelsThatMatch = 0
    this.pixelsIgnored = 0
    this.tolerance = 0
    this.matchingPercent = float32(-1)
    discard

proc initImageComparisonResult*(this: ImageComparisonResult, name: string, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32) =
        this.initFieldsImageComparisonResult()
        this.name = name
        this.nonMatchingPixelVector = newBasicArrayListD()
        this.bufferedImages[0] = bufferedImage
        this.bufferedImages[1] = bufferedImage2
        this.frameOne = frameOne
        this.frameTwo = frameTwo
        this.setTolerance(0)
        var imageHeight: int32 = bufferedImage.getHeight()
        var imageWidth: int32 = bufferedImage.getWidth()
        if bufferedImage.getHeight() != bufferedImage2.getHeight():
            this.isSameHeight = false
            if imageHeight > bufferedImage2.getHeight():
                imageHeight = bufferedImage2.getHeight()
        else:
            this.isSameHeight = true
        if bufferedImage.getWidth() != bufferedImage2.getWidth():
            this.isSameWidth = false
            if imageWidth > bufferedImage2.getWidth():
                imageWidth = bufferedImage2.getWidth()
        else:
            this.isSameWidth = true
        this.imageWidth = imageWidth
        this.imageHeight = imageHeight
        if (not this.isSameWidth) or (not this.isSameHeight):
            let imageUtil: ImageUtil = ImageUtil.getInstance()
            this.logUtil.putF("Images were not the same size? Most likely a resolution change.", this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(jstr("1: ") & jstr(imageUtil.toString(bufferedImage)), this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(jstr("2: ") & jstr(imageUtil.toString(bufferedImage2)), this, this.commonStrings.CONSTRUCTOR)

proc newImageComparisonResult*(name: string, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, frameOne: int64, frameTwo: int64, tolerance: int32): ImageComparisonResult =
    result = jnewNamed(ImageComparisonResult(), "org.allbinary.media.image.comparison.ImageComparisonResult")
    initImageComparisonResult(result, name, bufferedImage, bufferedImage2, frameOne, frameTwo, tolerance)

method getMatchingPercent*(this: ImageComparisonResult): float32 {.base, discardable.} =
        if this.matchingPercent == float32(-1):
            this.matchingPercent = float32(this.pixelsThatMatch) / float32(float32((this.imageWidth *% this.imageHeight)))
        return this.matchingPercent

method add*(this: ImageComparisonResult, pixel: PixelDelta) {.base.} =
        this.nonMatchingPixelVector.add(pixel)

method getNonMatchingPixelVector*(this: ImageComparisonResult): BasicArrayList {.base, discardable.} =
        return this.nonMatchingPixelVector

method toString*(this: ImageComparisonResult): string {.discardable.} =
        return newStringMaker().append("ImageComparisonInfo: ").append(this.name).append(" Number Of Matching Pixels: ").appendint(this.pixelsThatMatch).append("\nNumber Of Non-Matching Pixels: ").appendint(this.getNonMatchingPixelVector().size()).append("\nNumber Of Pixels Ignored: ").appendint(this.pixelsIgnored).append("\nMatching Percentage: ").appendfloat(this.getMatchingPercent()).toString()

method getBufferedImages*(this: ImageComparisonResult): JArray[BufferedImage] {.base, discardable.} =
        return this.bufferedImages

method getTolerance*(this: ImageComparisonResult): int32 {.base, discardable.} =
        return this.tolerance

method setTolerance*(this: ImageComparisonResult, tolerance: int32) {.base.} =
        this.tolerance = tolerance

method getFrameOne*(this: ImageComparisonResult): int64 {.base, discardable.} =
        return this.frameOne

method getFrameTwo*(this: ImageComparisonResult): int64 {.base, discardable.} =
        return this.frameTwo

