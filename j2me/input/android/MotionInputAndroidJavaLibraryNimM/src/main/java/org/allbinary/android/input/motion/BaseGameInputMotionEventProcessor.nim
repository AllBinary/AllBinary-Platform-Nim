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
import org/allbinary/input/motion/gesture/observer/GameMotionGestureListener as GameMotionGestureListenerModule
export GameMotionGestureListenerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/android/input/motion/MotionEventProcessor as MotionEventProcessorModule
export MotionEventProcessorModule

type
    BaseGameInputMotionEventProcessor* = ref object of MotionEventProcessor
        commonStrings*: CommonStrings
        gameMotionGestureListener*: GameMotionGestureListener

proc newBaseGameInputMotionEventProcessor*(): BaseGameInputMotionEventProcessor
proc initBaseGameInputMotionEventProcessor*(this: BaseGameInputMotionEventProcessor)
method process*(this: BaseGameInputMotionEventProcessor, motionEvent: MotionEvent)
method addListener*(this: BaseGameInputMotionEventProcessor) {.base.}

import org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler as BasicMotionGesturesHandlerModule
export BasicMotionGesturesHandlerModule
import org/allbinary/input/motion/gesture/observer/MotionGestureReceiveInterfaceFactory as MotionGestureReceiveInterfaceFactoryModule
export MotionGestureReceiveInterfaceFactoryModule


# Java field initializers run after the base initializer
proc initFieldsBaseGameInputMotionEventProcessor(this: BaseGameInputMotionEventProcessor) =
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initBaseGameInputMotionEventProcessor*(this: BaseGameInputMotionEventProcessor) =
        initMotionEventProcessor(this)
        this.initFieldsBaseGameInputMotionEventProcessor()
        this.gameMotionGestureListener = newGameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance())
        this.addListener()

proc newBaseGameInputMotionEventProcessor*(): BaseGameInputMotionEventProcessor =
    result = jnewNamed(BaseGameInputMotionEventProcessor(), "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor")
    initBaseGameInputMotionEventProcessor(result)

method process*(this: BaseGameInputMotionEventProcessor, motionEvent: MotionEvent) =
        discard

method addListener*(this: BaseGameInputMotionEventProcessor) {.base.} =
        var motionGesturesHandler: BasicMotionGesturesHandler = BasicMotionGesturesHandler.getInstance()
        motionGesturesHandler.addListenerInterface(this.gameMotionGestureListener)

when declared(newBaseGameInputMotionEventProcessorHook0):
    newBaseGameInputMotionEventProcessorHook0 = proc (): MotionEventProcessor = newBaseGameInputMotionEventProcessor()

