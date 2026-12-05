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
    InputOutputTypeData* = ref object of JObject
        NAME*: string
        FILE*: string
        RESPONSE*: string
        DB*: string
        JSP*: string
        JSP_FRAGMENT*: string
        PHP*: string
        ASP*: string
        PL*: string
        DEFAULT*: string
        DEFAULT_FRAGMENT*: string

proc newInputOutputTypeData*(): InputOutputTypeData
proc initInputOutputTypeData*(this: InputOutputTypeData)
proc getInstance*(t: typedesc[InputOutputTypeData]): InputOutputTypeData {.discardable.}


var InputOutputTypeData_instanceValue: InputOutputTypeData
var InputOutputTypeData_instanceSet = false
proc instance*(t: typedesc[InputOutputTypeData]): InputOutputTypeData =
    if not InputOutputTypeData_instanceSet:
        InputOutputTypeData_instanceSet = true
        InputOutputTypeData_instanceValue = newInputOutputTypeData()
    InputOutputTypeData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInputOutputTypeData(this: InputOutputTypeData) =
    this.NAME = "INPUT_OUTPUT_TYPE_NAME"
    this.FILE = "INPUT_OUTPUT_TYPE_FILE"
    this.RESPONSE = "INPUT_OUTPUT_TYPE_RESPONSE"
    this.DB = "INPUT_OUTPUT_TYPE_DB"
    this.JSP = "jsp"
    this.JSP_FRAGMENT = "jspf"
    this.PHP = "php"
    this.ASP = "asp"
    this.PL = "pl"
    this.DEFAULT = this.JSP
    this.DEFAULT_FRAGMENT = this.JSP_FRAGMENT
    discard

proc getInstance*(t: typedesc[InputOutputTypeData]): InputOutputTypeData {.discardable.} =
        return InputOutputTypeData.instance

proc initInputOutputTypeData*(this: InputOutputTypeData) =
        this.initFieldsInputOutputTypeData()
        discard

proc newInputOutputTypeData*(): InputOutputTypeData =
    result = InputOutputTypeData()
    initInputOutputTypeData(result)

when defined(jStaticCheck):
    proc jStaticCheckInputOutputTypeData() {.used.} =
        discard InputOutputTypeData.getInstance()
        discard InputOutputTypeData.instance


