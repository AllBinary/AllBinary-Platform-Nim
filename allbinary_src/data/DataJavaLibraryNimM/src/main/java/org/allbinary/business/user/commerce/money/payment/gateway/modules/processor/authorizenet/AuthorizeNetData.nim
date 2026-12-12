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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AuthorizeNetData* = ref object of JObject

proc newAuthorizeNetData*(): AuthorizeNetData
proc initAuthorizeNetData*(this: AuthorizeNetData)

var AuthorizeNetData_X_LOGINValue: string
var AuthorizeNetData_X_LOGINSet = false
var AuthorizeNetData_X_LOGINFailed = false
proc X_LOGIN*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_LOGINSet:
        AuthorizeNetData_X_LOGINSet = true
        try:
            AuthorizeNetData_X_LOGINValue = "x_login"
        except JException:
            AuthorizeNetData_X_LOGINFailed = true
            raise
    elif AuthorizeNetData_X_LOGINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_LOGINValue

var AuthorizeNetData_X_TRAN_KEYValue: string
var AuthorizeNetData_X_TRAN_KEYSet = false
var AuthorizeNetData_X_TRAN_KEYFailed = false
proc X_TRAN_KEY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TRAN_KEYSet:
        AuthorizeNetData_X_TRAN_KEYSet = true
        try:
            AuthorizeNetData_X_TRAN_KEYValue = "x_tran_key"
        except JException:
            AuthorizeNetData_X_TRAN_KEYFailed = true
            raise
    elif AuthorizeNetData_X_TRAN_KEYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TRAN_KEYValue

var AuthorizeNetData_X_VERSIONValue: string
var AuthorizeNetData_X_VERSIONSet = false
var AuthorizeNetData_X_VERSIONFailed = false
proc X_VERSION*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_VERSIONSet:
        AuthorizeNetData_X_VERSIONSet = true
        try:
            AuthorizeNetData_X_VERSIONValue = "x_version"
        except JException:
            AuthorizeNetData_X_VERSIONFailed = true
            raise
    elif AuthorizeNetData_X_VERSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_VERSIONValue

var AuthorizeNetData_X_TEST_REQUESTValue: string
var AuthorizeNetData_X_TEST_REQUESTSet = false
var AuthorizeNetData_X_TEST_REQUESTFailed = false
proc X_TEST_REQUEST*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TEST_REQUESTSet:
        AuthorizeNetData_X_TEST_REQUESTSet = true
        try:
            AuthorizeNetData_X_TEST_REQUESTValue = "x_test_request"
        except JException:
            AuthorizeNetData_X_TEST_REQUESTFailed = true
            raise
    elif AuthorizeNetData_X_TEST_REQUESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TEST_REQUESTValue

var AuthorizeNetData_X_RELAY_RESPONSEValue: string
var AuthorizeNetData_X_RELAY_RESPONSESet = false
var AuthorizeNetData_X_RELAY_RESPONSEFailed = false
proc X_RELAY_RESPONSE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_RELAY_RESPONSESet:
        AuthorizeNetData_X_RELAY_RESPONSESet = true
        try:
            AuthorizeNetData_X_RELAY_RESPONSEValue = "x_relay_response"
        except JException:
            AuthorizeNetData_X_RELAY_RESPONSEFailed = true
            raise
    elif AuthorizeNetData_X_RELAY_RESPONSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_RELAY_RESPONSEValue

var AuthorizeNetData_X_DUPLICATE_WINDOWValue: string
var AuthorizeNetData_X_DUPLICATE_WINDOWSet = false
var AuthorizeNetData_X_DUPLICATE_WINDOWFailed = false
proc X_DUPLICATE_WINDOW*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DUPLICATE_WINDOWSet:
        AuthorizeNetData_X_DUPLICATE_WINDOWSet = true
        try:
            AuthorizeNetData_X_DUPLICATE_WINDOWValue = "x_duplicate_window"
        except JException:
            AuthorizeNetData_X_DUPLICATE_WINDOWFailed = true
            raise
    elif AuthorizeNetData_X_DUPLICATE_WINDOWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_DUPLICATE_WINDOWValue

