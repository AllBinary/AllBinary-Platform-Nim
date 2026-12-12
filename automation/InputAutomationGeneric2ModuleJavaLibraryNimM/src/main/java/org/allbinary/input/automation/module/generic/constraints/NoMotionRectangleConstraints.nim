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
# package org.allbinary.input.automation.module.generic.constraints

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/input/automation/module/MotionRectangleConstraints as MotionRectangleConstraintsModule
export MotionRectangleConstraintsModule
import org/allbinary/input/automation/module/generic/constraints/Rectangle as RectangleModule
export RectangleModule

type
    NoMotionRectangleConstraints* = ref object of MotionRectangleConstraints

proc newNoMotionRectangleConstraints*(): NoMotionRectangleConstraints
proc initNoMotionRectangleConstraints*(this: NoMotionRectangleConstraints)
method isValid*(this: NoMotionRectangleConstraints, frame: int64, bufferedImage: BufferedImage, rectangle: Rectangle): bool {.discardable.}

import org/allbinary/input/automation/module/generic/constraints/Dimension as DimensionModule
export DimensionModule


proc initNoMotionRectangleConstraints*(this: NoMotionRectangleConstraints) =
        initMotionRectangleConstraints(this)
        this.setMinDimension(newDimension(0, 0))
        this.setMinArea(0)
        this.setMaxDimension(newDimension(Integer.MAX_VALUE, Integer.MAX_VALUE))
        this.setMaxMotionRectangles(Integer.MAX_VALUE)

proc newNoMotionRectangleConstraints*(): NoMotionRectangleConstraints =
    result = jnewNamed(NoMotionRectangleConstraints(), "org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints")
    initNoMotionRectangleConstraints(result)

method isValid*(this: NoMotionRectangleConstraints, frame: int64, bufferedImage: BufferedImage, rectangle: Rectangle): bool {.discardable.} =
        return true

when declared(newNoMotionRectangleConstraintsHook0):
    newNoMotionRectangleConstraintsHook0 = proc (): MotionRectangleConstraints = newNoMotionRectangleConstraints()

