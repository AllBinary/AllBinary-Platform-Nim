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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Color as ColorModule
export ColorModule
import java/awt/Rectangle as RectangleModule
export RectangleModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/ImageComparatorConstraintsInterface as ImageComparatorConstraintsInterfaceModule
export ImageComparatorConstraintsInterfaceModule

type
    ImageComparatorConstraints* = ref object of ImageComparatorConstraintsInterface
        logUtil*: LogUtil
        avoidVector*: BasicArrayList
        maxNonMatchingPixelDeltas*: int32
        doImageComparisonEveryNthFrame*: int32

proc newImageComparatorConstraints*(doImageComparisonEveryNthFrame: int32): ImageComparatorConstraints
proc initImageComparatorConstraints*(this: ImageComparatorConstraints, doImageComparisonEveryNthFrame: int32)
method getAvoidVector*(this: ImageComparatorConstraints): BasicArrayList {.base, discardable.}
method isColorAllowed*(this: ImageComparatorConstraints, frame: int32, point: GPoint, color: Color): bool {.discardable.}
method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraints, rectangle: Rectangle): bool {.discardable.}
method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraints, point: GPoint): bool {.discardable.}
method setAvoidVector*(this: ImageComparatorConstraints, avoidVector: BasicArrayList) {.base.}
method getMaxNonMatchingPixelDeltas*(this: ImageComparatorConstraints): int32 {.discardable.}
method setMaxNonMatchingPixelDeltas*(this: ImageComparatorConstraints, maxNonMatchingPixelDeltas: int32) {.base.}
method isFrameAllowed*(this: ImageComparatorConstraints, frame: int32): bool {.discardable.}
method isImageValid*(this: ImageComparatorConstraints, bufferedImage: BufferedImage): bool {.discardable.}
method log*(this: ImageComparatorConstraints) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/collision/RectangleCollisionUtil as RectangleCollisionUtilModule
export RectangleCollisionUtilModule


# Java field initializers run after the base initializer
proc initFieldsImageComparatorConstraints(this: ImageComparatorConstraints) =
    this.logUtil = LogUtil.getInstance()
    
    this.maxNonMatchingPixelDeltas = 0
    
    discard

proc initImageComparatorConstraints*(this: ImageComparatorConstraints, doImageComparisonEveryNthFrame: int32) =
        this.initFieldsImageComparatorConstraints()
        this.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame
        this.setAvoidVector(newBasicArrayListD())

proc newImageComparatorConstraints*(doImageComparisonEveryNthFrame: int32): ImageComparatorConstraints =
    result = jnewNamed(ImageComparatorConstraints(), "org.allbinary.input.automation.module.ImageComparatorConstraints")
    initImageComparatorConstraints(result, doImageComparisonEveryNthFrame)

method getAvoidVector*(this: ImageComparatorConstraints): BasicArrayList {.base, discardable.} =
        return this.avoidVector

method isColorAllowed*(this: ImageComparatorConstraints, frame: int32, point: GPoint, color: Color): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraints, rectangle: Rectangle): bool {.discardable.} =
        var isCollsionWithAvoidRectangles: bool = false
        let avoidVector: BasicArrayList = this.getAvoidVector()
        let size: int32 = avoidVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var avoidRectangle: Rectangle = Rectangle(JObject(avoidVector.get(index)))
                if RectangleCollisionUtil.isCollision(avoidRectangle, rectangle):
                    isCollsionWithAvoidRectangles = true
        return isCollsionWithAvoidRectangles

method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraints, point: GPoint): bool {.discardable.} =
        var isCollsionWithAvoidRectangles: bool = false
        let avoidVector: BasicArrayList = this.getAvoidVector()
        let size: int32 = avoidVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var avoidRectangle: Rectangle = Rectangle(JObject(avoidVector.get(index)))
                if RectangleCollisionUtil.isCollision(avoidRectangle, point):
                    isCollsionWithAvoidRectangles = true
                    break
        return isCollsionWithAvoidRectangles

method setAvoidVector*(this: ImageComparatorConstraints, avoidVector: BasicArrayList) {.base.} =
        this.avoidVector = avoidVector

method getMaxNonMatchingPixelDeltas*(this: ImageComparatorConstraints): int32 {.discardable.} =
        return this.maxNonMatchingPixelDeltas

method setMaxNonMatchingPixelDeltas*(this: ImageComparatorConstraints, maxNonMatchingPixelDeltas: int32) {.base.} =
        this.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas

method isFrameAllowed*(this: ImageComparatorConstraints, frame: int32): bool {.discardable.} =
        var remainder: int32 = ((frame +% 1) mod this.doImageComparisonEveryNthFrame)
        this.logUtil.putF(jstr(jstr(jstr(jstr(jstr(" Frame: ") & jstr(frame)) & jstr(" remainder: ")) & jstr(remainder)) & jstr(" this.doImageComparisonEveryNthFrame: ")) & jstr(this.doImageComparisonEveryNthFrame), this, "isCollisionWithAvoidRectangles")
        if remainder == 0:
            return true
        else:
            return false

method isImageValid*(this: ImageComparatorConstraints, bufferedImage: BufferedImage): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method log*(this: ImageComparatorConstraints) {.base.} =
        let avoidVector: BasicArrayList = this.getAvoidVector()
        let size: int32 = avoidVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var avoidRectangle: Rectangle = Rectangle(JObject(avoidVector.get(index)))
                this.logUtil.putF(jstr("Avoid Rectangle: ") & jstr(avoidRectangle), this, "log")