var AuthorizeNetData_X_FIRST_NAMEValue: string
var AuthorizeNetData_X_FIRST_NAMESet = false
var AuthorizeNetData_X_FIRST_NAMEFailed = false
proc X_FIRST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FIRST_NAMESet:
        AuthorizeNetData_X_FIRST_NAMESet = true
        try:
            AuthorizeNetData_X_FIRST_NAMEValue = "x_first_name"
        except JException:
            AuthorizeNetData_X_FIRST_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_FIRST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_FIRST_NAMEValue

var AuthorizeNetData_X_LAST_NAMEValue: string
var AuthorizeNetData_X_LAST_NAMESet = false
var AuthorizeNetData_X_LAST_NAMEFailed = false
proc X_LAST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_LAST_NAMESet:
        AuthorizeNetData_X_LAST_NAMESet = true
        try:
            AuthorizeNetData_X_LAST_NAMEValue = "x_last_name"
        except JException:
            AuthorizeNetData_X_LAST_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_LAST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_LAST_NAMEValue

var AuthorizeNetData_X_COMPANYValue: string
var AuthorizeNetData_X_COMPANYSet = false
var AuthorizeNetData_X_COMPANYFailed = false
proc X_COMPANY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_COMPANYSet:
        AuthorizeNetData_X_COMPANYSet = true
        try:
            AuthorizeNetData_X_COMPANYValue = "x_company"
        except JException:
            AuthorizeNetData_X_COMPANYFailed = true
            raise
    elif AuthorizeNetData_X_COMPANYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_COMPANYValue

var AuthorizeNetData_X_ADDRESSValue: string
var AuthorizeNetData_X_ADDRESSSet = false
var AuthorizeNetData_X_ADDRESSFailed = false
proc X_ADDRESS*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ADDRESSSet:
        AuthorizeNetData_X_ADDRESSSet = true
        try:
            AuthorizeNetData_X_ADDRESSValue = "x_address"
        except JException:
            AuthorizeNetData_X_ADDRESSFailed = true
            raise
    elif AuthorizeNetData_X_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_ADDRESSValue

var AuthorizeNetData_X_CITYValue: string
var AuthorizeNetData_X_CITYSet = false
var AuthorizeNetData_X_CITYFailed = false
proc X_CITY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CITYSet:
        AuthorizeNetData_X_CITYSet = true
        try:
            AuthorizeNetData_X_CITYValue = "x_city"
        except JException:
            AuthorizeNetData_X_CITYFailed = true
            raise
    elif AuthorizeNetData_X_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CITYValue

var AuthorizeNetData_X_STATEValue: string
var AuthorizeNetData_X_STATESet = false
var AuthorizeNetData_X_STATEFailed = false
proc X_STATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_STATESet:
        AuthorizeNetData_X_STATESet = true
        try:
            AuthorizeNetData_X_STATEValue = "x_state"
        except JException:
            AuthorizeNetData_X_STATEFailed = true
            raise
    elif AuthorizeNetData_X_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_STATEValue

var AuthorizeNetData_X_ZIPValue: string
var AuthorizeNetData_X_ZIPSet = false
var AuthorizeNetData_X_ZIPFailed = false
proc X_ZIP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ZIPSet:
        AuthorizeNetData_X_ZIPSet = true
        try:
            AuthorizeNetData_X_ZIPValue = "x_zip"
        except JException:
            AuthorizeNetData_X_ZIPFailed = true
            raise
    elif AuthorizeNetData_X_ZIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_ZIPValue

