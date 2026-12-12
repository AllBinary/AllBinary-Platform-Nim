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
import org/allbinary/game/input/motion/action/SingleKeyPressGameKeyFromMotionGestureEventListener as SingleKeyPressGameKeyFromMotionGestureEventListenerModule
export SingleKeyPressGameKeyFromMotionGestureEventListenerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/android/input/motion/MotionEventProcessor as MotionEventProcessorModule
export MotionEventProcessorModule

type
    TrackballGameInputMotionEventProcessor* = ref object of MotionEventProcessor
        logUtil*: LogUtil
        listener*: SingleKeyPressGameKeyFromMotionGestureEventListener
        commonStrings*: CommonStrings

proc newTrackballGameInputMotionEventProcessor*(): TrackballGameInputMotionEventProcessor
proc initTrackballGameInputMotionEventProcessor*(this: TrackballGameInputMotionEventProcessor)
proc getInstance*(t: typedesc[TrackballGameInputMotionEventProcessor]): TrackballGameInputMotionEventProcessor {.discardable.}
method process*(this: TrackballGameInputMotionEventProcessor, motionEvent: MotionEvent)

import org/allbinary/input/motion/trackball/action/DownTrackballInputToGameKeyEventAction as DownTrackballInputToGameKeyEventActionModule
export DownTrackballInputToGameKeyEventActionModule
import org/allbinary/input/motion/trackball/action/LeftTrackballInputToGameKeyEventAction as LeftTrackballInputToGameKeyEventActionModule
export LeftTrackballInputToGameKeyEventActionModule
import org/allbinary/input/motion/trackball/action/RightTrackballInputToGameKeyEventAction as RightTrackballInputToGameKeyEventActionModule
export RightTrackballInputToGameKeyEventActionModule
import org/allbinary/input/motion/trackball/action/UpTrackballInputToGameKeyEventAction as UpTrackballInputToGameKeyEventActionModule
export UpTrackballInputToGameKeyEventActionModule

var TrackballGameInputMotionEventProcessor_PROCESSORValue: TrackballGameInputMotionEventProcessor
var TrackballGameInputMotionEventProcessor_PROCESSORSet = false
var TrackballGameInputMotionEventProcessor_PROCESSORFailed = false
proc PROCESSOR*(t: typedesc[TrackballGameInputMotionEventProcessor]): TrackballGameInputMotionEventProcessor =
    if not TrackballGameInputMotionEventProcessor_PROCESSORSet:
        TrackballGameInputMotionEventProcessor_PROCESSORSet = true
        try:
            TrackballGameInputMotionEventProcessor_PROCESSORValue = newTrackballGameInputMotionEventProcessor()
        except JException:
            TrackballGameInputMotionEventProcessor_PROCESSORFailed = true
            raise
    elif TrackballGameInputMotionEventProcessor_PROCESSORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TrackballGameInputMotionEventProcessor")
    TrackballGameInputMotionEventProcessor_PROCESSORValue
proc `PROCESSOR=`*(t: typedesc[TrackballGameInputMotionEventProcessor], value: TrackballGameInputMotionEventProcessor) =
    TrackballGameInputMotionEventProcessor_PROCESSORSet = true
    TrackballGameInputMotionEventProcessor_PROCESSORValue = value


# Java field initializers run after the base initializer
proc initFieldsTrackballGameInputMotionEventProcessor(this: TrackballGameInputMotionEventProcessor) =
    this.logUtil = LogUtil.getInstance()
    this.listener = newSingleKeyPressGameKeyFromMotionGestureEventListener()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[TrackballGameInputMotionEventProcessor]): TrackballGameInputMotionEventProcessor {.discardable.} =
        return TrackballGameInputMotionEventProcessor.PROCESSOR

proc initTrackballGameInputMotionEventProcessor*(this: TrackballGameInputMotionEventProcessor) =
        initMotionEventProcessor(this)
        this.initFieldsTrackballGameInputMotionEventProcessor()
        discard

proc newTrackballGameInputMotionEventProcessor*(): TrackballGameInputMotionEventProcessor =
    result = jnewNamed(TrackballGameInputMotionEventProcessor(), "org.allbinary.android.input.motion.TrackballGameInputMotionEventProcessor")
    initTrackballGameInputMotionEventProcessor(result)

method process*(this: TrackballGameInputMotionEventProcessor, motionEvent: MotionEvent) =
        try:
            var x: float32 = motionEvent.getX()
            var y: float32 = motionEvent.getY()
            if x < 0'f32:
                this.listener.onCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction.getInstance())
                discard
            elif x > 0'f32:
                this.listener.onCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction.getInstance())
            if y < 0'f32:
                this.listener.onCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction.getInstance())
                discard
            elif y > 0'f32:
                this.listener.onCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction.getInstance())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

when defined(jStaticCheck):
    proc jStaticCheckTrackballGameInputMotionEventProcessor() {.used.} =
        discard TrackballGameInputMotionEventProcessor.getInstance()
        discard TrackballGameInputMotionEventProcessor.PROCESSOR


when defined(jClinits):
    proc jclinitTrackballGameInputMotionEventProcessor*() =
        discard TrackballGameInputMotionEventProcessor.PROCESSOR


when declared(newTrackballGameInputMotionEventProcessorHook0):
    newTrackballGameInputMotionEventProcessorHook0 = proc (): MotionEventProcessor = newTrackballGameInputMotionEventProcessor()

