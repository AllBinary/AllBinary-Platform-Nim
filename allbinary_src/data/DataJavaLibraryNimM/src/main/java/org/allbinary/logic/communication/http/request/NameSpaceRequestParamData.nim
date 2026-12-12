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
# package org.allbinary.logic.communication.http.request

{.warning[UnusedImport]: off.}
import allbinary_java

type
    NameSpaceRequestParamData* = ref object of JObject

proc newNameSpaceRequestParamData*(): NameSpaceRequestParamData
proc initNameSpaceRequestParamData*(this: NameSpaceRequestParamData)

var NameSpaceRequestParamData_NAMEValue: string
var NameSpaceRequestParamData_NAMESet = false
var NameSpaceRequestParamData_NAMEFailed = false
proc NAME*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_NAMESet:
        NameSpaceRequestParamData_NAMESet = true
        try:
            NameSpaceRequestParamData_NAMEValue = "NAMESPACE_REQUESTDATA_NAME"
        except JException:
            NameSpaceRequestParamData_NAMEFailed = true
            raise
    elif NameSpaceRequestParamData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_NAMEValue

var NameSpaceRequestParamData_VALUEValue: string
var NameSpaceRequestParamData_VALUESet = false
var NameSpaceRequestParamData_VALUEFailed = false
proc VALUE*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_VALUESet:
        NameSpaceRequestParamData_VALUESet = true
        try:
            NameSpaceRequestParamData_VALUEValue = "INPUT_VALUE"
        except JException:
            NameSpaceRequestParamData_VALUEFailed = true
            raise
    elif NameSpaceRequestParamData_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_VALUEValue

var NameSpaceRequestParamData_PROPERTIESValue: string
var NameSpaceRequestParamData_PROPERTIESSet = false
var NameSpaceRequestParamData_PROPERTIESFailed = false
proc PROPERTIES*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_PROPERTIESSet:
        NameSpaceRequestParamData_PROPERTIESSet = true
        try:
            NameSpaceRequestParamData_PROPERTIESValue = "_PROPERTIES_"
        except JException:
            NameSpaceRequestParamData_PROPERTIESFailed = true
            raise
    elif NameSpaceRequestParamData_PROPERTIESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_PROPERTIESValue

var NameSpaceRequestParamData_SEPValue: string
var NameSpaceRequestParamData_SEPSet = false
var NameSpaceRequestParamData_SEPFailed = false
proc SEP*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_SEPSet:
        NameSpaceRequestParamData_SEPSet = true
        try:
            NameSpaceRequestParamData_SEPValue = "_DOT_"
        except JException:
            NameSpaceRequestParamData_SEPFailed = true
            raise
    elif NameSpaceRequestParamData_SEPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_SEPValue

var NameSpaceRequestParamData_PROPERTIESSEPARATORValue: string
var NameSpaceRequestParamData_PROPERTIESSEPARATORSet = false
var NameSpaceRequestParamData_PROPERTIESSEPARATORFailed = false
proc PROPERTIESSEPARATOR*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_PROPERTIESSEPARATORSet:
        NameSpaceRequestParamData_PROPERTIESSEPARATORSet = true
        try:
            NameSpaceRequestParamData_PROPERTIESSEPARATORValue = "_PROPDOT_"
        except JException:
            NameSpaceRequestParamData_PROPERTIESSEPARATORFailed = true
            raise
    elif NameSpaceRequestParamData_PROPERTIESSEPARATORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_PROPERTIESSEPARATORValue

var NameSpaceRequestParamData_DOCUMENTValue: string
var NameSpaceRequestParamData_DOCUMENTSet = false
var NameSpaceRequestParamData_DOCUMENTFailed = false
proc DOCUMENT*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_DOCUMENTSet:
        NameSpaceRequestParamData_DOCUMENTSet = true
        try:
            NameSpaceRequestParamData_DOCUMENTValue = "NAMESPACE_REQUESTDATA_DOCUMENT"
        except JException:
            NameSpaceRequestParamData_DOCUMENTFailed = true
            raise
    elif NameSpaceRequestParamData_DOCUMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NameSpaceRequestParamData")
    NameSpaceRequestParamData_DOCUMENTValue



proc initNameSpaceRequestParamData*(this: NameSpaceRequestParamData) =
        discard
        discard

proc newNameSpaceRequestParamData*(): NameSpaceRequestParamData =
    result = jnewNamed(NameSpaceRequestParamData(), "org.allbinary.logic.communication.http.request.NameSpaceRequestParamData")
    initNameSpaceRequestParamData(result)

