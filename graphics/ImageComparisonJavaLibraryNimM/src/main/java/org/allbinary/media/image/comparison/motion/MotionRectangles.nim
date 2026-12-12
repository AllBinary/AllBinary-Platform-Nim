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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/image/comparison/ImageComparisonResult as ImageComparisonResultModule
export ImageComparisonResultModule

type
    MotionRectangles* = ref object of JObject
        name*: string
        rectangleVector*: BasicArrayList
        imageComparisonResult*: ImageComparisonResult
        MAX_PIXEL_DISTANCE_THRESHOLD*: int32

proc newMotionRectangles*(name: string, imageComparisonResult: ImageComparisonResult): MotionRectangles
proc initMotionRectangles*(this: MotionRectangles, name: string, imageComparisonResult: ImageComparisonResult)
method getVector*(this: MotionRectangles): BasicArrayList {.base, discardable.}
method setVector*(this: MotionRectangles, rectangleVector: BasicArrayList) {.base.}
method getName*(this: MotionRectangles): string {.base, discardable.}
method getImageComparisonResult*(this: MotionRectangles): ImageComparisonResult {.base, discardable.}
method setImageComparisonResult*(this: MotionRectangles, imageComparisonResult: ImageComparisonResult) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsMotionRectangles(this: MotionRectangles) =
    
    
    
    this.MAX_PIXEL_DISTANCE_THRESHOLD = 2
    discard

proc initMotionRectangles*(this: MotionRectangles, name: string, imageComparisonResult: ImageComparisonResult) =
        this.initFieldsMotionRectangles()
        this.name = name
        this.setImageComparisonResult(imageComparisonResult)
        this.setVector(newBasicArrayListD())

proc newMotionRectangles*(name: string, imageComparisonResult: ImageComparisonResult): MotionRectangles =
    result = jnewNamed(MotionRectangles(), "org.allbinary.media.image.comparison.motion.MotionRectangles")
    initMotionRectangles(result, name, imageComparisonResult)

method getVector*(this: MotionRectangles): BasicArrayList {.base, discardable.} =
        return this.rectangleVector

method setVector*(this: MotionRectangles, rectangleVector: BasicArrayList) {.base.} =
        this.rectangleVector = rectangleVector

method getName*(this: MotionRectangles): string {.base, discardable.} =
        return this.name

method getImageComparisonResult*(this: MotionRectangles): ImageComparisonResult {.base, discardable.} =
        return this.imageComparisonResult

method setImageComparisonResult*(this: MotionRectangles, imageComparisonResult: ImageComparisonResult) {.base.} =
        this.imageComparisonResult = imageComparisonResult

