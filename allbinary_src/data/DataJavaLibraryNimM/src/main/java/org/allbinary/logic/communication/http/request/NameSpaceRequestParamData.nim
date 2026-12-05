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
proc NAME*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_NAMESet:
        NameSpaceRequestParamData_NAMESet = true
        NameSpaceRequestParamData_NAMEValue = "NAMESPACE_REQUESTDATA_NAME"
    NameSpaceRequestParamData_NAMEValue

var NameSpaceRequestParamData_VALUEValue: string
var NameSpaceRequestParamData_VALUESet = false
proc VALUE*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_VALUESet:
        NameSpaceRequestParamData_VALUESet = true
        NameSpaceRequestParamData_VALUEValue = "INPUT_VALUE"
    NameSpaceRequestParamData_VALUEValue

var NameSpaceRequestParamData_PROPERTIESValue: string
var NameSpaceRequestParamData_PROPERTIESSet = false
proc PROPERTIES*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_PROPERTIESSet:
        NameSpaceRequestParamData_PROPERTIESSet = true
        NameSpaceRequestParamData_PROPERTIESValue = "_PROPERTIES_"
    NameSpaceRequestParamData_PROPERTIESValue

var NameSpaceRequestParamData_SEPValue: string
var NameSpaceRequestParamData_SEPSet = false
proc SEP*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_SEPSet:
        NameSpaceRequestParamData_SEPSet = true
        NameSpaceRequestParamData_SEPValue = "_DOT_"
    NameSpaceRequestParamData_SEPValue

var NameSpaceRequestParamData_PROPERTIESSEPARATORValue: string
var NameSpaceRequestParamData_PROPERTIESSEPARATORSet = false
proc PROPERTIESSEPARATOR*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_PROPERTIESSEPARATORSet:
        NameSpaceRequestParamData_PROPERTIESSEPARATORSet = true
        NameSpaceRequestParamData_PROPERTIESSEPARATORValue = "_PROPDOT_"
    NameSpaceRequestParamData_PROPERTIESSEPARATORValue

var NameSpaceRequestParamData_DOCUMENTValue: string
var NameSpaceRequestParamData_DOCUMENTSet = false
proc DOCUMENT*(t: typedesc[NameSpaceRequestParamData]): string =
    if not NameSpaceRequestParamData_DOCUMENTSet:
        NameSpaceRequestParamData_DOCUMENTSet = true
        NameSpaceRequestParamData_DOCUMENTValue = "NAMESPACE_REQUESTDATA_DOCUMENT"
    NameSpaceRequestParamData_DOCUMENTValue



proc initNameSpaceRequestParamData*(this: NameSpaceRequestParamData) =
        discard
        discard

proc newNameSpaceRequestParamData*(): NameSpaceRequestParamData =
    result = NameSpaceRequestParamData()
    initNameSpaceRequestParamData(result)

