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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/media/image/comparison/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/media/image/comparison/Color as ColorModule
export ColorModule

type
    ImageComparatorConstraintsInterface* = ref object of JObject

proc newImageComparatorConstraintsInterface*(): ImageComparatorConstraintsInterface = ImageComparatorConstraintsInterface()



method getMaxNonMatchingPixelDeltas*(this: ImageComparatorConstraintsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMaxNonMatchingPixelDeltas")

method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraintsInterface, rectangle: Rectangle): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isCollisionWithAvoidRectangles")

method isCollisionWithAvoidRectangles*(this: ImageComparatorConstraintsInterface, point: GPoint): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isCollisionWithAvoidRectangles")

method isColorAllowed*(this: ImageComparatorConstraintsInterface, frame: int32, point: GPoint, color: Color): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isColorAllowed")

method isImageValid*(this: ImageComparatorConstraintsInterface, bufferedImage: BufferedImage): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isImageValid")

method isFrameAllowed*(this: ImageComparatorConstraintsInterface, frame: int32): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isFrameAllowed")

