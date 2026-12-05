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
proc X_DELIM_DATA*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DELIM_DATASet:
        AuthorizeNetAimData_X_DELIM_DATASet = true
        AuthorizeNetAimData_X_DELIM_DATAValue = "x_delim_data"
    AuthorizeNetAimData_X_DELIM_DATAValue

var AuthorizeNetAimData_X_DELIM_CHARValue: string
var AuthorizeNetAimData_X_DELIM_CHARSet = false
proc X_DELIM_CHAR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DELIM_CHARSet:
        AuthorizeNetAimData_X_DELIM_CHARSet = true
        AuthorizeNetAimData_X_DELIM_CHARValue = "x_delim_char"
    AuthorizeNetAimData_X_DELIM_CHARValue

var AuthorizeNetAimData_X_ENCAP_CHARValue: string
var AuthorizeNetAimData_X_ENCAP_CHARSet = false
proc X_ENCAP_CHAR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_ENCAP_CHARSet:
        AuthorizeNetAimData_X_ENCAP_CHARSet = true
        AuthorizeNetAimData_X_ENCAP_CHARValue = "x_encap_char"
    AuthorizeNetAimData_X_ENCAP_CHARValue

var AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue: string
var AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet = false
proc X_AUTHENTICATION_INDICATOR*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet:
        AuthorizeNetAimData_X_AUTHENTICATION_INDICATORSet = true
        AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue = "x_authentication_indicator"
    AuthorizeNetAimData_X_AUTHENTICATION_INDICATORValue

var AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue: string
var AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet = false
proc X_CARDHOLDER_AUTHENTICATION_VALUE*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet:
        AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUESet = true
        AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue = "x_cardholder_authentication_value"
    AuthorizeNetAimData_X_CARDHOLDER_AUTHENTICATION_VALUEValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet = false
proc X_DRIVERS_LICENSE_NUM*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMSet = true
        AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue = "x_drivers_license_num"
    AuthorizeNetAimData_X_DRIVERS_LICENSE_NUMValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet = false
proc X_DRIVERS_LICENSE_STATE*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_STATESet = true
        AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue = "x_drivers_license_state"
    AuthorizeNetAimData_X_DRIVERS_LICENSE_STATEValue

var AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue: string
var AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet = false
proc X_DRIVERS_LICENSE_DOB*(t: typedesc[AuthorizeNetAimData]): string =
    if not AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet:
        AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBSet = true
        AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue = "x_drivers_license_dob"
    AuthorizeNetAimData_X_DRIVERS_LICENSE_DOBValue



proc initAuthorizeNetAimData*(this: AuthorizeNetAimData) =
        discard
        discard

proc newAuthorizeNetAimData*(): AuthorizeNetAimData =
    result = AuthorizeNetAimData()
    initAuthorizeNetAimData(result)

