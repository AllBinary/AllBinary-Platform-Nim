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
# package org.allbinary.android.input.motion.api5

{.warning[UnusedImport]: off.}
import allbinary_java
import android/view/MotionEvent as MotionEventModule
export MotionEventModule
import org/allbinary/android/input/motion/BaseGameInputMotionEventProcessor as BaseGameInputMotionEventProcessorModule
export BaseGameInputMotionEventProcessorModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/input/motion/MotionRecognizer as MotionRecognizerModule
export MotionRecognizerModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    GameInputMotionEventProcessorAPI5* = ref object of BaseGameInputMotionEventProcessor
        logUtil*: LogUtil
        displayInfo*: DisplayInfoSingleton
        motionRecognizerArray*: JArray[MotionRecognizer]
        TOTAL_MINUS_ONE*: int32

proc newGameInputMotionEventProcessorAPI5*(): GameInputMotionEventProcessorAPI5
proc initGameInputMotionEventProcessorAPI5*(this: GameInputMotionEventProcessorAPI5)
proc getInstance*(t: typedesc[GameInputMotionEventProcessorAPI5]): GameInputMotionEventProcessorAPI5 {.discardable.}
method isValid*(this: GameInputMotionEventProcessorAPI5, pointerId: int32): bool {.base, discardable.}
method process*(this: GameInputMotionEventProcessorAPI5, motionEvent: MotionEvent)

import org/allbinary/graphics/displayable/ScalableListener as ScalableListenerModule
export ScalableListenerModule
import org/allbinary/input/motion/AllMotionRecognizer as AllMotionRecognizerModule
export AllMotionRecognizerModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/android/input/motion/api5/GameInputMotionInfoAPI5 as GameInputMotionInfoAPI5Module
export GameInputMotionInfoAPI5Module

var GameInputMotionEventProcessorAPI5_instanceValue: JObject
var GameInputMotionEventProcessorAPI5_instanceSet = false
var GameInputMotionEventProcessorAPI5_instanceFailed = false
proc instance*(t: typedesc[GameInputMotionEventProcessorAPI5]): JObject =
    if not GameInputMotionEventProcessorAPI5_instanceSet:
        GameInputMotionEventProcessorAPI5_instanceSet = true
        try:
            GameInputMotionEventProcessorAPI5_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            GameInputMotionEventProcessorAPI5_instanceFailed = true
            raise
    elif GameInputMotionEventProcessorAPI5_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GameInputMotionEventProcessorAPI5")
    GameInputMotionEventProcessorAPI5_instanceValue
proc `instance=`*(t: typedesc[GameInputMotionEventProcessorAPI5], value: JObject) =
    GameInputMotionEventProcessorAPI5_instanceSet = true
    GameInputMotionEventProcessorAPI5_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsGameInputMotionEventProcessorAPI5(this: GameInputMotionEventProcessorAPI5) =
    this.logUtil = LogUtil.getInstance()
    this.displayInfo = DisplayInfoSingleton.getInstance()
    
    
    discard

proc getInstance*(t: typedesc[GameInputMotionEventProcessorAPI5]): GameInputMotionEventProcessorAPI5 {.discardable.} =
        if GameInputMotionEventProcessorAPI5.instance == NullUtil.getInstance().NULL_OBJECT:
            GameInputMotionEventProcessorAPI5.instance = newGameInputMotionEventProcessorAPI5()
        return GameInputMotionEventProcessorAPI5(JObject(GameInputMotionEventProcessorAPI5.instance))

proc initGameInputMotionEventProcessorAPI5*(this: GameInputMotionEventProcessorAPI5) =
        initBaseGameInputMotionEventProcessor(this)
        this.initFieldsGameInputMotionEventProcessorAPI5()
        let size: int32 = GameInputMotionInfoAPI5.getInstance().MAX_POINTERS
        this.motionRecognizerArray = cast[JArray[MotionRecognizer]](newJArray[AllMotionRecognizer](size, default(AllMotionRecognizer)))
        this.TOTAL_MINUS_ONE = size
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.motionRecognizerArray[index] = newAllMotionRecognizer()

