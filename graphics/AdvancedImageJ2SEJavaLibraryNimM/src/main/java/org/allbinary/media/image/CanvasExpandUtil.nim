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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessedVisitor as ImageProcessedVisitorModule
export ImageProcessedVisitorModule

type
    CanvasExpandUtil* = ref object of JObject
        logUtil*: LogUtil
        stringUtil*: StringUtil

proc newCanvasExpandUtil*(): CanvasExpandUtil
proc getInstance*(t: typedesc[CanvasExpandUtil]): CanvasExpandUtil {.discardable.}
method process*(this: CanvasExpandUtil, imageProcessorInput: ImageProcessorInput, increaseX: int32, increaseY: int32, visitor: ImageProcessedVisitor) {.base.}

import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule

var CanvasExpandUtil_instanceValue: CanvasExpandUtil
var CanvasExpandUtil_instanceSet = false
var CanvasExpandUtil_instanceFailed = false
proc instance*(t: typedesc[CanvasExpandUtil]): CanvasExpandUtil =
    if not CanvasExpandUtil_instanceSet:
        CanvasExpandUtil_instanceSet = true
        try:
            CanvasExpandUtil_instanceValue = newCanvasExpandUtil()
        except JException:
            CanvasExpandUtil_instanceFailed = true
            raise
    elif CanvasExpandUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasExpandUtil")
    CanvasExpandUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCanvasExpandUtil(this: CanvasExpandUtil) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    discard

proc initCanvasExpandUtil*(this: CanvasExpandUtil) =
    this.initFieldsCanvasExpandUtil()

proc newCanvasExpandUtil*(): CanvasExpandUtil =
    result = jnewNamed(CanvasExpandUtil(), "org.allbinary.media.image.CanvasExpandUtil")
    initCanvasExpandUtil(result)

proc getInstance*(t: typedesc[CanvasExpandUtil]): CanvasExpandUtil {.discardable.} =
        return CanvasExpandUtil.instance

method process*(this: CanvasExpandUtil, imageProcessorInput: ImageProcessorInput, increaseX: int32, increaseY: int32, visitor: ImageProcessedVisitor) {.base.} =
        let imageUtil: ImageUtil = ImageUtil.getInstance()
        let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
        let subBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](bufferedImageArray.length, default(BufferedImage))
        let size: int32 = bufferedImageArray.length
        var bufferedImage: BufferedImage = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                subBufferedImageArray[index] = imageUtil.createBufferedImage(bufferedImage, bufferedImage.getWidth() +% increaseX, bufferedImage.getHeight() +% increaseY, false)
                visitor.visit(subBufferedImageArray[index], this.stringUtil.EMPTY_STRING, index)

when defined(jStaticCheck):
    proc jStaticCheckCanvasExpandUtil() {.used.} =
        discard CanvasExpandUtil.getInstance()
        discard CanvasExpandUtil.instance


when defined(jClinits):
    proc jclinitCanvasExpandUtil*() =
        discard CanvasExpandUtil.instance


