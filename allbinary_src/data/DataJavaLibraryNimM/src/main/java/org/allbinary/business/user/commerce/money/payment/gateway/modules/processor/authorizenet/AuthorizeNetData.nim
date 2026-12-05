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
proc X_LOGIN*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_LOGINSet:
        AuthorizeNetData_X_LOGINSet = true
        AuthorizeNetData_X_LOGINValue = "x_login"
    AuthorizeNetData_X_LOGINValue

var AuthorizeNetData_X_TRAN_KEYValue: string
var AuthorizeNetData_X_TRAN_KEYSet = false
proc X_TRAN_KEY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TRAN_KEYSet:
        AuthorizeNetData_X_TRAN_KEYSet = true
        AuthorizeNetData_X_TRAN_KEYValue = "x_tran_key"
    AuthorizeNetData_X_TRAN_KEYValue

var AuthorizeNetData_X_VERSIONValue: string
var AuthorizeNetData_X_VERSIONSet = false
proc X_VERSION*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_VERSIONSet:
        AuthorizeNetData_X_VERSIONSet = true
        AuthorizeNetData_X_VERSIONValue = "x_version"
    AuthorizeNetData_X_VERSIONValue

var AuthorizeNetData_X_TEST_REQUESTValue: string
var AuthorizeNetData_X_TEST_REQUESTSet = false
proc X_TEST_REQUEST*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TEST_REQUESTSet:
        AuthorizeNetData_X_TEST_REQUESTSet = true
        AuthorizeNetData_X_TEST_REQUESTValue = "x_test_request"
    AuthorizeNetData_X_TEST_REQUESTValue

var AuthorizeNetData_X_RELAY_RESPONSEValue: string
var AuthorizeNetData_X_RELAY_RESPONSESet = false
proc X_RELAY_RESPONSE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_RELAY_RESPONSESet:
        AuthorizeNetData_X_RELAY_RESPONSESet = true
        AuthorizeNetData_X_RELAY_RESPONSEValue = "x_relay_response"
    AuthorizeNetData_X_RELAY_RESPONSEValue

var AuthorizeNetData_X_DUPLICATE_WINDOWValue: string
var AuthorizeNetData_X_DUPLICATE_WINDOWSet = false
proc X_DUPLICATE_WINDOW*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DUPLICATE_WINDOWSet:
        AuthorizeNetData_X_DUPLICATE_WINDOWSet = true
        AuthorizeNetData_X_DUPLICATE_WINDOWValue = "x_duplicate_window"
    AuthorizeNetData_X_DUPLICATE_WINDOWValue

var AuthorizeNetData_X_FIRST_NAMEValue: string
var AuthorizeNetData_X_FIRST_NAMESet = false
proc X_FIRST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FIRST_NAMESet:
        AuthorizeNetData_X_FIRST_NAMESet = true
        AuthorizeNetData_X_FIRST_NAMEValue = "x_first_name"
    AuthorizeNetData_X_FIRST_NAMEValue

var AuthorizeNetData_X_LAST_NAMEValue: string
var AuthorizeNetData_X_LAST_NAMESet = false
proc X_LAST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_LAST_NAMESet:
        AuthorizeNetData_X_LAST_NAMESet = true
        AuthorizeNetData_X_LAST_NAMEValue = "x_last_name"
    AuthorizeNetData_X_LAST_NAMEValue

var AuthorizeNetData_X_COMPANYValue: string
var AuthorizeNetData_X_COMPANYSet = false
proc X_COMPANY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_COMPANYSet:
        AuthorizeNetData_X_COMPANYSet = true
        AuthorizeNetData_X_COMPANYValue = "x_company"
    AuthorizeNetData_X_COMPANYValue

var AuthorizeNetData_X_ADDRESSValue: string
var AuthorizeNetData_X_ADDRESSSet = false
proc X_ADDRESS*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ADDRESSSet:
        AuthorizeNetData_X_ADDRESSSet = true
        AuthorizeNetData_X_ADDRESSValue = "x_address"
    AuthorizeNetData_X_ADDRESSValue

var AuthorizeNetData_X_CITYValue: string
var AuthorizeNetData_X_CITYSet = false
proc X_CITY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CITYSet:
        AuthorizeNetData_X_CITYSet = true
        AuthorizeNetData_X_CITYValue = "x_city"
    AuthorizeNetData_X_CITYValue

