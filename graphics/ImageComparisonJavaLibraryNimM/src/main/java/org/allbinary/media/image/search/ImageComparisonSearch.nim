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
# package org.allbinary.media.image.search

{.warning[UnusedImport]: off.}
import allbinary_java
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
    ImageComparisonSearch* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        isSameHeight*: bool
        isSameWidth*: bool
        pixelsThatMatch*: int32
        pixelsIgnored*: int32
        imageHeight*: int32
        imageWidth*: int32
        tolerance*: int32
        nonMatchingPixelVector*: BasicArrayList
        bufferedImages*: JArray[BufferedImage]
        matchingPercent*: float32

proc newImageComparisonSearch*(bufferedImage: BufferedImage, bufferedImage2: BufferedImage, tolerance: int32): ImageComparisonSearch
proc initImageComparisonSearch*(this: ImageComparisonSearch, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, tolerance: int32)
method getMatchingPercent*(this: ImageComparisonSearch): float32 {.base, discardable.}
method add*(this: ImageComparisonSearch, pixel: PixelDelta) {.base.}
method getNonMatchingPixelVector*(this: ImageComparisonSearch): BasicArrayList {.base, discardable.}
method toString*(this: ImageComparisonSearch): string {.discardable.}
method getBufferedImages*(this: ImageComparisonSearch): JArray[BufferedImage] {.base, discardable.}
method setBufferedImages*(this: ImageComparisonSearch, bufferedImages: JArray[BufferedImage]) {.base.}
method getTolerance*(this: ImageComparisonSearch): int32 {.base, discardable.}
method setTolerance*(this: ImageComparisonSearch, tolerance: int32) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule


# Java field initializers run after the base initializer
proc initFieldsImageComparisonSearch(this: ImageComparisonSearch) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.isSameHeight = false
    this.isSameWidth = false
    this.pixelsThatMatch = 0
    this.pixelsIgnored = 0
    
    
    this.tolerance = 0
    
    
    this.matchingPercent = float32(-1)
    discard

proc initImageComparisonSearch*(this: ImageComparisonSearch, bufferedImage: BufferedImage, bufferedImage2: BufferedImage, tolerance: int32) =
        this.initFieldsImageComparisonSearch()
        this.nonMatchingPixelVector = newBasicArrayListD()
        this.setBufferedImages(newJArray[BufferedImage](2, default(BufferedImage)))
        this.getBufferedImages()[0] = bufferedImage
        this.getBufferedImages()[1] = bufferedImage2
        this.imageHeight = bufferedImage.getHeight()
        this.imageWidth = bufferedImage.getWidth()
        if bufferedImage.getHeight() != bufferedImage2.getHeight():
            this.isSameHeight = false
            if this.imageHeight > bufferedImage2.getHeight():
                this.imageHeight = bufferedImage2.getHeight()
        else:
            this.isSameHeight = true
        if bufferedImage.getWidth() != bufferedImage2.getWidth():
            this.isSameWidth = false
            if this.imageWidth > bufferedImage2.getWidth():
                this.imageWidth = bufferedImage2.getWidth()
        else:
            this.isSameWidth = true
        if (not this.isSameWidth) or (not this.isSameHeight):
            let imageUtil: ImageUtil = ImageUtil.getInstance()
            this.logUtil.putF("Images were not the same size? Most likely a resolution change.", this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(jstr("1: ") & jstr(imageUtil.toString(bufferedImage)), this, this.commonStrings.CONSTRUCTOR)
            this.logUtil.putF(jstr("2: ") & jstr(imageUtil.toString(bufferedImage2)), this, this.commonStrings.CONSTRUCTOR)

proc newImageComparisonSearch*(bufferedImage: BufferedImage, bufferedImage2: BufferedImage, tolerance: int32): ImageComparisonSearch =
    result = jnewNamed(ImageComparisonSearch(), "org.allbinary.media.image.search.ImageComparisonSearch")
    initImageComparisonSearch(result, bufferedImage, bufferedImage2, tolerance)

method getMatchingPercent*(this: ImageComparisonSearch): float32 {.base, discardable.} =
        if this.matchingPercent == float32(-1):
            this.matchingPercent = float32(this.pixelsThatMatch) / float32(float32((this.imageWidth *% this.imageHeight)))
        return this.matchingPercent

method add*(this: ImageComparisonSearch, pixel: PixelDelta) {.base.} =
        this.nonMatchingPixelVector.add(pixel)

method getNonMatchingPixelVector*(this: ImageComparisonSearch): BasicArrayList {.base, discardable.} =
        return this.nonMatchingPixelVector

method toString*(this: ImageComparisonSearch): string {.discardable.} =
        return jstr(jstr(jstr(jstr(jstr(jstr(jstr(jstr("ImageComparisonInfo: ") & jstr(" Number Of Matching Pixels: ")) & jstr(this.pixelsThatMatch)) & jstr("\nNumber Of Non-Matching Pixels: ")) & jstr(this.getNonMatchingPixelVector().size())) & jstr("\nNumber Of Pixels Ignored: ")) & jstr(this.pixelsIgnored)) & jstr("\nMatching Percentage: ")) & jstr(this.getMatchingPercent())

method getBufferedImages*(this: ImageComparisonSearch): JArray[BufferedImage] {.base, discardable.} =
        return this.bufferedImages

method setBufferedImages*(this: ImageComparisonSearch, bufferedImages: JArray[BufferedImage]) {.base.} =
        this.bufferedImages = bufferedImages

method getTolerance*(this: ImageComparisonSearch): int32 {.base, discardable.} =
        return this.tolerance

method setTolerance*(this: ImageComparisonSearch, tolerance: int32) {.base.} =
        this.tolerance = tolerance

