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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessedVisitor as ImageProcessedVisitorModule
export ImageProcessedVisitorModule

type
    CanvasTrimUtil* = ref object of JObject
        logUtil*: LogUtil
        stringUtil*: StringUtil

proc newCanvasTrimUtil*(): CanvasTrimUtil
proc getInstance*(t: typedesc[CanvasTrimUtil]): CanvasTrimUtil {.discardable.}
method process*(this: CanvasTrimUtil, imageProcessorInput: ImageProcessorInput, cutCanvasFromLeftReduction: int32, cutCanvasFromTopReduction: int32, cutCanvasFromRightReduction: int32, cutCanvasFromBottomReduction: int32, visitor: ImageProcessedVisitor) {.base.}


var CanvasTrimUtil_instanceValue: CanvasTrimUtil
var CanvasTrimUtil_instanceSet = false
var CanvasTrimUtil_instanceFailed = false
proc instance*(t: typedesc[CanvasTrimUtil]): CanvasTrimUtil =
    if not CanvasTrimUtil_instanceSet:
        CanvasTrimUtil_instanceSet = true
        try:
            CanvasTrimUtil_instanceValue = newCanvasTrimUtil()
        except JException:
            CanvasTrimUtil_instanceFailed = true
            raise
    elif CanvasTrimUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasTrimUtil")
    CanvasTrimUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCanvasTrimUtil(this: CanvasTrimUtil) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    discard

proc initCanvasTrimUtil*(this: CanvasTrimUtil) =
    this.initFieldsCanvasTrimUtil()

proc newCanvasTrimUtil*(): CanvasTrimUtil =
    result = jnewNamed(CanvasTrimUtil(), "org.allbinary.media.image.CanvasTrimUtil")
    initCanvasTrimUtil(result)

proc getInstance*(t: typedesc[CanvasTrimUtil]): CanvasTrimUtil {.discardable.} =
        return CanvasTrimUtil.instance

method process*(this: CanvasTrimUtil, imageProcessorInput: ImageProcessorInput, cutCanvasFromLeftReduction: int32, cutCanvasFromTopReduction: int32, cutCanvasFromRightReduction: int32, cutCanvasFromBottomReduction: int32, visitor: ImageProcessedVisitor) {.base.} =
        let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
        let subBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](bufferedImageArray.length, default(BufferedImage))
        let size: int32 = bufferedImageArray.length
        var bufferedImage: BufferedImage = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                subBufferedImageArray[index] = bufferedImage.getSubimage(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, bufferedImage.getWidth() -% cutCanvasFromLeftReduction -% cutCanvasFromRightReduction, bufferedImage.getHeight() -% cutCanvasFromTopReduction -% cutCanvasFromBottomReduction)
                visitor.visit(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index)

when defined(jStaticCheck):
    proc jStaticCheckCanvasTrimUtil() {.used.} =
        discard CanvasTrimUtil.getInstance()
        discard CanvasTrimUtil.instance


when defined(jClinits):
    proc jclinitCanvasTrimUtil*() =
        discard CanvasTrimUtil.instance