var AuthorizeNetData_X_STATEValue: string
var AuthorizeNetData_X_STATESet = false
proc X_STATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_STATESet:
        AuthorizeNetData_X_STATESet = true
        AuthorizeNetData_X_STATEValue = "x_state"
    AuthorizeNetData_X_STATEValue

var AuthorizeNetData_X_ZIPValue: string
var AuthorizeNetData_X_ZIPSet = false
proc X_ZIP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ZIPSet:
        AuthorizeNetData_X_ZIPSet = true
        AuthorizeNetData_X_ZIPValue = "x_zip"
    AuthorizeNetData_X_ZIPValue

var AuthorizeNetData_X_COUNTRYValue: string
var AuthorizeNetData_X_COUNTRYSet = false
proc X_COUNTRY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_COUNTRYSet:
        AuthorizeNetData_X_COUNTRYSet = true
        AuthorizeNetData_X_COUNTRYValue = "x_country"
    AuthorizeNetData_X_COUNTRYValue

var AuthorizeNetData_X_PHONEValue: string
var AuthorizeNetData_X_PHONESet = false
proc X_PHONE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_PHONESet:
        AuthorizeNetData_X_PHONESet = true
        AuthorizeNetData_X_PHONEValue = "x_phone"
    AuthorizeNetData_X_PHONEValue

var AuthorizeNetData_X_FAXValue: string
var AuthorizeNetData_X_FAXSet = false
proc X_FAX*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FAXSet:
        AuthorizeNetData_X_FAXSet = true
        AuthorizeNetData_X_FAXValue = "x_fax"
    AuthorizeNetData_X_FAXValue

var AuthorizeNetData_X_CUST_IDValue: string
var AuthorizeNetData_X_CUST_IDSet = false
proc X_CUST_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUST_IDSet:
        AuthorizeNetData_X_CUST_IDSet = true
        AuthorizeNetData_X_CUST_IDValue = "x_cust_id"
    AuthorizeNetData_X_CUST_IDValue

var AuthorizeNetData_X_CUSTOMER_IPValue: string
var AuthorizeNetData_X_CUSTOMER_IPSet = false
proc X_CUSTOMER_IP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUSTOMER_IPSet:
        AuthorizeNetData_X_CUSTOMER_IPSet = true
        AuthorizeNetData_X_CUSTOMER_IPValue = "x_customer_ip"
    AuthorizeNetData_X_CUSTOMER_IPValue

var AuthorizeNetData_X_CUSTOMER_TAX_IDValue: string
var AuthorizeNetData_X_CUSTOMER_TAX_IDSet = false
proc X_CUSTOMER_TAX_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CUSTOMER_TAX_IDSet:
        AuthorizeNetData_X_CUSTOMER_TAX_IDSet = true
        AuthorizeNetData_X_CUSTOMER_TAX_IDValue = "x_customer_tax_id"
    AuthorizeNetData_X_CUSTOMER_TAX_IDValue

var AuthorizeNetData_X_EMAIL_CUSTOMERValue: string
var AuthorizeNetData_X_EMAIL_CUSTOMERSet = false
proc X_EMAIL_CUSTOMER*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAIL_CUSTOMERSet:
        AuthorizeNetData_X_EMAIL_CUSTOMERSet = true
        AuthorizeNetData_X_EMAIL_CUSTOMERValue = "x_email_customer"
    AuthorizeNetData_X_EMAIL_CUSTOMERValue

var AuthorizeNetData_X_EMAILValue: string
var AuthorizeNetData_X_EMAILSet = false
proc X_EMAIL*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAILSet:
        AuthorizeNetData_X_EMAILSet = true
        AuthorizeNetData_X_EMAILValue = "x_email"
    AuthorizeNetData_X_EMAILValue

var AuthorizeNetData_X_EMAIL_MERCHANTValue: string
var AuthorizeNetData_X_EMAIL_MERCHANTSet = false
proc X_EMAIL_MERCHANT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EMAIL_MERCHANTSet:
        AuthorizeNetData_X_EMAIL_MERCHANTSet = true
        AuthorizeNetData_X_EMAIL_MERCHANTValue = "x_email_merchant"
    AuthorizeNetData_X_EMAIL_MERCHANTValue