proc newGameInputMotionEventProcessorAPI5*(): GameInputMotionEventProcessorAPI5 =
    result = jnewNamed(GameInputMotionEventProcessorAPI5(), "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5")
    initGameInputMotionEventProcessorAPI5(result)

method isValid*(this: GameInputMotionEventProcessorAPI5, pointerId: int32): bool {.base, discardable.} =
        if pointerId > this.TOTAL_MINUS_ONE:
            var message: string = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil.log(jstr(message) & jstr(pointerId), this)
            return false
        else:
            return true

method process*(this: GameInputMotionEventProcessorAPI5, motionEvent: MotionEvent) =
        try:
            let action: int32 = motionEvent.getAction()
            var total: int32 = this.motionRecognizerArray.length
            if total > motionEvent.getPointerCount():
                total = motionEvent.getPointerCount()
                discard
            else:
                var message: string = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil.log(jstr(message) & jstr(motionEvent.getPointerCount()), this)
            let totalMinusOne: int32 = total -% 1
            if action == MotionEvent.ACTION_DOWN:
                block:
                    var pointerIndex: int32 = totalMinusOne
                    while pointerIndex >= 0:
                        defer: pointerIndex = pointerIndex -% 1
                        let pointerId: int32 = motionEvent.getPointerId(pointerIndex)
                        if this.isValid(pointerId):
                            let scalableListener: ScalableListener = this.displayInfo.getScalableListener()
                            let x: int32 = int32((float32((motionEvent.getX(pointerIndex) -% this.displayInfo.getLeft())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            let y: int32 = int32((float32((motionEvent.getY(pointerIndex) -% this.displayInfo.getTop())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            this.motionRecognizerArray[pointerId].processStartMotionEvent(x, y, motionEvent.getDeviceId(), 0)
            elif action == MotionEvent.ACTION_UP or action == MotionEvent.ACTION_CANCEL:
                block:
                    var pointerIndex: int32 = totalMinusOne
                    while pointerIndex >= 0:
                        defer: pointerIndex = pointerIndex -% 1
                        let pointerId: int32 = motionEvent.getPointerId(pointerIndex)
                        if this.isValid(pointerId):
                            let scalableListener: ScalableListener = this.displayInfo.getScalableListener()
                            let x: int32 = int32((float32((motionEvent.getX(pointerIndex) -% this.displayInfo.getLeft())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            let y: int32 = int32((float32((motionEvent.getY(pointerIndex) -% this.displayInfo.getTop())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            this.motionRecognizerArray[pointerId].processEndMotionEvent(x, y, motionEvent.getDeviceId(), 0)
            elif action == MotionEvent.ACTION_MOVE:
                block:
                    var pointerIndex: int32 = totalMinusOne
                    while pointerIndex >= 0:
                        defer: pointerIndex = pointerIndex -% 1
                        let pointerId: int32 = motionEvent.getPointerId(pointerIndex)
                        if this.isValid(pointerId):
                            let scalableListener: ScalableListener = this.displayInfo.getScalableListener()
                            let x: int32 = int32((float32((motionEvent.getX(pointerIndex) -% this.displayInfo.getLeft())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            let y: int32 = int32((float32((motionEvent.getY(pointerIndex) -% this.displayInfo.getTop())) / scalableListener.getRatio(this.displayInfo.getRatio())))
                            this.motionRecognizerArray[pointerId].processDraggedMotionEvent(x, y, motionEvent.getDeviceId(), 0)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)

when defined(jStaticCheck):
    proc jStaticCheckGameInputMotionEventProcessorAPI5() {.used.} =
        discard GameInputMotionEventProcessorAPI5.getInstance()
        discard GameInputMotionEventProcessorAPI5.instance


when defined(jClinits):
    proc jclinitGameInputMotionEventProcessorAPI5*() =
        discard GameInputMotionEventProcessorAPI5.instance


when declared(newGameInputMotionEventProcessorAPI5Hook0):
    newGameInputMotionEventProcessorAPI5Hook0 = proc (): BaseGameInputMotionEventProcessor = newGameInputMotionEventProcessorAPI5()

