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
# package org.allbinary.logic.visual.transform.info.viewObject

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformInfoObjectData* = ref object of JObject
        UNCRYPTED_EXTENSION*: string
        ENCRYPTED_EXTENSION*: string

proc newTransformInfoObjectData*(): TransformInfoObjectData
proc initTransformInfoObjectData*(this: TransformInfoObjectData)
proc getInstance*(t: typedesc[TransformInfoObjectData]): TransformInfoObjectData {.discardable.}


var TransformInfoObjectData_instanceValue: TransformInfoObjectData
var TransformInfoObjectData_instanceSet = false
var TransformInfoObjectData_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectData]): TransformInfoObjectData =
    if not TransformInfoObjectData_instanceSet:
        TransformInfoObjectData_instanceSet = true
        try:
            TransformInfoObjectData_instanceValue = newTransformInfoObjectData()
        except JException:
            TransformInfoObjectData_instanceFailed = true
            raise
    elif TransformInfoObjectData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectData")
    TransformInfoObjectData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectData(this: TransformInfoObjectData) =
    this.UNCRYPTED_EXTENSION = "class"
    this.ENCRYPTED_EXTENSION = "abw"
    discard

proc getInstance*(t: typedesc[TransformInfoObjectData]): TransformInfoObjectData {.discardable.} =
        return TransformInfoObjectData.instance

proc initTransformInfoObjectData*(this: TransformInfoObjectData) =
        this.initFieldsTransformInfoObjectData()
        discard

proc newTransformInfoObjectData*(): TransformInfoObjectData =
    result = jnewNamed(TransformInfoObjectData(), "org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData")
    initTransformInfoObjectData(result)

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectData() {.used.} =
        discard TransformInfoObjectData.getInstance()
        discard TransformInfoObjectData.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectData*() =
        discard TransformInfoObjectData.instance


