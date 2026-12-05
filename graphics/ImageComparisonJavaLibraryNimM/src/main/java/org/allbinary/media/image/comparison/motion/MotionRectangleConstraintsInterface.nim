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
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/media/image/comparison/motion/Dimension as DimensionModule
export DimensionModule
import org/allbinary/media/image/comparison/motion/Rectangle as RectangleModule
export RectangleModule

type
    MotionRectangleConstraintsInterface* = ref object of JObject

proc newMotionRectangleConstraintsInterface*(): MotionRectangleConstraintsInterface = MotionRectangleConstraintsInterface()



method getMaxMotionRectangles*(this: MotionRectangleConstraintsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxMotionRectangles")

method getMinDimension*(this: MotionRectangleConstraintsInterface): Dimension {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMinDimension")

method getMinArea*(this: MotionRectangleConstraintsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMinArea")

method getMaxDimension*(this: MotionRectangleConstraintsInterface): Dimension {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxDimension")

method isTooSmall*(this: MotionRectangleConstraintsInterface, rectangle: Rectangle): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isTooSmall")

method isAreaTooSmall*(this: MotionRectangleConstraintsInterface, rectangle: Rectangle): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isAreaTooSmall")

method isTooBig*(this: MotionRectangleConstraintsInterface, rectangle: Rectangle): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isTooBig")

method isValid*(this: MotionRectangleConstraintsInterface, frame: int64, bufferedImage: BufferedImage, rectangle: Rectangle): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")

