#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/image/ImageScaleUtil as ImageScaleUtilModule
export ImageScaleUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/animation/image/ScaleBaseProcessor as ScaleBaseProcessorModule
export ScaleBaseProcessorModule

type
    ScaleProcessor* = ref object of ScaleBaseProcessor
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageScaleUtil*: ImageScaleUtil

proc newScaleProcessor*(): ScaleProcessor
proc getInstance*(t: typedesc[ScaleProcessor]): ScaleBaseProcessor {.discardable.}
method update*(this: ScaleProcessor, originalImage: Image, originalImageArray: JArray[Image], ximageToShowArray: JArray[Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32)


var ScaleProcessor_instanceCValue: ScaleProcessor
var ScaleProcessor_instanceCSet = false
proc instanceC*(t: typedesc[ScaleProcessor]): ScaleProcessor =
    if not ScaleProcessor_instanceCSet:
        ScaleProcessor_instanceCSet = true
        ScaleProcessor_instanceCValue = newScaleProcessor()
    ScaleProcessor_instanceCValue


# Java field initializers run after the base initializer
proc initFieldsScaleProcessor(this: ScaleProcessor) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.imageScaleUtil = ImageScaleUtil.getInstance()
    discard

proc initScaleProcessor*(this: ScaleProcessor) =
    initScaleBaseProcessor(this)
    this.initFieldsScaleProcessor()

proc newScaleProcessor*(): ScaleProcessor =
    result = ScaleProcessor()
    initScaleProcessor(result)

proc getInstance*(t: typedesc[ScaleProcessor]): ScaleBaseProcessor {.discardable.} =
        return ScaleProcessor.instanceC

method update*(this: ScaleProcessor, originalImage: Image, originalImageArray: JArray[Image], ximageToShowArray: JArray[Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) =
        try:
            this.imageScaleUtil.scale2(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)

when defined(jStaticCheck):
    proc jStaticCheckScaleProcessor() {.used.} =
        discard ScaleProcessor.getInstance()
        discard ScaleProcessor.instanceC


when declared(newScaleProcessorHook0):
    newScaleProcessorHook0 = proc (): ScaleBaseProcessor = newScaleProcessor()