var AuthorizeNetData_X_COUNTRYValue: string
var AuthorizeNetData_X_COUNTRYSet = false
var AuthorizeNetData_X_COUNTRYFailed = false
proc X_COUNTRY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_COUNTRYSet:
        AuthorizeNetData_X_COUNTRYSet = true
        try:
            AuthorizeNetData_X_COUNTRYValue = "x_country"
        except JException:
            AuthorizeNetData_X_COUNTRYFailed = true
            raise
    elif AuthorizeNetData_X_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_COUNTRYValue

var AuthorizeNetData_X_PHONEValue: string
var AuthorizeNetData_X_PHONESet = false
var AuthorizeNetData_X_PHONEFailed = false
proc X_PHONE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_PHONESet:
        AuthorizeNetData_X_PHONESet = true
        try:
            AuthorizeNetData_X_PHONEValue = "x_phone"
        except JException:
            AuthorizeNetData_X_PHONEFailed = true
            raise
    elif AuthorizeNetData_X_PHONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_PHONEValue

var AuthorizeNetData_X_FAXValue: string
var AuthorizeNetData_X_FAXSet = false
var AuthorizeNetData_X_FAXFailed = false
proc X_FAX*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FAXSet:
        AuthorizeNetData_X_FAXSet = true
        try:
            AuthorizeNetData_X_FAXValue = "x_fax"
        except JException:
            AuthorizeNetData_X_FAXFailed = true
            raise
    elif AuthorizeNetData_X_FAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_FAXValue

var AuthorizeNetData_X_CUST_IDValue: string
var AuthorizeNetData_X_CUST_IDSet = false
var AuthorizeNetData_X_CUST_IDFailed = false
proc X_CUST_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUST_IDSet:
        AuthorizeNetData_X_CUST_IDSet = true
        try:
            AuthorizeNetData_X_CUST_IDValue = "x_cust_id"
        except JException:
            AuthorizeNetData_X_CUST_IDFailed = true
            raise
    elif AuthorizeNetData_X_CUST_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CUST_IDValue

var AuthorizeNetData_X_CUSTOMER_IPValue: string
var AuthorizeNetData_X_CUSTOMER_IPSet = false
var AuthorizeNetData_X_CUSTOMER_IPFailed = false
proc X_CUSTOMER_IP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUSTOMER_IPSet:
        AuthorizeNetData_X_CUSTOMER_IPSet = true
        try:
            AuthorizeNetData_X_CUSTOMER_IPValue = "x_customer_ip"
        except JException:
            AuthorizeNetData_X_CUSTOMER_IPFailed = true
            raise
    elif AuthorizeNetData_X_CUSTOMER_IPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CUSTOMER_IPValue

var AuthorizeNetData_X_CUSTOMER_TAX_IDValue: string
var AuthorizeNetData_X_CUSTOMER_TAX_IDSet = false
var AuthorizeNetData_X_CUSTOMER_TAX_IDFailed = false
proc X_CUSTOMER_TAX_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUSTOMER_TAX_IDSet:
        AuthorizeNetData_X_CUSTOMER_TAX_IDSet = true
        try:
            AuthorizeNetData_X_CUSTOMER_TAX_IDValue = "x_customer_tax_id"
        except JException:
            AuthorizeNetData_X_CUSTOMER_TAX_IDFailed = true
            raise
    elif AuthorizeNetData_X_CUSTOMER_TAX_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CUSTOMER_TAX_IDValue

var AuthorizeNetData_X_EMAIL_CUSTOMERValue: string
var AuthorizeNetData_X_EMAIL_CUSTOMERSet = false
var AuthorizeNetData_X_EMAIL_CUSTOMERFailed = false
proc X_EMAIL_CUSTOMER*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAIL_CUSTOMERSet:
        AuthorizeNetData_X_EMAIL_CUSTOMERSet = true
        try:
            AuthorizeNetData_X_EMAIL_CUSTOMERValue = "x_email_customer"
        except JException:
            AuthorizeNetData_X_EMAIL_CUSTOMERFailed = true
            raise
    elif AuthorizeNetData_X_EMAIL_CUSTOMERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_EMAIL_CUSTOMERValue

