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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfosData* = ref object of JObject
        NAME*: string
        GROUP*: string
        ALL*: string
        PREVIEW*: string
        SMALL_PREVIEW*: string

proc newTransformInfosData*(): TransformInfosData
proc initTransformInfosData*(this: TransformInfosData)
proc getInstance*(t: typedesc[TransformInfosData]): TransformInfosData {.discardable.}


var TransformInfosData_instanceValue: TransformInfosData
var TransformInfosData_instanceSet = false
var TransformInfosData_instanceFailed = false
proc instance*(t: typedesc[TransformInfosData]): TransformInfosData =
    if not TransformInfosData_instanceSet:
        TransformInfosData_instanceSet = true
        try:
            TransformInfosData_instanceValue = newTransformInfosData()
        except JException:
            TransformInfosData_instanceFailed = true
            raise
    elif TransformInfosData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfosData")
    TransformInfosData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfosData(this: TransformInfosData) =
    this.NAME = "TRANSFORM_INFOS_NAME"
    this.GROUP = "TRANSFORM_INFOS_GROUP"
    this.ALL = "TRANSFORM_INFOS_ALL"
    this.PREVIEW = "TRANSFORM_INFOS_PREVIEW"
    this.SMALL_PREVIEW = "TRANSFORM_INFOS_SMALL_PREVIEW"
    discard

proc initTransformInfosData*(this: TransformInfosData) =
        this.initFieldsTransformInfosData()
        discard

proc newTransformInfosData*(): TransformInfosData =
    result = jnewNamed(TransformInfosData(), "org.allbinary.logic.visual.transform.info.TransformInfosData")
    initTransformInfosData(result)

proc getInstance*(t: typedesc[TransformInfosData]): TransformInfosData {.discardable.} =
        return TransformInfosData.instance

when defined(jStaticCheck):
    proc jStaticCheckTransformInfosData() {.used.} =
        discard TransformInfosData.getInstance()
        discard TransformInfosData.instance


when defined(jClinits):
    proc jclinitTransformInfosData*() =
        discard TransformInfosData.instance


