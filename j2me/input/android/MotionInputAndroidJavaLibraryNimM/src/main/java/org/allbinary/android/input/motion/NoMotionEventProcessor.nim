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
import org/allbinary/android/input/motion/MotionEventProcessor as MotionEventProcessorModule
export MotionEventProcessorModule

type
    NoMotionEventProcessor* = ref object of MotionEventProcessor

proc newNoMotionEventProcessor*(): NoMotionEventProcessor
proc getInstance*(t: typedesc[NoMotionEventProcessor]): MotionEventProcessor {.discardable.}


var NoMotionEventProcessor_SINGLETONValue: MotionEventProcessor
var NoMotionEventProcessor_SINGLETONSet = false
var NoMotionEventProcessor_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[NoMotionEventProcessor]): MotionEventProcessor =
    if not NoMotionEventProcessor_SINGLETONSet:
        NoMotionEventProcessor_SINGLETONSet = true
        try:
            NoMotionEventProcessor_SINGLETONValue = newMotionEventProcessor()
        except JException:
            NoMotionEventProcessor_SINGLETONFailed = true
            raise
    elif NoMotionEventProcessor_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NoMotionEventProcessor")
    NoMotionEventProcessor_SINGLETONValue


proc initNoMotionEventProcessor*(this: NoMotionEventProcessor) =
    initMotionEventProcessor(this)

proc newNoMotionEventProcessor*(): NoMotionEventProcessor =
    result = jnewNamed(NoMotionEventProcessor(), "org.allbinary.android.input.motion.NoMotionEventProcessor")
    initNoMotionEventProcessor(result)

proc getInstance*(t: typedesc[NoMotionEventProcessor]): MotionEventProcessor {.discardable.} =
        return NoMotionEventProcessor.SINGLETON

when defined(jStaticCheck):
    proc jStaticCheckNoMotionEventProcessor() {.used.} =
        discard NoMotionEventProcessor.getInstance()
        discard NoMotionEventProcessor.SINGLETON


when defined(jClinits):
    proc jclinitNoMotionEventProcessor*() =
        discard NoMotionEventProcessor.SINGLETON


when declared(newNoMotionEventProcessorHook0):
    newNoMotionEventProcessorHook0 = proc (): MotionEventProcessor = newNoMotionEventProcessor()