var AuthorizeNetData_X_EMAILValue: string
var AuthorizeNetData_X_EMAILSet = false
var AuthorizeNetData_X_EMAILFailed = false
proc X_EMAIL*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAILSet:
        AuthorizeNetData_X_EMAILSet = true
        try:
            AuthorizeNetData_X_EMAILValue = "x_email"
        except JException:
            AuthorizeNetData_X_EMAILFailed = true
            raise
    elif AuthorizeNetData_X_EMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_EMAILValue

var AuthorizeNetData_X_EMAIL_MERCHANTValue: string
var AuthorizeNetData_X_EMAIL_MERCHANTSet = false
var AuthorizeNetData_X_EMAIL_MERCHANTFailed = false
proc X_EMAIL_MERCHANT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAIL_MERCHANTSet:
        AuthorizeNetData_X_EMAIL_MERCHANTSet = true
        try:
            AuthorizeNetData_X_EMAIL_MERCHANTValue = "x_email_merchant"
        except JException:
            AuthorizeNetData_X_EMAIL_MERCHANTFailed = true
            raise
    elif AuthorizeNetData_X_EMAIL_MERCHANTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_EMAIL_MERCHANTValue

var AuthorizeNetData_X_INVOICE_NUMValue: string
var AuthorizeNetData_X_INVOICE_NUMSet = false
var AuthorizeNetData_X_INVOICE_NUMFailed = false
proc X_INVOICE_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_INVOICE_NUMSet:
        AuthorizeNetData_X_INVOICE_NUMSet = true
        try:
            AuthorizeNetData_X_INVOICE_NUMValue = "x_invoice_num"
        except JException:
            AuthorizeNetData_X_INVOICE_NUMFailed = true
            raise
    elif AuthorizeNetData_X_INVOICE_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_INVOICE_NUMValue

var AuthorizeNetData_X_DESCRIPTIONValue: string
var AuthorizeNetData_X_DESCRIPTIONSet = false
var AuthorizeNetData_X_DESCRIPTIONFailed = false
proc X_DESCRIPTION*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DESCRIPTIONSet:
        AuthorizeNetData_X_DESCRIPTIONSet = true
        try:
            AuthorizeNetData_X_DESCRIPTIONValue = "x_description"
        except JException:
            AuthorizeNetData_X_DESCRIPTIONFailed = true
            raise
    elif AuthorizeNetData_X_DESCRIPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_DESCRIPTIONValue

var AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue: string
var AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet = false
var AuthorizeNetData_X_SHIP_TO_FIRST_NAMEFailed = false
proc X_SHIP_TO_FIRST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet:
        AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet = true
        try:
            AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue = "x_ship_to_first_name"
        except JException:
            AuthorizeNetData_X_SHIP_TO_FIRST_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_FIRST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue

var AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue: string
var AuthorizeNetData_X_SHIP_TO_LAST_NAMESet = false
var AuthorizeNetData_X_SHIP_TO_LAST_NAMEFailed = false
proc X_SHIP_TO_LAST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_LAST_NAMESet:
        AuthorizeNetData_X_SHIP_TO_LAST_NAMESet = true
        try:
            AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue = "x_ship_to_last_name"
        except JException:
            AuthorizeNetData_X_SHIP_TO_LAST_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_LAST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue

var AuthorizeNetData_X_SHIP_TO_COMPANYValue: string
var AuthorizeNetData_X_SHIP_TO_COMPANYSet = false
var AuthorizeNetData_X_SHIP_TO_COMPANYFailed = false
proc X_SHIP_TO_COMPANY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_COMPANYSet:
        AuthorizeNetData_X_SHIP_TO_COMPANYSet = true
        try:
            AuthorizeNetData_X_SHIP_TO_COMPANYValue = "x_ship_to_company"
        except JException:
            AuthorizeNetData_X_SHIP_TO_COMPANYFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_COMPANYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_COMPANYValue

