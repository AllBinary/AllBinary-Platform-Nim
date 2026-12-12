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
# package org.allbinary.logic.visual.transform.info.data

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfoDataData* = ref object of JObject
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newTransformInfoDataData*(): TransformInfoDataData
proc initTransformInfoDataData*(this: TransformInfoDataData)
proc getInstance*(t: typedesc[TransformInfoDataData]): TransformInfoDataData {.discardable.}

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var TransformInfoDataData_instanceValue: TransformInfoDataData
var TransformInfoDataData_instanceSet = false
var TransformInfoDataData_instanceFailed = false
proc instance*(t: typedesc[TransformInfoDataData]): TransformInfoDataData =
    if not TransformInfoDataData_instanceSet:
        TransformInfoDataData_instanceSet = true
        try:
            TransformInfoDataData_instanceValue = newTransformInfoDataData()
        except JException:
            TransformInfoDataData_instanceFailed = true
            raise
    elif TransformInfoDataData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoDataData")
    TransformInfoDataData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoDataData(this: TransformInfoDataData) =
    this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
    this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    discard

proc getInstance*(t: typedesc[TransformInfoDataData]): TransformInfoDataData {.discardable.} =
        return TransformInfoDataData.instance

proc initTransformInfoDataData*(this: TransformInfoDataData) =
        this.initFieldsTransformInfoDataData()
        discard

proc newTransformInfoDataData*(): TransformInfoDataData =
    result = jnewNamed(TransformInfoDataData(), "org.allbinary.logic.visual.transform.info.data.TransformInfoDataData")
    initTransformInfoDataData(result)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoDataData() {.used.} =
        discard TransformInfoDataData.getInstance()
        discard TransformInfoDataData.instance


when defined(jClinits):
    proc jclinitTransformInfoDataData*() =
        discard TransformInfoDataData.instance


