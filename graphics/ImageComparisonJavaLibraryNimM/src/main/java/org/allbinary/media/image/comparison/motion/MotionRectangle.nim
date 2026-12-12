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
import java/lang/Cloneable as CloneableModule
export CloneableModule
import java/awt/Rectangle as RectangleModule
export RectangleModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    MotionRectangle* = ref object of Cloneable
        rectangle*: Rectangle
        pixelDeltaVector*: BasicArrayList

proc newMotionRectangle*(rectangle: Rectangle): MotionRectangle
proc initMotionRectangle*(this: MotionRectangle, rectangle: Rectangle)
method getRectangle*(this: MotionRectangle): Rectangle {.discardable.}
method setRectangle*(this: MotionRectangle, rectangle: Rectangle)
method getPixelDeltaVector*(this: MotionRectangle): BasicArrayList {.discardable.}
method setPixelDeltaVector*(this: MotionRectangle, pixelDeltaVector: BasicArrayList)
method clone*(this: MotionRectangle): JObject {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsMotionRectangle(this: MotionRectangle) =
    
    
    discard

proc initMotionRectangle*(this: MotionRectangle, rectangle: Rectangle) =
        this.initFieldsMotionRectangle()
        this.setRectangle(rectangle)
        this.setPixelDeltaVector(newBasicArrayListD())

proc newMotionRectangle*(rectangle: Rectangle): MotionRectangle =
    result = jnewNamed(MotionRectangle(), "org.allbinary.media.image.comparison.motion.MotionRectangle")
    initMotionRectangle(result, rectangle)

method getRectangle*(this: MotionRectangle): Rectangle {.discardable.} =
        return this.rectangle

method setRectangle*(this: MotionRectangle, rectangle: Rectangle) =
        this.rectangle = rectangle

method getPixelDeltaVector*(this: MotionRectangle): BasicArrayList {.discardable.} =
        return this.pixelDeltaVector

method setPixelDeltaVector*(this: MotionRectangle, pixelDeltaVector: BasicArrayList) =
        this.pixelDeltaVector = pixelDeltaVector

method clone*(this: MotionRectangle): JObject {.discardable.} =
        var motionRectangle: MotionRectangle = newMotionRectangle(Rectangle(JObject(this.getRectangle().clone())))
        motionRectangle.setPixelDeltaVector(BasicArrayList(JObject(this.getPixelDeltaVector().clone())))
        return motionRectangle