var AuthorizeNetData_X_SHIP_TO_ADDRESSValue: string
var AuthorizeNetData_X_SHIP_TO_ADDRESSSet = false
var AuthorizeNetData_X_SHIP_TO_ADDRESSFailed = false
proc X_SHIP_TO_ADDRESS*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_ADDRESSSet:
        AuthorizeNetData_X_SHIP_TO_ADDRESSSet = true
        try:
            AuthorizeNetData_X_SHIP_TO_ADDRESSValue = "x_ship_to_address"
        except JException:
            AuthorizeNetData_X_SHIP_TO_ADDRESSFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_ADDRESSValue

var AuthorizeNetData_X_SHIP_TO_CITYValue: string
var AuthorizeNetData_X_SHIP_TO_CITYSet = false
var AuthorizeNetData_X_SHIP_TO_CITYFailed = false
proc X_SHIP_TO_CITY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_CITYSet:
        AuthorizeNetData_X_SHIP_TO_CITYSet = true
        try:
            AuthorizeNetData_X_SHIP_TO_CITYValue = "x_ship_to_city"
        except JException:
            AuthorizeNetData_X_SHIP_TO_CITYFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_CITYValue

var AuthorizeNetData_X_SHIP_TO_STATEValue: string
var AuthorizeNetData_X_SHIP_TO_STATESet = false
var AuthorizeNetData_X_SHIP_TO_STATEFailed = false
proc X_SHIP_TO_STATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_STATESet:
        AuthorizeNetData_X_SHIP_TO_STATESet = true
        try:
            AuthorizeNetData_X_SHIP_TO_STATEValue = "x_ship_to_state"
        except JException:
            AuthorizeNetData_X_SHIP_TO_STATEFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_STATEValue

var AuthorizeNetData_X_SHIP_TO_ZIPValue: string
var AuthorizeNetData_X_SHIP_TO_ZIPSet = false
var AuthorizeNetData_X_SHIP_TO_ZIPFailed = false
proc X_SHIP_TO_ZIP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_ZIPSet:
        AuthorizeNetData_X_SHIP_TO_ZIPSet = true
        try:
            AuthorizeNetData_X_SHIP_TO_ZIPValue = "x_ship_to_zip"
        except JException:
            AuthorizeNetData_X_SHIP_TO_ZIPFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_ZIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_ZIPValue

var AuthorizeNetData_X_SHIP_TO_COUNTRYValue: string
var AuthorizeNetData_X_SHIP_TO_COUNTRYSet = false
var AuthorizeNetData_X_SHIP_TO_COUNTRYFailed = false
proc X_SHIP_TO_COUNTRY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_COUNTRYSet:
        AuthorizeNetData_X_SHIP_TO_COUNTRYSet = true
        try:
            AuthorizeNetData_X_SHIP_TO_COUNTRYValue = "x_ship_to_country"
        except JException:
            AuthorizeNetData_X_SHIP_TO_COUNTRYFailed = true
            raise
    elif AuthorizeNetData_X_SHIP_TO_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_SHIP_TO_COUNTRYValue

var AuthorizeNetData_X_AMOUNTValue: string
var AuthorizeNetData_X_AMOUNTSet = false
var AuthorizeNetData_X_AMOUNTFailed = false
proc X_AMOUNT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_AMOUNTSet:
        AuthorizeNetData_X_AMOUNTSet = true
        try:
            AuthorizeNetData_X_AMOUNTValue = "x_amount"
        except JException:
            AuthorizeNetData_X_AMOUNTFailed = true
            raise
    elif AuthorizeNetData_X_AMOUNTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_AMOUNTValue

