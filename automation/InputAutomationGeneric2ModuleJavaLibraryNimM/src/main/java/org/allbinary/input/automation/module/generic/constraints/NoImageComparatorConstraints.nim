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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/input/automation/module/ImageComparatorConstraints as ImageComparatorConstraintsModule
export ImageComparatorConstraintsModule
import org/allbinary/input/automation/module/generic/constraints/Color as ColorModule
export ColorModule

type
    NoImageComparatorConstraints* = ref object of ImageComparatorConstraints

proc newNoImageComparatorConstraints*(): NoImageComparatorConstraints
proc initNoImageComparatorConstraints*(this: NoImageComparatorConstraints)
method isColorAllowed*(this: NoImageComparatorConstraints, frame: int32, point: GPoint, color: Color): bool {.discardable.}
method isImageValid*(this: NoImageComparatorConstraints, bufferedImage: BufferedImage): bool {.discardable.}



proc initNoImageComparatorConstraints*(this: NoImageComparatorConstraints) =
        initImageComparatorConstraints(this, 1)
        this.setMaxNonMatchingPixelDeltas(Integer.MAX_VALUE)

proc newNoImageComparatorConstraints*(): NoImageComparatorConstraints =
    result = jnewNamed(NoImageComparatorConstraints(), "org.allbinary.input.automation.module.generic.constraints.NoImageComparatorConstraints")
    initNoImageComparatorConstraints(result)

method isColorAllowed*(this: NoImageComparatorConstraints, frame: int32, point: GPoint, color: Color): bool {.discardable.} =
        return true

method isImageValid*(this: NoImageComparatorConstraints, bufferedImage: BufferedImage): bool {.discardable.} =
        return true

when declared(newNoImageComparatorConstraintsHook0):
    newNoImageComparatorConstraintsHook0 = proc (): ImageComparatorConstraints = newNoImageComparatorConstraints()