var AuthorizeNetData_X_INVOICE_NUMValue: string
var AuthorizeNetData_X_INVOICE_NUMSet = false
proc X_INVOICE_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_INVOICE_NUMSet:
        AuthorizeNetData_X_INVOICE_NUMSet = true
        AuthorizeNetData_X_INVOICE_NUMValue = "x_invoice_num"
    AuthorizeNetData_X_INVOICE_NUMValue

var AuthorizeNetData_X_DESCRIPTIONValue: string
var AuthorizeNetData_X_DESCRIPTIONSet = false
proc X_DESCRIPTION*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DESCRIPTIONSet:
        AuthorizeNetData_X_DESCRIPTIONSet = true
        AuthorizeNetData_X_DESCRIPTIONValue = "x_description"
    AuthorizeNetData_X_DESCRIPTIONValue

var AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue: string
var AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet = false
proc X_SHIP_TO_FIRST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet:
        AuthorizeNetData_X_SHIP_TO_FIRST_NAMESet = true
        AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue = "x_ship_to_first_name"
    AuthorizeNetData_X_SHIP_TO_FIRST_NAMEValue

var AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue: string
var AuthorizeNetData_X_SHIP_TO_LAST_NAMESet = false
proc X_SHIP_TO_LAST_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_LAST_NAMESet:
        AuthorizeNetData_X_SHIP_TO_LAST_NAMESet = true
        AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue = "x_ship_to_last_name"
    AuthorizeNetData_X_SHIP_TO_LAST_NAMEValue

var AuthorizeNetData_X_SHIP_TO_COMPANYValue: string
var AuthorizeNetData_X_SHIP_TO_COMPANYSet = false
proc X_SHIP_TO_COMPANY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_COMPANYSet:
        AuthorizeNetData_X_SHIP_TO_COMPANYSet = true
        AuthorizeNetData_X_SHIP_TO_COMPANYValue = "x_ship_to_company"
    AuthorizeNetData_X_SHIP_TO_COMPANYValue

var AuthorizeNetData_X_SHIP_TO_ADDRESSValue: string
var AuthorizeNetData_X_SHIP_TO_ADDRESSSet = false
proc X_SHIP_TO_ADDRESS*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_ADDRESSSet:
        AuthorizeNetData_X_SHIP_TO_ADDRESSSet = true
        AuthorizeNetData_X_SHIP_TO_ADDRESSValue = "x_ship_to_address"
    AuthorizeNetData_X_SHIP_TO_ADDRESSValue

var AuthorizeNetData_X_SHIP_TO_CITYValue: string
var AuthorizeNetData_X_SHIP_TO_CITYSet = false
proc X_SHIP_TO_CITY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_CITYSet:
        AuthorizeNetData_X_SHIP_TO_CITYSet = true
        AuthorizeNetData_X_SHIP_TO_CITYValue = "x_ship_to_city"
    AuthorizeNetData_X_SHIP_TO_CITYValue

var AuthorizeNetData_X_SHIP_TO_STATEValue: string
var AuthorizeNetData_X_SHIP_TO_STATESet = false
proc X_SHIP_TO_STATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_STATESet:
        AuthorizeNetData_X_SHIP_TO_STATESet = true
        AuthorizeNetData_X_SHIP_TO_STATEValue = "x_ship_to_state"
    AuthorizeNetData_X_SHIP_TO_STATEValue

var AuthorizeNetData_X_SHIP_TO_ZIPValue: string
var AuthorizeNetData_X_SHIP_TO_ZIPSet = false
proc X_SHIP_TO_ZIP*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_ZIPSet:
        AuthorizeNetData_X_SHIP_TO_ZIPSet = true
        AuthorizeNetData_X_SHIP_TO_ZIPValue = "x_ship_to_zip"
    AuthorizeNetData_X_SHIP_TO_ZIPValue

var AuthorizeNetData_X_SHIP_TO_COUNTRYValue: string
var AuthorizeNetData_X_SHIP_TO_COUNTRYSet = false
proc X_SHIP_TO_COUNTRY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_SHIP_TO_COUNTRYSet:
        AuthorizeNetData_X_SHIP_TO_COUNTRYSet = true
        AuthorizeNetData_X_SHIP_TO_COUNTRYValue = "x_ship_to_country"
    AuthorizeNetData_X_SHIP_TO_COUNTRYValue

