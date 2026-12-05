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
    OutputTypeData* = ref object of JObject
        NAME*: string

proc newOutputTypeData*(): OutputTypeData
proc initOutputTypeData*(this: OutputTypeData)
proc getInstance*(t: typedesc[OutputTypeData]): OutputTypeData {.discardable.}


var OutputTypeData_instanceValue: OutputTypeData
var OutputTypeData_instanceSet = false
proc instance*(t: typedesc[OutputTypeData]): OutputTypeData =
    if not OutputTypeData_instanceSet:
        OutputTypeData_instanceSet = true
        OutputTypeData_instanceValue = newOutputTypeData()
    OutputTypeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOutputTypeData(this: OutputTypeData) =
    this.NAME = "OUTPUT_TYPE_NAME"
    discard

proc initOutputTypeData*(this: OutputTypeData) =
        this.initFieldsOutputTypeData()
        discard

proc newOutputTypeData*(): OutputTypeData =
    result = OutputTypeData()
    initOutputTypeData(result)

proc getInstance*(t: typedesc[OutputTypeData]): OutputTypeData {.discardable.} =
        return OutputTypeData.instance

when defined(jStaticCheck):
    proc jStaticCheckOutputTypeData() {.used.} =
        discard OutputTypeData.getInstance()
        discard OutputTypeData.instance


