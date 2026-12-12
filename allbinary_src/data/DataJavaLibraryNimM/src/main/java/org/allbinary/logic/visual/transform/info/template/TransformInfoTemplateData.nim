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
# package org.allbinary.logic.visual.transform.info.template

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfoTemplateData* = ref object of JObject
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newTransformInfoTemplateData*(): TransformInfoTemplateData
proc initTransformInfoTemplateData*(this: TransformInfoTemplateData)
proc getInstance*(t: typedesc[TransformInfoTemplateData]): TransformInfoTemplateData {.discardable.}


var TransformInfoTemplateData_instanceValue: TransformInfoTemplateData
var TransformInfoTemplateData_instanceSet = false
var TransformInfoTemplateData_instanceFailed = false
proc instance*(t: typedesc[TransformInfoTemplateData]): TransformInfoTemplateData =
    if not TransformInfoTemplateData_instanceSet:
        TransformInfoTemplateData_instanceSet = true
        try:
            TransformInfoTemplateData_instanceValue = newTransformInfoTemplateData()
        except JException:
            TransformInfoTemplateData_instanceFailed = true
            raise
    elif TransformInfoTemplateData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoTemplateData")
    TransformInfoTemplateData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoTemplateData(this: TransformInfoTemplateData) =
    this.UNCRYPTED_EXTENSION = "xsl"
    this.ENCRYPTED_EXTENSION = "abv"
    discard

proc getInstance*(t: typedesc[TransformInfoTemplateData]): TransformInfoTemplateData {.discardable.} =
        return TransformInfoTemplateData.instance

proc initTransformInfoTemplateData*(this: TransformInfoTemplateData) =
        this.initFieldsTransformInfoTemplateData()
        discard

proc newTransformInfoTemplateData*(): TransformInfoTemplateData =
    result = jnewNamed(TransformInfoTemplateData(), "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData")
    initTransformInfoTemplateData(result)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoTemplateData() {.used.} =
        discard TransformInfoTemplateData.getInstance()
        discard TransformInfoTemplateData.instance


when defined(jClinits):
    proc jclinitTransformInfoTemplateData*() =
        discard TransformInfoTemplateData.instance


