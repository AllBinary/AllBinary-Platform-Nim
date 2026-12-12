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
import org/allbinary/logic/util/cache/CacheableInterface as CacheableInterfaceModule
export CacheableInterfaceModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule

type
    MotionRectanglesResultsFrameCacheable* = ref object of CacheableInterface
        motionRectangles*: MotionRectangles
        frame*: int64

proc newMotionRectanglesResultsFrameCacheable*(motionRectangles: MotionRectangles, frame: int64): MotionRectanglesResultsFrameCacheable
proc initMotionRectanglesResultsFrameCacheable*(this: MotionRectanglesResultsFrameCacheable, motionRectangles: MotionRectangles, frame: int64)
method getKey*(this: MotionRectanglesResultsFrameCacheable): JObject {.discardable.}
method getMotionRectangles*(this: MotionRectanglesResultsFrameCacheable): MotionRectangles {.base, discardable.}
method setMotionRectangles*(this: MotionRectanglesResultsFrameCacheable, motionRectangles: MotionRectangles) {.base.}
method toString*(this: MotionRectanglesResultsFrameCacheable): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsMotionRectanglesResultsFrameCacheable(this: MotionRectanglesResultsFrameCacheable) =
    
    
    discard

proc initMotionRectanglesResultsFrameCacheable*(this: MotionRectanglesResultsFrameCacheable, motionRectangles: MotionRectangles, frame: int64) =
        this.initFieldsMotionRectanglesResultsFrameCacheable()
        this.frame = frame
        this.setMotionRectangles(motionRectangles)

proc newMotionRectanglesResultsFrameCacheable*(motionRectangles: MotionRectangles, frame: int64): MotionRectanglesResultsFrameCacheable =
    result = jnewNamed(MotionRectanglesResultsFrameCacheable(), "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable")
    initMotionRectanglesResultsFrameCacheable(result, motionRectangles, frame)

method getKey*(this: MotionRectanglesResultsFrameCacheable): JObject {.discardable.} =
        return this.frame

method getMotionRectangles*(this: MotionRectanglesResultsFrameCacheable): MotionRectangles {.base, discardable.} =
        return this.motionRectangles

method setMotionRectangles*(this: MotionRectanglesResultsFrameCacheable, motionRectangles: MotionRectangles) {.base.} =
        this.motionRectangles = motionRectangles

method toString*(this: MotionRectanglesResultsFrameCacheable): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(" Frame: ")
        stringBuffer.append(this.getKey().toString())
        return stringBuffer.toString()

