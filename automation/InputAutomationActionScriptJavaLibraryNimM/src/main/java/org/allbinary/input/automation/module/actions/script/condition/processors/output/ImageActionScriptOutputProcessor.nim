#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutputInterface as ImageActionScriptOutputInterfaceModule
export ImageActionScriptOutputInterfaceModule

type
    ImageActionScriptOutputProcessor* = ref object of JObject
        logUtil*: LogUtil

proc newImageActionScriptOutputProcessor*(): ImageActionScriptOutputProcessor
proc initImageActionScriptOutputProcessor*(this: ImageActionScriptOutputProcessor)
proc process*(t: typedesc[ImageActionScriptOutputProcessor], imageActionScriptOutputInterface: ImageActionScriptOutputInterface, frame: int64)

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/media/image/InputImageIOInterfaceFactory as InputImageIOInterfaceFactoryModule
export InputImageIOInterfaceFactoryModule
import org/allbinary/input/media/image/InputImageType as InputImageTypeModule
export InputImageTypeModule
import org/allbinary/media/image/io/ImageIOInterface as ImageIOInterfaceModule
export ImageIOInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageTypes as ImageTypesModule
export ImageTypesModule


# Java field initializers run after the base initializer
proc initFieldsImageActionScriptOutputProcessor(this: ImageActionScriptOutputProcessor) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initImageActionScriptOutputProcessor*(this: ImageActionScriptOutputProcessor) =
        this.initFieldsImageActionScriptOutputProcessor()
        discard

proc newImageActionScriptOutputProcessor*(): ImageActionScriptOutputProcessor =
    result = jnewNamed(ImageActionScriptOutputProcessor(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor")
    initImageActionScriptOutputProcessor(result)

proc process*(t: typedesc[ImageActionScriptOutputProcessor], imageActionScriptOutputInterface: ImageActionScriptOutputInterface, frame: int64) =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        logUtil.putF(jstr("Start - Processing at: ") & jstr(imageActionScriptOutputInterface.toString()), "ImageActionScriptOutputProcessor", commonStrings.PROCESS)
        let imageTypes: ImageTypes = imageActionScriptOutputInterface.getImageTypes()
        let vector: BasicArrayList = imageTypes.getVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var imageType: InputImageType = InputImageType(JObject(vector.get(index)))
                var imageIOInterface: ImageIOInterface = InputImageIOInterfaceFactory.getInstance(imageType)
                imageIOInterface.save(frame)

when defined(jStaticCheck):
    proc jStaticCheckImageActionScriptOutputProcessor() {.used.} =
        ImageActionScriptOutputProcessor.process(default(ImageActionScriptOutputInterface), default(int64))


