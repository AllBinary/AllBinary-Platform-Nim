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
# package org.allbinary.media.image.comparison.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule
import org/allbinary/media/image/comparison/pixel/PixelDelta as PixelDeltaModule
export PixelDeltaModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule
import org/allbinary/media/image/comparison/motion/MotionRectangle as MotionRectangleModule
export MotionRectangleModule

type
    AllMotionRectangles* = ref object of MotionRectangles

proc newAllMotionRectangles*(imageComparisonResult: ImageComparisonResult): AllMotionRectangles
proc initAllMotionRectangles*(this: AllMotionRectangles, imageComparisonResult: ImageComparisonResult)
method createMotionRectangles*(this: AllMotionRectangles, imageComparisonInfo: ImageComparisonResult) {.base.}
method addPixelDeltaToExistingMotionRectangle*(this: AllMotionRectangles, pixelDelta: PixelDelta): bool {.base, discardable.}
method addPixelDeltaToAMotionRectangle*(this: AllMotionRectangles, pixelDelta: PixelDelta) {.base.}
method shouldPixelDeltaPartOfMotionRectangle*(this: AllMotionRectangles, motionRectangle: MotionRectangle, pixelDelta: PixelDelta): bool {.base, discardable.}
method isPixelDeltaLikelyPartOfMotionRectangle*(this: AllMotionRectangles, motionRectangle: MotionRectangle, pixelDelta: PixelDelta): bool {.base, discardable.}

var AllMotionRectangles_NAMEValue: string
var AllMotionRectangles_NAMESet = false
var AllMotionRectangles_NAMEFailed = false
proc NAME*(t: typedesc[AllMotionRectangles]): string =
    if not AllMotionRectangles_NAMESet:
        AllMotionRectangles_NAMESet = true
        try:
            AllMotionRectangles_NAMEValue = "allMotionRectangles_"
        except JException:
            AllMotionRectangles_NAMEFailed = true
            raise
    elif AllMotionRectangles_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AllMotionRectangles")
    AllMotionRectangles_NAMEValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/image/comparison/motion/Rectangle as RectangleModule
export RectangleModule


proc initAllMotionRectangles*(this: AllMotionRectangles, imageComparisonResult: ImageComparisonResult) =
        initMotionRectangles(this, AllMotionRectangles.NAME, imageComparisonResult)
        this.createMotionRectangles(imageComparisonResult)

proc newAllMotionRectangles*(imageComparisonResult: ImageComparisonResult): AllMotionRectangles =
    result = jnewNamed(AllMotionRectangles(), "org.allbinary.media.image.comparison.motion.AllMotionRectangles")
    initAllMotionRectangles(result, imageComparisonResult)

method createMotionRectangles*(this: AllMotionRectangles, imageComparisonInfo: ImageComparisonResult) {.base.} =
        let vector: BasicArrayList = imageComparisonInfo.getNonMatchingPixelVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var pixelDelta: PixelDelta = PixelDelta(JObject(vector.get(index)))
                this.addPixelDeltaToAMotionRectangle(pixelDelta)

method addPixelDeltaToExistingMotionRectangle*(this: AllMotionRectangles, pixelDelta: PixelDelta): bool {.base, discardable.} =
        let vector: BasicArrayList = this.getVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var motionRectangle: MotionRectangle = MotionRectangle(JObject(vector.get(index)))
                if this.shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta):
                    var newWidth: int32 = pixelDelta.getPoint().getX() -% motionRectangle.getRectangle().x
                    var newHeight: int32 = pixelDelta.getPoint().getY() -% motionRectangle.getRectangle().y
                    if newWidth < motionRectangle.getRectangle().width:
                        newWidth = motionRectangle.getRectangle().width
                    if newHeight < motionRectangle.getRectangle().height:
                        newHeight = motionRectangle.getRectangle().height
                    motionRectangle.getRectangle().setSize(newWidth, newHeight)
                    return true
        return false

method addPixelDeltaToAMotionRectangle*(this: AllMotionRectangles, pixelDelta: PixelDelta) {.base.} =
        if (not this.addPixelDeltaToExistingMotionRectangle(pixelDelta)):
            var newRectangle: Rectangle = newRectangle(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), 1, 1)
            var motionRectangle: MotionRectangle = newMotionRectangle(newRectangle)
            motionRectangle.getPixelDeltaVector().add(pixelDelta)
            this.getVector().add(motionRectangle)

method shouldPixelDeltaPartOfMotionRectangle*(this: AllMotionRectangles, motionRectangle: MotionRectangle, pixelDelta: PixelDelta): bool {.base, discardable.} =
        var isPixelLeftOfTheRectangle: bool = false
        if motionRectangle.getRectangle().y > pixelDelta.getPoint().getY():
            raise newJException("Exception", "PixelAboveTheRectangle")
        if motionRectangle.getRectangle().x > pixelDelta.getPoint().getX():
            isPixelLeftOfTheRectangle = true
        if (not isPixelLeftOfTheRectangle):
            return this.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta)
        return false

method isPixelDeltaLikelyPartOfMotionRectangle*(this: AllMotionRectangles, motionRectangle: MotionRectangle, pixelDelta: PixelDelta): bool {.base, discardable.} =
        var maxX: int32 = motionRectangle.getRectangle().x +% motionRectangle.getRectangle().width
        var maxY: int32 = motionRectangle.getRectangle().y +% motionRectangle.getRectangle().height
        var horizontalDistance: int32 = pixelDelta.getPoint().getX() -% maxX
        var verticalDistance: int32 = pixelDelta.getPoint().getY() -% maxY
        if horizontalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD and verticalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD:
            return true
        return false

when declared(newAllMotionRectanglesHook1):
    newAllMotionRectanglesHook1 = proc (imageComparisonResult: ImageComparisonResult): MotionRectangles = newAllMotionRectangles(imageComparisonResult)

