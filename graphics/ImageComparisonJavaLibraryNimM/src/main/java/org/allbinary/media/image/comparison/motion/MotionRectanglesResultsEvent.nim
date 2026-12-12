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
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/image/comparison/motion/MotionRectangles as MotionRectanglesModule
export MotionRectanglesModule

type
    MotionRectanglesResultsEvent* = ref object of AllBinaryEventObject
        frame*: int64
        motionRectangles*: MotionRectangles

proc newMotionRectanglesResultsEvent*(anyType: JObject, frame: int64, motionRectangles: MotionRectangles): MotionRectanglesResultsEvent
proc initMotionRectanglesResultsEvent*(this: MotionRectanglesResultsEvent, anyType: JObject, frame: int64, motionRectangles: MotionRectangles)
method getMotionRectangles*(this: MotionRectanglesResultsEvent): MotionRectangles {.base, discardable.}
method setMotionRectangles*(this: MotionRectanglesResultsEvent, motionRectangles: MotionRectangles) {.base.}
method getFrame*(this: MotionRectanglesResultsEvent): int64 {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsMotionRectanglesResultsEvent(this: MotionRectanglesResultsEvent) =
    
    
    discard

proc initMotionRectanglesResultsEvent*(this: MotionRectanglesResultsEvent, anyType: JObject, frame: int64, motionRectangles: MotionRectangles) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsMotionRectanglesResultsEvent()
        this.frame = frame
        this.setMotionRectangles(motionRectangles)

proc newMotionRectanglesResultsEvent*(anyType: JObject, frame: int64, motionRectangles: MotionRectangles): MotionRectanglesResultsEvent =
    result = jnewNamed(MotionRectanglesResultsEvent(), "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent")
    initMotionRectanglesResultsEvent(result, anyType, frame, motionRectangles)

method getMotionRectangles*(this: MotionRectanglesResultsEvent): MotionRectangles {.base, discardable.} =
        return this.motionRectangles

method setMotionRectangles*(this: MotionRectanglesResultsEvent, motionRectangles: MotionRectangles) {.base.} =
        this.motionRectangles = motionRectangles

method getFrame*(this: MotionRectanglesResultsEvent): int64 {.base, discardable.} =
        return this.frame

when declared(newMotionRectanglesResultsEventHook3):
    newMotionRectanglesResultsEventHook3 = proc (anyType: JObject, frame: int64, motionRectangles: MotionRectangles): AllBinaryEventObject = newMotionRectanglesResultsEvent(anyType, frame, motionRectangles)

