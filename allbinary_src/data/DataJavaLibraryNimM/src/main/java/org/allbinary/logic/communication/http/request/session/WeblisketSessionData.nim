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
# package org.allbinary.logic.communication.http.request.session

{.warning[UnusedImport]: off.}
import allbinary_java

type
    WeblisketSessionData* = ref object of JObject

proc newWeblisketSessionData*(): WeblisketSessionData
proc initWeblisketSessionData*(this: WeblisketSessionData)

var WeblisketSessionData_INVALIDATESESSIONValue: string
var WeblisketSessionData_INVALIDATESESSIONSet = false
proc INVALIDATESESSION*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_INVALIDATESESSIONSet:
        WeblisketSessionData_INVALIDATESESSIONSet = true
        WeblisketSessionData_INVALIDATESESSIONValue = "SESSION_INVALIDATE_SESSION"
    WeblisketSessionData_INVALIDATESESSIONValue

var WeblisketSessionData_ATTEMPTSValue: string
var WeblisketSessionData_ATTEMPTSSet = false
proc ATTEMPTS*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_ATTEMPTSSet:
        WeblisketSessionData_ATTEMPTSSet = true
        WeblisketSessionData_ATTEMPTSValue = "SESSION_ATTEMPTS"
    WeblisketSessionData_ATTEMPTSValue

var WeblisketSessionData_TIMEOUTValue: string
var WeblisketSessionData_TIMEOUTSet = false
proc TIMEOUT*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_TIMEOUTSet:
        WeblisketSessionData_TIMEOUTSet = true
        WeblisketSessionData_TIMEOUTValue = "SESSION_TIMEOUT"
    WeblisketSessionData_TIMEOUTValue

var WeblisketSessionData_REMOVABLEUSERNAMEValue: string
var WeblisketSessionData_REMOVABLEUSERNAMESet = false
proc REMOVABLEUSERNAME*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEUSERNAMESet:
        WeblisketSessionData_REMOVABLEUSERNAMESet = true
        WeblisketSessionData_REMOVABLEUSERNAMEValue = "SESSION_REMOVABLE_USER_NAME"
    WeblisketSessionData_REMOVABLEUSERNAMEValue

var WeblisketSessionData_REMOVABLEPASSWORDValue: string
var WeblisketSessionData_REMOVABLEPASSWORDSet = false
proc REMOVABLEPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEPASSWORDSet:
        WeblisketSessionData_REMOVABLEPASSWORDSet = true
        WeblisketSessionData_REMOVABLEPASSWORDValue = "SESSION_REMOVABLE_PASSWORD"
    WeblisketSessionData_REMOVABLEPASSWORDValue

var WeblisketSessionData_REMOVABLENEWPASSWORDValue: string
var WeblisketSessionData_REMOVABLENEWPASSWORDSet = false
proc REMOVABLENEWPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLENEWPASSWORDSet:
        WeblisketSessionData_REMOVABLENEWPASSWORDSet = true
        WeblisketSessionData_REMOVABLENEWPASSWORDValue = "SESSION_REMOVABLE_NEW_PASSWORD"
    WeblisketSessionData_REMOVABLENEWPASSWORDValue

var WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue: string
var WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet = false
proc REMOVABLEREENTERNEWPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet:
        WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet = true
        WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue = "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
    WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue

var WeblisketSessionData_AUTHENTICATEDValue: string
var WeblisketSessionData_AUTHENTICATEDSet = false
proc AUTHENTICATED*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_AUTHENTICATEDSet:
        WeblisketSessionData_AUTHENTICATEDSet = true
        WeblisketSessionData_AUTHENTICATEDValue = "SESSION_AUTHENTICATED"
    WeblisketSessionData_AUTHENTICATEDValue



proc initWeblisketSessionData*(this: WeblisketSessionData) =
        discard
        discard

proc newWeblisketSessionData*(): WeblisketSessionData =
    result = WeblisketSessionData()
    initWeblisketSessionData(result)

