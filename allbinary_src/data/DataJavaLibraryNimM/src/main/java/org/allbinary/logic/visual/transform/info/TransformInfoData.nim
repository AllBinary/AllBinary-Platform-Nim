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
    TransformInfoData* = ref object of JObject
        PARENT*: string
        MAPPED*: string
        NAME*: string
        DESCRIPTION*: string
        CATEGORY*: string
        OBJECTFILENAME*: string
        OBJECT*: string
        OBJECTCONFIGFILENAME*: string
        OBJECTCONFIG*: string
        TEMPLATEFILENAME*: string
        TEMPLATE*: string
        DATAFILENAME*: string
        DATA*: string
        LABEL*: string
        OWNER*: string
        PARTIAL*: string

proc newTransformInfoData*(): TransformInfoData
proc initTransformInfoData*(this: TransformInfoData)
proc getInstance*(t: typedesc[TransformInfoData]): TransformInfoData {.discardable.}


var TransformInfoData_instanceValue: TransformInfoData
var TransformInfoData_instanceSet = false
var TransformInfoData_instanceFailed = false
proc instance*(t: typedesc[TransformInfoData]): TransformInfoData =
    if not TransformInfoData_instanceSet:
        TransformInfoData_instanceSet = true
        try:
            TransformInfoData_instanceValue = newTransformInfoData()
        except JException:
            TransformInfoData_instanceFailed = true
            raise
    elif TransformInfoData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoData")
    TransformInfoData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoData(this: TransformInfoData) =
    this.PARENT = "TRANSFORM_INFO_PARENT"
    this.MAPPED = "TRANSFORM_INFO_MAPPED"
    this.NAME = "TRANSFORM_INFO_NAME"
    this.DESCRIPTION = "TRANSFORM_INFO_DESCRIPTION"
    this.CATEGORY = "TRANSFORM_INFO_CATEGORY"
    this.OBJECTFILENAME = "TRANSFORM_INFO_OBJECTFILENAME"
    this.OBJECT = "TRANSFORM_INFO_OBJECT"
    this.OBJECTCONFIGFILENAME = "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
    this.OBJECTCONFIG = "TRANSFORM_INFO_OBJECTCONFIG"
    this.TEMPLATEFILENAME = "TRANSFORM_INFO_TEMPLATEFILENAME"
    this.TEMPLATE = "TRANSFORM_INFO_TEMPLATE"
    this.DATAFILENAME = "TRANSFORM_INFO_DATAFILENAME"
    this.DATA = "TRANSFORM_INFO_DATA"
    this.LABEL = "TRANSFORM_INFO_LABEL"
    this.OWNER = jstr("OWNER_") & jstr(this.NAME)
    this.PARTIAL = jstr("PARTIAL_") & jstr(this.NAME)
    discard

proc getInstance*(t: typedesc[TransformInfoData]): TransformInfoData {.discardable.} =
        return TransformInfoData.instance

proc initTransformInfoData*(this: TransformInfoData) =
        this.initFieldsTransformInfoData()
        discard

proc newTransformInfoData*(): TransformInfoData =
    result = jnewNamed(TransformInfoData(), "org.allbinary.logic.visual.transform.info.TransformInfoData")
    initTransformInfoData(result)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoData() {.used.} =
        discard TransformInfoData.getInstance()
        discard TransformInfoData.instance


when defined(jClinits):
    proc jclinitTransformInfoData*() =
        discard TransformInfoData.instance