var AuthorizeNetData_X_CURRENCY_CODEValue: string
var AuthorizeNetData_X_CURRENCY_CODESet = false
var AuthorizeNetData_X_CURRENCY_CODEFailed = false
proc X_CURRENCY_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CURRENCY_CODESet:
        AuthorizeNetData_X_CURRENCY_CODESet = true
        try:
            AuthorizeNetData_X_CURRENCY_CODEValue = "x_currency_code"
        except JException:
            AuthorizeNetData_X_CURRENCY_CODEFailed = true
            raise
    elif AuthorizeNetData_X_CURRENCY_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CURRENCY_CODEValue

var AuthorizeNetData_X_METHODValue: string
var AuthorizeNetData_X_METHODSet = false
var AuthorizeNetData_X_METHODFailed = false
proc X_METHOD*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_METHODSet:
        AuthorizeNetData_X_METHODSet = true
        try:
            AuthorizeNetData_X_METHODValue = "x_method"
        except JException:
            AuthorizeNetData_X_METHODFailed = true
            raise
    elif AuthorizeNetData_X_METHODFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_METHODValue

var AuthorizeNetData_X_TYPEValue: string
var AuthorizeNetData_X_TYPESet = false
var AuthorizeNetData_X_TYPEFailed = false
proc X_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TYPESet:
        AuthorizeNetData_X_TYPESet = true
        try:
            AuthorizeNetData_X_TYPEValue = "x_type"
        except JException:
            AuthorizeNetData_X_TYPEFailed = true
            raise
    elif AuthorizeNetData_X_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TYPEValue

var AuthorizeNetData_X_RECURRING_BILLINGValue: string
var AuthorizeNetData_X_RECURRING_BILLINGSet = false
var AuthorizeNetData_X_RECURRING_BILLINGFailed = false
proc X_RECURRING_BILLING*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_RECURRING_BILLINGSet:
        AuthorizeNetData_X_RECURRING_BILLINGSet = true
        try:
            AuthorizeNetData_X_RECURRING_BILLINGValue = "x_recurring_billing"
        except JException:
            AuthorizeNetData_X_RECURRING_BILLINGFailed = true
            raise
    elif AuthorizeNetData_X_RECURRING_BILLINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_RECURRING_BILLINGValue

var AuthorizeNetData_X_BANK_ABA_CODEValue: string
var AuthorizeNetData_X_BANK_ABA_CODESet = false
var AuthorizeNetData_X_BANK_ABA_CODEFailed = false
proc X_BANK_ABA_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ABA_CODESet:
        AuthorizeNetData_X_BANK_ABA_CODESet = true
        try:
            AuthorizeNetData_X_BANK_ABA_CODEValue = "x_bank_aba_code"
        except JException:
            AuthorizeNetData_X_BANK_ABA_CODEFailed = true
            raise
    elif AuthorizeNetData_X_BANK_ABA_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_BANK_ABA_CODEValue

var AuthorizeNetData_X_BANK_ACCT_NUMValue: string
var AuthorizeNetData_X_BANK_ACCT_NUMSet = false
var AuthorizeNetData_X_BANK_ACCT_NUMFailed = false
proc X_BANK_ACCT_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_NUMSet:
        AuthorizeNetData_X_BANK_ACCT_NUMSet = true
        try:
            AuthorizeNetData_X_BANK_ACCT_NUMValue = "x_bank_acct_num"
        except JException:
            AuthorizeNetData_X_BANK_ACCT_NUMFailed = true
            raise
    elif AuthorizeNetData_X_BANK_ACCT_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_BANK_ACCT_NUMValue

var AuthorizeNetData_X_BANK_ACCT_TYPEValue: string
var AuthorizeNetData_X_BANK_ACCT_TYPESet = false
var AuthorizeNetData_X_BANK_ACCT_TYPEFailed = false
proc X_BANK_ACCT_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_TYPESet:
        AuthorizeNetData_X_BANK_ACCT_TYPESet = true
        try:
            AuthorizeNetData_X_BANK_ACCT_TYPEValue = "x_bank_acct_type"
        except JException:
            AuthorizeNetData_X_BANK_ACCT_TYPEFailed = true
            raise
    elif AuthorizeNetData_X_BANK_ACCT_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_BANK_ACCT_TYPEValue

