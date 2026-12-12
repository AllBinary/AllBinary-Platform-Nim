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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AuthorizeNetAimData* = ref object of JObject

proc newAuthorizeNetAimData*(): AuthorizeNetAimData
proc initAuthorizeNetAimData*(this: AuthorizeNetAimData)

var AuthorizeNetAimData_X_DELIM_DATAValue: string
var AuthorizeNetAimData_X_DELIM_DATASet = false
var AuthorizeNetAimData_X_DELIM_DATAFailed = false
proc X_DELIM_DATA*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DELIM_DATASet:
        AuthorizeNetAimData_X_DELIM_DATASet = true
        try:
            AuthorizeNetAimData_X_DELIM_DATAValue = "x_delim_data"
        except JException:
            AuthorizeNetAimData_X_DELIM_DATAFailed = true
            raise
    elif AuthorizeNetAimData_X_DELIM_DATAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_DELIM_DATAValue

var AuthorizeNetAimData_X_DELIM_CHARValue: string
var AuthorizeNetAimData_X_DELIM_CHARSet = false
var AuthorizeNetAimData_X_DELIM_CHARFailed = false
proc X_DELIM_CHAR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DELIM_CHARSet:
        AuthorizeNetAimData_X_DELIM_CHARSet = true
        try:
            AuthorizeNetAimData_X_DELIM_CHARValue = "x_delim_char"
        except JException:
            AuthorizeNetAimData_X_DELIM_CHARFailed = true
            raise
    elif AuthorizeNetAimData_X_DELIM_CHARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_DELIM_CHARValue

var AuthorizeNetAimData_X_ENCAP_CHARValue: string
var AuthorizeNetAimData_X_ENCAP_CHARSet = false
var AuthorizeNetAimData_X_ENCAP_CHARFailed = false
proc X_ENCAP_CHAR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_ENCAP_CHARSet:
        AuthorizeNetAimData_X_ENCAP_CHARSet = true
        try:
            AuthorizeNetAimData_X_ENCAP_CHARValue = "x_encap_char"
        except JException:
            AuthorizeNetAimData_X_ENCAP_CHARFailed = true
            raise
    elif AuthorizeNetAimData_X_ENCAP_CHARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_ENCAP_CHARValue

var AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue: string
var AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet = false
var AuthorizeNetAimData_X_AUTHENTICATION_INDICATORFailed = false
proc X_AUTHENTICATION_INDICATOR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet:
        AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet = true
        try:
            AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue = "x_authentication_indicator"
        except JException:
            AuthorizeNetAimData_X_AUTHENTICATION_INDICATORFailed = true
            raise
    elif AuthorizeNetAimData_X_AUTHENTICATION_INDICATORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue

var AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue: string
var AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet = false
var AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEFailed = false
proc X_CARDHOLDER_AUTHENTICATION_VALUE*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet:
        AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet = true
        try:
            AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue = "x_cardholder_authentication_value"
        except JException:
            AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEFailed = true
            raise
    elif AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet = false
var AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMFailed = false
proc X_DRIVERS_LICENSE_NUM*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet = true
        try:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue = "x_drivers_license_num"
        except JException:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMFailed = true
            raise
    elif AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet = false
var AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEFailed = false
proc X_DRIVERS_LICENSE_STATE*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet = true
        try:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue = "x_drivers_license_state"
        except JException:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEFailed = true
            raise
    elif AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet = false
var AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBFailed = false
proc X_DRIVERS_LICENSE_DOB*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet = true
        try:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue = "x_drivers_license_dob"
        except JException:
            AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBFailed = true
            raise
    elif AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetAimData")
    AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue



proc initAuthorizeNetAimData*(this: AuthorizeNetAimData) =
        discard
        discard

proc newAuthorizeNetAimData*(): AuthorizeNetAimData =
    result = jnewNamed(AuthorizeNetAimData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim.AuthorizeNetAimData")
    initAuthorizeNetAimData(result)

