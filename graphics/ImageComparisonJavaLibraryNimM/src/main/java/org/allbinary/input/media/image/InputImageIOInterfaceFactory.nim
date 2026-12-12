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
# package org.allbinary.input.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/image/io/ImageIOInterface as ImageIOInterfaceModule
export ImageIOInterfaceModule
import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule

type
    InputImageIOInterfaceFactory* = ref object of JObject

proc newInputImageIOInterfaceFactory*(): InputImageIOInterfaceFactory
proc initInputImageIOInterfaceFactory*(this: InputImageIOInterfaceFactory)
proc getInstance*(t: typedesc[InputImageIOInterfaceFactory], imageType: InputImageType): ImageIOInterface {.discardable.}

import org/allbinary/input/media/image/capture/CapturedImageInputOutput as CapturedImageInputOutputModule
export CapturedImageInputOutputModule
import org/allbinary/media/image/comparison/ComparisonImageInputOutput as ComparisonImageInputOutputModule
export ComparisonImageInputOutputModule
import org/allbinary/media/image/comparison/motion/MotionRectanglesImageInputOutput as MotionRectanglesImageInputOutputModule
export MotionRectanglesImageInputOutputModule


proc initInputImageIOInterfaceFactory*(this: InputImageIOInterfaceFactory) =
        discard
        discard

proc newInputImageIOInterfaceFactory*(): InputImageIOInterfaceFactory =
    result = jnewNamed(InputImageIOInterfaceFactory(), "org.allbinary.input.media.image.InputImageIOInterfaceFactory")
    initInputImageIOInterfaceFactory(result)

proc getInstance*(t: typedesc[InputImageIOInterfaceFactory], imageType: InputImageType): ImageIOInterface {.discardable.} =
        if (jSame(imageType, InputImageType.CAPTURE)):
            return newCapturedImageInputOutput()
        elif (jSame(imageType, InputImageType.COMPARISON)):
            return newComparisonImageInputOutput()
        elif (jSame(imageType, InputImageType.MOTION)):
            return newMotionRectanglesImageInputOutput()
        else:
            raise newJException("Exception", jstr("No ImageIOInterface for: ") & jstr(imageType.toString()))

when defined(jStaticCheck):
    proc jStaticCheckInputImageIOInterfaceFactory() {.used.} =
        discard InputImageIOInterfaceFactory.getInstance(default(InputImageType))


