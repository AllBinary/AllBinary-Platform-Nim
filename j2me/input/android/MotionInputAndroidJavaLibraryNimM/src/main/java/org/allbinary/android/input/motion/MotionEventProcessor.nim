#[
 
  AllBinary Open License Version 1
  Copyright (c) 2009 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

{.warning[UnusedImport]: off.}
import allbinary_java
import android/view/MotionEvent as MotionEventModule
export MotionEventModule

type
    MotionEventProcessor* = ref object of JObject

proc newMotionEventProcessor*(): MotionEventProcessor
proc initMotionEventProcessor*(this: MotionEventProcessor)
method process*(this: MotionEventProcessor, motionEvent: MotionEvent) {.base.}



proc initMotionEventProcessor*(this: MotionEventProcessor) =
        discard
        discard

proc newMotionEventProcessor*(): MotionEventProcessor =
    result = jnewNamed(MotionEventProcessor(), "org.allbinary.android.input.motion.MotionEventProcessor")
    initMotionEventProcessor(result)

method process*(this: MotionEventProcessor, motionEvent: MotionEvent) {.base.} =
        discard