var AuthorizeNetData_X_BANK_NAMEValue: string
var AuthorizeNetData_X_BANK_NAMESet = false
var AuthorizeNetData_X_BANK_NAMEFailed = false
proc X_BANK_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_NAMESet:
        AuthorizeNetData_X_BANK_NAMESet = true
        try:
            AuthorizeNetData_X_BANK_NAMEValue = "x_bank_name"
        except JException:
            AuthorizeNetData_X_BANK_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_BANK_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_BANK_NAMEValue

var AuthorizeNetData_X_BANK_ACCT_NAMEValue: string
var AuthorizeNetData_X_BANK_ACCT_NAMESet = false
var AuthorizeNetData_X_BANK_ACCT_NAMEFailed = false
proc X_BANK_ACCT_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_NAMESet:
        AuthorizeNetData_X_BANK_ACCT_NAMESet = true
        try:
            AuthorizeNetData_X_BANK_ACCT_NAMEValue = "x_bank_acct_name"
        except JException:
            AuthorizeNetData_X_BANK_ACCT_NAMEFailed = true
            raise
    elif AuthorizeNetData_X_BANK_ACCT_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_BANK_ACCT_NAMEValue

var AuthorizeNetData_X_ECHECK_TYPEValue: string
var AuthorizeNetData_X_ECHECK_TYPESet = false
var AuthorizeNetData_X_ECHECK_TYPEFailed = false
proc X_ECHECK_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ECHECK_TYPESet:
        AuthorizeNetData_X_ECHECK_TYPESet = true
        try:
            AuthorizeNetData_X_ECHECK_TYPEValue = "x_echeck_type"
        except JException:
            AuthorizeNetData_X_ECHECK_TYPEFailed = true
            raise
    elif AuthorizeNetData_X_ECHECK_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_ECHECK_TYPEValue

var AuthorizeNetData_X_CARD_NUMValue: string
var AuthorizeNetData_X_CARD_NUMSet = false
var AuthorizeNetData_X_CARD_NUMFailed = false
proc X_CARD_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CARD_NUMSet:
        AuthorizeNetData_X_CARD_NUMSet = true
        try:
            AuthorizeNetData_X_CARD_NUMValue = "x_card_num"
        except JException:
            AuthorizeNetData_X_CARD_NUMFailed = true
            raise
    elif AuthorizeNetData_X_CARD_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CARD_NUMValue

var AuthorizeNetData_X_EXP_DATEValue: string
var AuthorizeNetData_X_EXP_DATESet = false
var AuthorizeNetData_X_EXP_DATEFailed = false
proc X_EXP_DATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EXP_DATESet:
        AuthorizeNetData_X_EXP_DATESet = true
        try:
            AuthorizeNetData_X_EXP_DATEValue = "x_exp_date"
        except JException:
            AuthorizeNetData_X_EXP_DATEFailed = true
            raise
    elif AuthorizeNetData_X_EXP_DATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_EXP_DATEValue

var AuthorizeNetData_X_CARD_CODEValue: string
var AuthorizeNetData_X_CARD_CODESet = false
var AuthorizeNetData_X_CARD_CODEFailed = false
proc X_CARD_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CARD_CODESet:
        AuthorizeNetData_X_CARD_CODESet = true
        try:
            AuthorizeNetData_X_CARD_CODEValue = "x_card_code"
        except JException:
            AuthorizeNetData_X_CARD_CODEFailed = true
            raise
    elif AuthorizeNetData_X_CARD_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_CARD_CODEValue

