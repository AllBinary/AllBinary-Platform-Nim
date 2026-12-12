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
import java/awt/Rectangle as RectangleModule
export RectangleModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule
import org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface as MotionRectangleConstraintsInterfaceModule
export MotionRectangleConstraintsInterfaceModule

type
    ConstrainedMotionRectangles* = ref object of MotionRectangles
        logUtil*: LogUtil
        motionRectangleConstraintsInterface*: MotionRectangleConstraintsInterface

proc newConstrainedMotionRectangles*(motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, motionRectangles: MotionRectangles): ConstrainedMotionRectangles
proc initConstrainedMotionRectangles*(this: ConstrainedMotionRectangles, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, motionRectangles: MotionRectangles)
method applyMotionRectangleConstraints*(this: ConstrainedMotionRectangles, motionRectangles: MotionRectangles) {.base.}
method getMotionRectangleConstraintsInterface*(this: ConstrainedMotionRectangles): MotionRectangleConstraintsInterface {.base, discardable.}
method setMotionRectangleConstraintsInterface*(this: ConstrainedMotionRectangles, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface) {.base.}

var ConstrainedMotionRectangles_NAMEValue: string
var ConstrainedMotionRectangles_NAMESet = false
var ConstrainedMotionRectangles_NAMEFailed = false
proc NAME*(t: typedesc[ConstrainedMotionRectangles]): string =
    if not ConstrainedMotionRectangles_NAMESet:
        ConstrainedMotionRectangles_NAMESet = true
        try:
            ConstrainedMotionRectangles_NAMEValue = "constrainedMotionRectangles_"
        except JException:
            ConstrainedMotionRectangles_NAMEFailed = true
            raise
    elif ConstrainedMotionRectangles_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ConstrainedMotionRectangles")
    ConstrainedMotionRectangles_NAMEValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/media/image/comparison/motion/MotionRectangle as MotionRectangleModule
export MotionRectangleModule


# Java field initializers run after the base initializer
proc initFieldsConstrainedMotionRectangles(this: ConstrainedMotionRectangles) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initConstrainedMotionRectangles*(this: ConstrainedMotionRectangles, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, motionRectangles: MotionRectangles) =
        initMotionRectangles(this, ConstrainedMotionRectangles.NAME, motionRectangles.getImageComparisonResult())
        this.initFieldsConstrainedMotionRectangles()
        this.setMotionRectangleConstraintsInterface(motionRectangleConstraintsInterface)

proc newConstrainedMotionRectangles*(motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, motionRectangles: MotionRectangles): ConstrainedMotionRectangles =
    result = jnewNamed(ConstrainedMotionRectangles(), "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles")
    initConstrainedMotionRectangles(result, motionRectangleConstraintsInterface, motionRectangles)

method applyMotionRectangleConstraints*(this: ConstrainedMotionRectangles, motionRectangles: MotionRectangles) {.base.} =
        this.logUtil.putF(jstr("Start - Size Before: ") & jstr(motionRectangles.getVector().size()), this, "applyMotionRectangleConstraints")
        let bufferedImageArray: JArray[BufferedImage] = motionRectangles.getImageComparisonResult().getBufferedImages()
        var bufferedImage: BufferedImage = bufferedImageArray[1]
        let vector: BasicArrayList = newBasicArrayListD()
        let vector2: BasicArrayList = motionRectangles.getVector()
        let size: int32 = vector2.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let motionRectangle: MotionRectangle = MotionRectangle(JObject(vector2.get(index)))
                let rectangle: Rectangle = motionRectangle.getRectangle()
                let isTooSmall: bool = this.getMotionRectangleConstraintsInterface().isTooSmall(rectangle)
                if isTooSmall:
                    continue
                var isAreaTooSmall: bool = this.getMotionRectangleConstraintsInterface().isAreaTooSmall(rectangle)
                if isAreaTooSmall:
                    continue
                var isTooBig: bool = this.getMotionRectangleConstraintsInterface().isTooBig(rectangle)
                if isTooBig:
                    continue
                var isValid: bool = this.getMotionRectangleConstraintsInterface().isValid(this.getImageComparisonResult().getFrameTwo(), bufferedImage, motionRectangle.getRectangle())
                if (not isValid):
                    continue
                if (not isTooSmall) and (not isAreaTooSmall) and (not isTooBig) and isValid:
                    vector.add(motionRectangle)
        this.setVector(vector)

method getMotionRectangleConstraintsInterface*(this: ConstrainedMotionRectangles): MotionRectangleConstraintsInterface {.base, discardable.} =
        return this.motionRectangleConstraintsInterface

method setMotionRectangleConstraintsInterface*(this: ConstrainedMotionRectangles, motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface) {.base.} =
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface

when declared(newConstrainedMotionRectanglesHook2):
    newConstrainedMotionRectanglesHook2 = proc (motionRectangleConstraintsInterface: MotionRectangleConstraintsInterface, motionRectangles: MotionRectangles): MotionRectangles = newConstrainedMotionRectangles(motionRectangleConstraintsInterface, motionRectangles)

