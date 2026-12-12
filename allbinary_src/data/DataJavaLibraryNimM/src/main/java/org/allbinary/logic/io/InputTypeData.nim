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
# package org.allbinary.logic.io

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InputTypeData* = ref object of JObject
        NAME*: string

proc newInputTypeData*(): InputTypeData
proc initInputTypeData*(this: InputTypeData)
proc getInstance*(t: typedesc[InputTypeData]): InputTypeData {.discardable.}


var InputTypeData_instanceValue: InputTypeData
var InputTypeData_instanceSet = false
var InputTypeData_instanceFailed = false
proc instance*(t: typedesc[InputTypeData]): InputTypeData =
    if not InputTypeData_instanceSet:
        InputTypeData_instanceSet = true
        try:
            InputTypeData_instanceValue = newInputTypeData()
        except JException:
            InputTypeData_instanceFailed = true
            raise
    elif InputTypeData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputTypeData")
    InputTypeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInputTypeData(this: InputTypeData) =
    this.NAME = "INPUT_TYPE_NAME"
    discard

proc getInstance*(t: typedesc[InputTypeData]): InputTypeData {.discardable.} =
        return InputTypeData.instance

proc initInputTypeData*(this: InputTypeData) =
        this.initFieldsInputTypeData()
        discard

proc newInputTypeData*(): InputTypeData =
    result = jnewNamed(InputTypeData(), "org.allbinary.logic.io.InputTypeData")
    initInputTypeData(result)

when defined(jStaticCheck):
    proc jStaticCheckInputTypeData() {.used.} =
        discard InputTypeData.getInstance()
        discard InputTypeData.instance


when defined(jClinits):
    proc jclinitInputTypeData*() =
        discard InputTypeData.instance