var AuthorizeNetData_X_AMOUNTValue: string
var AuthorizeNetData_X_AMOUNTSet = false
proc X_AMOUNT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_AMOUNTSet:
        AuthorizeNetData_X_AMOUNTSet = true
        AuthorizeNetData_X_AMOUNTValue = "x_amount"
    AuthorizeNetData_X_AMOUNTValue

var AuthorizeNetData_X_CURRENCY_CODEValue: string
var AuthorizeNetData_X_CURRENCY_CODESet = false
proc X_CURRENCY_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CURRENCY_CODESet:
        AuthorizeNetData_X_CURRENCY_CODESet = true
        AuthorizeNetData_X_CURRENCY_CODEValue = "x_currency_code"
    AuthorizeNetData_X_CURRENCY_CODEValue

var AuthorizeNetData_X_METHODValue: string
var AuthorizeNetData_X_METHODSet = false
proc X_METHOD*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_METHODSet:
        AuthorizeNetData_X_METHODSet = true
        AuthorizeNetData_X_METHODValue = "x_method"
    AuthorizeNetData_X_METHODValue

var AuthorizeNetData_X_TYPEValue: string
var AuthorizeNetData_X_TYPESet = false
proc X_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TYPESet:
        AuthorizeNetData_X_TYPESet = true
        AuthorizeNetData_X_TYPEValue = "x_type"
    AuthorizeNetData_X_TYPEValue

var AuthorizeNetData_X_RECURRING_BILLINGValue: string
var AuthorizeNetData_X_RECURRING_BILLINGSet = false
proc X_RECURRING_BILLING*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_RECURRING_BILLINGSet:
        AuthorizeNetData_X_RECURRING_BILLINGSet = true
        AuthorizeNetData_X_RECURRING_BILLINGValue = "x_recurring_billing"
    AuthorizeNetData_X_RECURRING_BILLINGValue

var AuthorizeNetData_X_BANK_ABA_CODEValue: string
var AuthorizeNetData_X_BANK_ABA_CODESet = false
proc X_BANK_ABA_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ABA_CODESet:
        AuthorizeNetData_X_BANK_ABA_CODESet = true
        AuthorizeNetData_X_BANK_ABA_CODEValue = "x_bank_aba_code"
    AuthorizeNetData_X_BANK_ABA_CODEValue

var AuthorizeNetData_X_BANK_ACCT_NUMValue: string
var AuthorizeNetData_X_BANK_ACCT_NUMSet = false
proc X_BANK_ACCT_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_NUMSet:
        AuthorizeNetData_X_BANK_ACCT_NUMSet = true
        AuthorizeNetData_X_BANK_ACCT_NUMValue = "x_bank_acct_num"
    AuthorizeNetData_X_BANK_ACCT_NUMValue

var AuthorizeNetData_X_BANK_ACCT_TYPEValue: string
var AuthorizeNetData_X_BANK_ACCT_TYPESet = false
proc X_BANK_ACCT_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_TYPESet:
        AuthorizeNetData_X_BANK_ACCT_TYPESet = true
        AuthorizeNetData_X_BANK_ACCT_TYPEValue = "x_bank_acct_type"
    AuthorizeNetData_X_BANK_ACCT_TYPEValue

var AuthorizeNetData_X_BANK_NAMEValue: string
var AuthorizeNetData_X_BANK_NAMESet = false
proc X_BANK_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_NAMESet:
        AuthorizeNetData_X_BANK_NAMESet = true
        AuthorizeNetData_X_BANK_NAMEValue = "x_bank_name"
    AuthorizeNetData_X_BANK_NAMEValue

var AuthorizeNetData_X_BANK_ACCT_NAMEValue: string
var AuthorizeNetData_X_BANK_ACCT_NAMESet = false
proc X_BANK_ACCT_NAME*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_BANK_ACCT_NAMESet:
        AuthorizeNetData_X_BANK_ACCT_NAMESet = true
        AuthorizeNetData_X_BANK_ACCT_NAMEValue = "x_bank_acct_name"
    AuthorizeNetData_X_BANK_ACCT_NAMEValue