var AuthorizeNetData_X_TRANS_IDValue: string
var AuthorizeNetData_X_TRANS_IDSet = false
var AuthorizeNetData_X_TRANS_IDFailed = false
proc X_TRANS_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TRANS_IDSet:
        AuthorizeNetData_X_TRANS_IDSet = true
        try:
            AuthorizeNetData_X_TRANS_IDValue = "x_trans_id"
        except JException:
            AuthorizeNetData_X_TRANS_IDFailed = true
            raise
    elif AuthorizeNetData_X_TRANS_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TRANS_IDValue

var AuthorizeNetData_X_AUTH_CODEValue: string
var AuthorizeNetData_X_AUTH_CODESet = false
var AuthorizeNetData_X_AUTH_CODEFailed = false
proc X_AUTH_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_AUTH_CODESet:
        AuthorizeNetData_X_AUTH_CODESet = true
        try:
            AuthorizeNetData_X_AUTH_CODEValue = "x_auth_code"
        except JException:
            AuthorizeNetData_X_AUTH_CODEFailed = true
            raise
    elif AuthorizeNetData_X_AUTH_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_AUTH_CODEValue

var AuthorizeNetData_X_PO_NUMValue: string
var AuthorizeNetData_X_PO_NUMSet = false
var AuthorizeNetData_X_PO_NUMFailed = false
proc X_PO_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_PO_NUMSet:
        AuthorizeNetData_X_PO_NUMSet = true
        try:
            AuthorizeNetData_X_PO_NUMValue = "x_po_num"
        except JException:
            AuthorizeNetData_X_PO_NUMFailed = true
            raise
    elif AuthorizeNetData_X_PO_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_PO_NUMValue

var AuthorizeNetData_X_TAXValue: string
var AuthorizeNetData_X_TAXSet = false
var AuthorizeNetData_X_TAXFailed = false
proc X_TAX*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TAXSet:
        AuthorizeNetData_X_TAXSet = true
        try:
            AuthorizeNetData_X_TAXValue = "x_tax"
        except JException:
            AuthorizeNetData_X_TAXFailed = true
            raise
    elif AuthorizeNetData_X_TAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TAXValue

var AuthorizeNetData_X_TAX_EXEMPTValue: string
var AuthorizeNetData_X_TAX_EXEMPTSet = false
var AuthorizeNetData_X_TAX_EXEMPTFailed = false
proc X_TAX_EXEMPT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TAX_EXEMPTSet:
        AuthorizeNetData_X_TAX_EXEMPTSet = true
        try:
            AuthorizeNetData_X_TAX_EXEMPTValue = "x_tax_exempt"
        except JException:
            AuthorizeNetData_X_TAX_EXEMPTFailed = true
            raise
    elif AuthorizeNetData_X_TAX_EXEMPTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_TAX_EXEMPTValue

var AuthorizeNetData_X_FREIGHTValue: string
var AuthorizeNetData_X_FREIGHTSet = false
var AuthorizeNetData_X_FREIGHTFailed = false
proc X_FREIGHT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FREIGHTSet:
        AuthorizeNetData_X_FREIGHTSet = true
        try:
            AuthorizeNetData_X_FREIGHTValue = "x_freight"
        except JException:
            AuthorizeNetData_X_FREIGHTFailed = true
            raise
    elif AuthorizeNetData_X_FREIGHTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_FREIGHTValue

var AuthorizeNetData_X_DUTYValue: string
var AuthorizeNetData_X_DUTYSet = false
var AuthorizeNetData_X_DUTYFailed = false
proc X_DUTY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DUTYSet:
        AuthorizeNetData_X_DUTYSet = true
        try:
            AuthorizeNetData_X_DUTYValue = "x_duty"
        except JException:
            AuthorizeNetData_X_DUTYFailed = true
            raise
    elif AuthorizeNetData_X_DUTYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthorizeNetData")
    AuthorizeNetData_X_DUTYValue



proc initAuthorizeNetData*(this: AuthorizeNetData) =
        discard
        discard

proc newAuthorizeNetData*(): AuthorizeNetData =
    result = jnewNamed(AuthorizeNetData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.AuthorizeNetData")
    initAuthorizeNetData(result)

