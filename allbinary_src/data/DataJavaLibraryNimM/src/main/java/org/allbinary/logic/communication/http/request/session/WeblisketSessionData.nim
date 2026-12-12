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
var WeblisketSessionData_INVALIDATESESSIONFailed = false
proc INVALIDATESESSION*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_INVALIDATESESSIONSet:
        WeblisketSessionData_INVALIDATESESSIONSet = true
        try:
            WeblisketSessionData_INVALIDATESESSIONValue = "SESSION_INVALIDATE_SESSION"
        except JException:
            WeblisketSessionData_INVALIDATESESSIONFailed = true
            raise
    elif WeblisketSessionData_INVALIDATESESSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_INVALIDATESESSIONValue

var WeblisketSessionData_ATTEMPTSValue: string
var WeblisketSessionData_ATTEMPTSSet = false
var WeblisketSessionData_ATTEMPTSFailed = false
proc ATTEMPTS*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_ATTEMPTSSet:
        WeblisketSessionData_ATTEMPTSSet = true
        try:
            WeblisketSessionData_ATTEMPTSValue = "SESSION_ATTEMPTS"
        except JException:
            WeblisketSessionData_ATTEMPTSFailed = true
            raise
    elif WeblisketSessionData_ATTEMPTSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_ATTEMPTSValue

var WeblisketSessionData_TIMEOUTValue: string
var WeblisketSessionData_TIMEOUTSet = false
var WeblisketSessionData_TIMEOUTFailed = false
proc TIMEOUT*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_TIMEOUTSet:
        WeblisketSessionData_TIMEOUTSet = true
        try:
            WeblisketSessionData_TIMEOUTValue = "SESSION_TIMEOUT"
        except JException:
            WeblisketSessionData_TIMEOUTFailed = true
            raise
    elif WeblisketSessionData_TIMEOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_TIMEOUTValue

var WeblisketSessionData_REMOVABLEUSERNAMEValue: string
var WeblisketSessionData_REMOVABLEUSERNAMESet = false
var WeblisketSessionData_REMOVABLEUSERNAMEFailed = false
proc REMOVABLEUSERNAME*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEUSERNAMESet:
        WeblisketSessionData_REMOVABLEUSERNAMESet = true
        try:
            WeblisketSessionData_REMOVABLEUSERNAMEValue = "SESSION_REMOVABLE_USER_NAME"
        except JException:
            WeblisketSessionData_REMOVABLEUSERNAMEFailed = true
            raise
    elif WeblisketSessionData_REMOVABLEUSERNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_REMOVABLEUSERNAMEValue

var WeblisketSessionData_REMOVABLEPASSWORDValue: string
var WeblisketSessionData_REMOVABLEPASSWORDSet = false
var WeblisketSessionData_REMOVABLEPASSWORDFailed = false
proc REMOVABLEPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEPASSWORDSet:
        WeblisketSessionData_REMOVABLEPASSWORDSet = true
        try:
            WeblisketSessionData_REMOVABLEPASSWORDValue = "SESSION_REMOVABLE_PASSWORD"
        except JException:
            WeblisketSessionData_REMOVABLEPASSWORDFailed = true
            raise
    elif WeblisketSessionData_REMOVABLEPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_REMOVABLEPASSWORDValue

var WeblisketSessionData_REMOVABLENEWPASSWORDValue: string
var WeblisketSessionData_REMOVABLENEWPASSWORDSet = false
var WeblisketSessionData_REMOVABLENEWPASSWORDFailed = false
proc REMOVABLENEWPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLENEWPASSWORDSet:
        WeblisketSessionData_REMOVABLENEWPASSWORDSet = true
        try:
            WeblisketSessionData_REMOVABLENEWPASSWORDValue = "SESSION_REMOVABLE_NEW_PASSWORD"
        except JException:
            WeblisketSessionData_REMOVABLENEWPASSWORDFailed = true
            raise
    elif WeblisketSessionData_REMOVABLENEWPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_REMOVABLENEWPASSWORDValue

var WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue: string
var WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet = false
var WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDFailed = false
proc REMOVABLEREENTERNEWPASSWORD*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet:
        WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDSet = true
        try:
            WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue = "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
        except JException:
            WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDFailed = true
            raise
    elif WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_REMOVABLEREENTERNEWPASSWORDValue

var WeblisketSessionData_AUTHENTICATEDValue: string
var WeblisketSessionData_AUTHENTICATEDSet = false
var WeblisketSessionData_AUTHENTICATEDFailed = false
proc AUTHENTICATED*(t: typedesc[WeblisketSessionData]): string =
    if not WeblisketSessionData_AUTHENTICATEDSet:
        WeblisketSessionData_AUTHENTICATEDSet = true
        try:
            WeblisketSessionData_AUTHENTICATEDValue = "SESSION_AUTHENTICATED"
        except JException:
            WeblisketSessionData_AUTHENTICATEDFailed = true
            raise
    elif WeblisketSessionData_AUTHENTICATEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WeblisketSessionData")
    WeblisketSessionData_AUTHENTICATEDValue



proc initWeblisketSessionData*(this: WeblisketSessionData) =
        discard
        discard

proc newWeblisketSessionData*(): WeblisketSessionData =
    result = jnewNamed(WeblisketSessionData(), "org.allbinary.logic.communication.http.request.session.WeblisketSessionData")
    initWeblisketSessionData(result)

