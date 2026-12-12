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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule
import org/allbinary/media/image/ImageProcessedVisitor as ImageProcessedVisitorModule
export ImageProcessedVisitorModule

type
    ImageArrayRotationUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        TOTAL_ANGLE*: string

proc newImageArrayRotationUtil*(): ImageArrayRotationUtil
proc getInstance*(t: typedesc[ImageArrayRotationUtil]): ImageArrayRotationUtil {.discardable.}
method process*(this: ImageArrayRotationUtil, imageProcessorInput: ImageProcessorInput, input: string, visitor: ImageProcessedVisitor) {.base.}

import org/allbinary/media/image/ImageJ2SERotationUtil as ImageJ2SERotationUtilModule
export ImageJ2SERotationUtilModule

var ImageArrayRotationUtil_instanceValue: ImageArrayRotationUtil
var ImageArrayRotationUtil_instanceSet = false
var ImageArrayRotationUtil_instanceFailed = false
proc instance*(t: typedesc[ImageArrayRotationUtil]): ImageArrayRotationUtil =
    if not ImageArrayRotationUtil_instanceSet:
        ImageArrayRotationUtil_instanceSet = true
        try:
            ImageArrayRotationUtil_instanceValue = newImageArrayRotationUtil()
        except JException:
            ImageArrayRotationUtil_instanceFailed = true
            raise
    elif ImageArrayRotationUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageArrayRotationUtil")
    ImageArrayRotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageArrayRotationUtil(this: ImageArrayRotationUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.TOTAL_ANGLE = "totalAngle: "
    discard

proc initImageArrayRotationUtil*(this: ImageArrayRotationUtil) =
    this.initFieldsImageArrayRotationUtil()

proc newImageArrayRotationUtil*(): ImageArrayRotationUtil =
    result = jnewNamed(ImageArrayRotationUtil(), "org.allbinary.media.image.ImageArrayRotationUtil")
    initImageArrayRotationUtil(result)

proc getInstance*(t: typedesc[ImageArrayRotationUtil]): ImageArrayRotationUtil {.discardable.} =
        return ImageArrayRotationUtil.instance

method process*(this: ImageArrayRotationUtil, imageProcessorInput: ImageProcessorInput, input: string, visitor: ImageProcessedVisitor) {.base.} =
        var totalAngle: int32 = 0
        if input == this.commonStrings.UP:
            totalAngle = jValueOfInt(-90)
            discard
        elif input == this.commonStrings.DOWN:
            totalAngle = jValueOfInt(90)
            discard
        else:
            totalAngle = jValueOfInt(input)
        var generatedBufferedImage: BufferedImage = nil
        let bufferedImageArray: JArray[BufferedImage] = imageProcessorInput.getBufferedImageArray()
        block:
            var index: int32 = 0
            while index < bufferedImageArray.length:
                defer: index = index +% 1
                this.logUtil.putF(jstr(this.TOTAL_ANGLE) & jstr(totalAngle), this, this.commonStrings.RUN)
                generatedBufferedImage = ImageJ2SERotationUtil.getInstance().getRotatedImage(bufferedImageArray[index], totalAngle.intValue())
                visitor.visit(generatedBufferedImage, input, index)

when defined(jStaticCheck):
    proc jStaticCheckImageArrayRotationUtil() {.used.} =
        discard ImageArrayRotationUtil.getInstance()
        discard ImageArrayRotationUtil.instance


when defined(jClinits):
    proc jclinitImageArrayRotationUtil*() =
        discard ImageArrayRotationUtil.instance


