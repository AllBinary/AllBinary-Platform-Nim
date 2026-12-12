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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule
import org/allbinary/input/automation/module/Dimension as DimensionModule
export DimensionModule
import org/allbinary/input/automation/module/Rectangle as RectangleModule
export RectangleModule

type
    MotionRectangleConstraints* = ref object of MotionRectangleConstraintsInterface
        minDimension*: Dimension
        maxDimension*: Dimension
        maxMotionRectangles*: int32
        minArea*: int32

proc newMotionRectangleConstraints*(): MotionRectangleConstraints
proc initMotionRectangleConstraints*(this: MotionRectangleConstraints)
method getMinDimension*(this: MotionRectangleConstraints): Dimension {.discardable.}
method getMaxDimension*(this: MotionRectangleConstraints): Dimension {.discardable.}
method isTooSmall*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.}
method isAreaTooSmall*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.}
method isTooBig*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.}
method isValid*(this: MotionRectangleConstraints, frame: int64, bufferedImage: BufferedImage, rectangle: Rectangle): bool {.discardable.}
method setMinDimension*(this: MotionRectangleConstraints, minDimension: Dimension) {.base.}
method setMaxDimension*(this: MotionRectangleConstraints, maxDimension: Dimension) {.base.}
method getMaxMotionRectangles*(this: MotionRectangleConstraints): int32 {.discardable.}
method setMaxMotionRectangles*(this: MotionRectangleConstraints, maxMotionRectangles: int32) {.base.}
method getMinArea*(this: MotionRectangleConstraints): int32 {.discardable.}
method setMinArea*(this: MotionRectangleConstraints, minArea: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsMotionRectangleConstraints(this: MotionRectangleConstraints) =
    
    
    this.maxMotionRectangles = 0
    this.minArea = 0
    discard

proc initMotionRectangleConstraints*(this: MotionRectangleConstraints) =
        this.initFieldsMotionRectangleConstraints()
        discard

proc newMotionRectangleConstraints*(): MotionRectangleConstraints =
    result = jnewNamed(MotionRectangleConstraints(), "org.allbinary.input.automation.module.MotionRectangleConstraints")
    initMotionRectangleConstraints(result)

method getMinDimension*(this: MotionRectangleConstraints): Dimension {.discardable.} =
        return this.minDimension

method getMaxDimension*(this: MotionRectangleConstraints): Dimension {.discardable.} =
        return this.maxDimension

method isTooSmall*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.} =
        if rectangle.width < this.getMinDimension().width or rectangle.height < this.getMinDimension().height:
            return true
        else:
            return false

method isAreaTooSmall*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.} =
        if rectangle.width *% rectangle.height < this.getMinArea():
            return true
        else:
            return false

method isTooBig*(this: MotionRectangleConstraints, rectangle: Rectangle): bool {.discardable.} =
        if rectangle.width > this.getMaxDimension().width or rectangle.height > this.getMaxDimension().height:
            return true
        else:
            return false

method isValid*(this: MotionRectangleConstraints, frame: int64, bufferedImage: BufferedImage, rectangle: Rectangle): bool {.discardable.} =
        raise newJException("RuntimeException", "")

method setMinDimension*(this: MotionRectangleConstraints, minDimension: Dimension) {.base.} =
        this.minDimension = minDimension

method setMaxDimension*(this: MotionRectangleConstraints, maxDimension: Dimension) {.base.} =
        this.maxDimension = maxDimension

method getMaxMotionRectangles*(this: MotionRectangleConstraints): int32 {.discardable.} =
        return this.maxMotionRectangles

method setMaxMotionRectangles*(this: MotionRectangleConstraints, maxMotionRectangles: int32) {.base.} =
        this.maxMotionRectangles = maxMotionRectangles

method getMinArea*(this: MotionRectangleConstraints): int32 {.discardable.} =
        return this.minArea

method setMinArea*(this: MotionRectangleConstraints, minArea: int32) {.base.} =
        this.minArea = minArea

