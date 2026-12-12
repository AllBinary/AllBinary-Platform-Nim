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
# package org.allbinary.logic.java.number

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule

type
    LongData* = ref object of JObject

proc newLongData*(): LongData
proc initLongData*(this: LongData)


var LongData_MAX_LONG_LENGTHValue: int32
var LongData_MAX_LONG_LENGTHSet = false
var LongData_MAX_LONG_LENGTHFailed = false
proc MAX_LONG_LENGTH*(t: typedesc[LongData]): int32 =
    if not LongData_MAX_LONG_LENGTHSet:
        LongData_MAX_LONG_LENGTHSet = true
        try:
            LongData_MAX_LONG_LENGTHValue = jLength(Long.MAX_VALUE.toString())
        except JException:
            LongData_MAX_LONG_LENGTHFailed = true
            raise
    elif LongData_MAX_LONG_LENGTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LongData")
    LongData_MAX_LONG_LENGTHValue
proc `MAX_LONG_LENGTH=`*(t: typedesc[LongData], value: int32) =
    LongData_MAX_LONG_LENGTHSet = true
    LongData_MAX_LONG_LENGTHValue = value


proc initLongData*(this: LongData) =
        discard
        discard

proc newLongData*(): LongData =
    result = jnewNamed(LongData(), "org.allbinary.logic.java.number.LongData")
    initLongData(result)

when defined(jStaticCheck):
    proc jStaticCheckLongData() {.used.} =
        discard LongData.MAX_LONG_LENGTH


when defined(jClinits):
    proc jclinitLongData*() =
        discard LongData.MAX_LONG_LENGTH