var AuthorizeNetData_X_ECHECK_TYPEValue: string
var AuthorizeNetData_X_ECHECK_TYPESet = false
proc X_ECHECK_TYPE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_ECHECK_TYPESet:
        AuthorizeNetData_X_ECHECK_TYPESet = true
        AuthorizeNetData_X_ECHECK_TYPEValue = "x_echeck_type"
    AuthorizeNetData_X_ECHECK_TYPEValue

var AuthorizeNetData_X_CARD_NUMValue: string
var AuthorizeNetData_X_CARD_NUMSet = false
proc X_CARD_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CARD_NUMSet:
        AuthorizeNetData_X_CARD_NUMSet = true
        AuthorizeNetData_X_CARD_NUMValue = "x_card_num"
    AuthorizeNetData_X_CARD_NUMValue

var AuthorizeNetData_X_EXP_DATEValue: string
var AuthorizeNetData_X_EXP_DATESet = false
proc X_EXP_DATE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_EXP_DATESet:
        AuthorizeNetData_X_EXP_DATESet = true
        AuthorizeNetData_X_EXP_DATEValue = "x_exp_date"
    AuthorizeNetData_X_EXP_DATEValue

var AuthorizeNetData_X_CARD_CODEValue: string
var AuthorizeNetData_X_CARD_CODESet = false
proc X_CARD_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_CARD_CODESet:
        AuthorizeNetData_X_CARD_CODESet = true
        AuthorizeNetData_X_CARD_CODEValue = "x_card_code"
    AuthorizeNetData_X_CARD_CODEValue

var AuthorizeNetData_X_TRANS_IDValue: string
var AuthorizeNetData_X_TRANS_IDSet = false
proc X_TRANS_ID*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TRANS_IDSet:
        AuthorizeNetData_X_TRANS_IDSet = true
        AuthorizeNetData_X_TRANS_IDValue = "x_trans_id"
    AuthorizeNetData_X_TRANS_IDValue

var AuthorizeNetData_X_AUTH_CODEValue: string
var AuthorizeNetData_X_AUTH_CODESet = false
proc X_AUTH_CODE*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_AUTH_CODESet:
        AuthorizeNetData_X_AUTH_CODESet = true
        AuthorizeNetData_X_AUTH_CODEValue = "x_auth_code"
    AuthorizeNetData_X_AUTH_CODEValue

var AuthorizeNetData_X_PO_NUMValue: string
var AuthorizeNetData_X_PO_NUMSet = false
proc X_PO_NUM*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_PO_NUMSet:
        AuthorizeNetData_X_PO_NUMSet = true
        AuthorizeNetData_X_PO_NUMValue = "x_po_num"
    AuthorizeNetData_X_PO_NUMValue

var AuthorizeNetData_X_TAXValue: string
var AuthorizeNetData_X_TAXSet = false
proc X_TAX*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TAXSet:
        AuthorizeNetData_X_TAXSet = true
        AuthorizeNetData_X_TAXValue = "x_tax"
    AuthorizeNetData_X_TAXValue

var AuthorizeNetData_X_TAX_EXEMPTValue: string
var AuthorizeNetData_X_TAX_EXEMPTSet = false
proc X_TAX_EXEMPT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_TAX_EXEMPTSet:
        AuthorizeNetData_X_TAX_EXEMPTSet = true
        AuthorizeNetData_X_TAX_EXEMPTValue = "x_tax_exempt"
    AuthorizeNetData_X_TAX_EXEMPTValue

var AuthorizeNetData_X_FREIGHTValue: string
var AuthorizeNetData_X_FREIGHTSet = false
proc X_FREIGHT*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_FREIGHTSet:
        AuthorizeNetData_X_FREIGHTSet = true
        AuthorizeNetData_X_FREIGHTValue = "x_freight"
    AuthorizeNetData_X_FREIGHTValue

var AuthorizeNetData_X_DUTYValue: string
var AuthorizeNetData_X_DUTYSet = false
proc X_DUTY*(t: typedesc[AuthorizeNetData]): string =
    if not AuthorizeNetData_X_DUTYSet:
        AuthorizeNetData_X_DUTYSet = true
        AuthorizeNetData_X_DUTYValue = "x_duty"
    AuthorizeNetData_X_DUTYValue



proc initAuthorizeNetData*(this: AuthorizeNetData) =
        discard
        discard

proc newAuthorizeNetData*(): AuthorizeNetData =
    result = AuthorizeNetData()
    initAuthorizeNetData(result)

