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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfoObjectConfigData* = ref object of JObject
        NAME*: string
        VARKEY*: string
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newTransformInfoObjectConfigData*(): TransformInfoObjectConfigData
proc initTransformInfoObjectConfigData*(this: TransformInfoObjectConfigData)
proc getInstance*(t: typedesc[TransformInfoObjectConfigData]): TransformInfoObjectConfigData {.discardable.}

import org/allbinary/logic/io/file/CommonDataFileStrings as CommonDataFileStringsModule
export CommonDataFileStringsModule

var TransformInfoObjectConfigData_instanceValue: TransformInfoObjectConfigData
var TransformInfoObjectConfigData_instanceSet = false
var TransformInfoObjectConfigData_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectConfigData]): TransformInfoObjectConfigData =
    if not TransformInfoObjectConfigData_instanceSet:
        TransformInfoObjectConfigData_instanceSet = true
        try:
            TransformInfoObjectConfigData_instanceValue = newTransformInfoObjectConfigData()
        except JException:
            TransformInfoObjectConfigData_instanceFailed = true
            raise
    elif TransformInfoObjectConfigData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectConfigData")
    TransformInfoObjectConfigData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigData(this: TransformInfoObjectConfigData) =
    this.NAME = "OBJECTCONFIG_NAME"
    this.VARKEY = "$"
    this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
    this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    discard

proc getInstance*(t: typedesc[TransformInfoObjectConfigData]): TransformInfoObjectConfigData {.discardable.} =
        return TransformInfoObjectConfigData.instance

proc initTransformInfoObjectConfigData*(this: TransformInfoObjectConfigData) =
        this.initFieldsTransformInfoObjectConfigData()
        discard

proc newTransformInfoObjectConfigData*(): TransformInfoObjectConfigData =
    result = jnewNamed(TransformInfoObjectConfigData(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData")
    initTransformInfoObjectConfigData(result)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectConfigData() {.used.} =
        discard TransformInfoObjectConfigData.getInstance()
        discard TransformInfoObjectConfigData.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectConfigData*() =
        discard TransformInfoObjectConfigData.instance


