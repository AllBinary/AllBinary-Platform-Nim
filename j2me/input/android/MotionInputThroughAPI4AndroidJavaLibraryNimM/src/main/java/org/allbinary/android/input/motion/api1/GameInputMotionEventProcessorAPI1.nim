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
# package org.allbinary.android.input.motion.api1

{.warning[UnusedImport]: off.}
import allbinary_java
import android/view/MotionEvent as MotionEventModule
export MotionEventModule
import org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor as BaseGameInputMotionEventProcessorModule
export BaseGameInputMotionEventProcessorModule
import org/allbinary/input/motion/MotionRecognizer as MotionRecognizerModule
export MotionRecognizerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    GameInputMotionEventProcessorAPI1* = ref object of BaseGameInputMotionEventProcessor
        logUtil*: LogUtil
        motionRecognizer*: MotionRecognizer

proc newGameInputMotionEventProcessorAPI1*(): GameInputMotionEventProcessorAPI1
proc initGameInputMotionEventProcessorAPI1*(this: GameInputMotionEventProcessorAPI1)
proc getInstance*(t: typedesc[GameInputMotionEventProcessorAPI1]): GameInputMotionEventProcessorAPI1 {.discardable.}
method process*(this: GameInputMotionEventProcessorAPI1, motionEvent: MotionEvent)

import org/allbinary/input/motion/AllMotionRecognizer as AllMotionRecognizerModule
export AllMotionRecognizerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var GameInputMotionEventProcessorAPI1_instanceValue: JObject
var GameInputMotionEventProcessorAPI1_instanceSet = false
var GameInputMotionEventProcessorAPI1_instanceFailed = false
proc instance*(t: typedesc[GameInputMotionEventProcessorAPI1]): JObject =
    if not GameInputMotionEventProcessorAPI1_instanceSet:
        GameInputMotionEventProcessorAPI1_instanceSet = true
        try:
            GameInputMotionEventProcessorAPI1_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            GameInputMotionEventProcessorAPI1_instanceFailed = true
            raise
    elif GameInputMotionEventProcessorAPI1_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameInputMotionEventProcessorAPI1")
    GameInputMotionEventProcessorAPI1_instanceValue
proc `instance=`*(t: typedesc[GameInputMotionEventProcessorAPI1], value: JObject) =
    GameInputMotionEventProcessorAPI1_instanceSet = true
    GameInputMotionEventProcessorAPI1_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsGameInputMotionEventProcessorAPI1(this: GameInputMotionEventProcessorAPI1) =
    this.logUtil = LogUtil.getInstance()
    this.motionRecognizer = newAllMotionRecognizer()
    discard

proc getInstance*(t: typedesc[GameInputMotionEventProcessorAPI1]): GameInputMotionEventProcessorAPI1 {.discardable.} =
        if GameInputMotionEventProcessorAPI1.instance == NullUtil.getInstance().NULL_OBJECT:
            GameInputMotionEventProcessorAPI1.instance = newGameInputMotionEventProcessorAPI1()
        return GameInputMotionEventProcessorAPI1(JObject(GameInputMotionEventProcessorAPI1.instance))

proc initGameInputMotionEventProcessorAPI1*(this: GameInputMotionEventProcessorAPI1) =
        initBaseGameInputMotionEventProcessor(this)
        this.initFieldsGameInputMotionEventProcessorAPI1()
        discard

proc newGameInputMotionEventProcessorAPI1*(): GameInputMotionEventProcessorAPI1 =
    result = jnewNamed(GameInputMotionEventProcessorAPI1(), "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1")
    initGameInputMotionEventProcessorAPI1(result)

method process*(this: GameInputMotionEventProcessorAPI1, motionEvent: MotionEvent) =
        try:
            var x: int32 = int32(motionEvent.getX())
            var y: int32 = int32(motionEvent.getY())
            var action: int32 = motionEvent.getAction()
            if action == MotionEvent.ACTION_DOWN:
                this.motionRecognizer.processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0)
                discard
            elif action == MotionEvent.ACTION_UP or action == MotionEvent.ACTION_CANCEL:
                this.motionRecognizer.processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0)
                discard
            elif action == MotionEvent.ACTION_MOVE:
                this.motionRecognizer.processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionEventProcessorAPI1() {.used.} =
        discard GameInputMotionEventProcessorAPI1.getInstance()
        discard GameInputMotionEventProcessorAPI1.instance


when defined(jClinits):
    proc jclinitGameInputMotionEventProcessorAPI1*() =
        discard GameInputMotionEventProcessorAPI1.instance


when declared(newGameInputMotionEventProcessorAPI1Hook0):
    newGameInputMotionEventProcessorAPI1Hook0 = proc (): BaseGameInputMotionEventProcessor = newGameInputMotionEventProcessorAPI1()

