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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo

{.warning[UnusedImport]: off.}
import allbinary_java

type
    EchoPaymentGatewayData* = ref object of JObject

proc newEchoPaymentGatewayData*(): EchoPaymentGatewayData
proc initEchoPaymentGatewayData*(this: EchoPaymentGatewayData)

var EchoPaymentGatewayData_TRANSACTION_TYPEValue: string
var EchoPaymentGatewayData_TRANSACTION_TYPESet = false
proc TRANSACTION_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_TRANSACTION_TYPESet:
        EchoPaymentGatewayData_TRANSACTION_TYPESet = true
        EchoPaymentGatewayData_TRANSACTION_TYPEValue = "transaction_type"
    EchoPaymentGatewayData_TRANSACTION_TYPEValue
proc `TRANSACTION_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_TRANSACTION_TYPESet = true
    EchoPaymentGatewayData_TRANSACTION_TYPEValue = value

var EchoPaymentGatewayData_MERCHANT_ECHO_IDValue: string
var EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = false
proc MERCHANT_ECHO_ID*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_ECHO_IDSet:
        EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = true
        EchoPaymentGatewayData_MERCHANT_ECHO_IDValue = "merchant_echo_id"
    EchoPaymentGatewayData_MERCHANT_ECHO_IDValue
proc `MERCHANT_ECHO_ID=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = true
    EchoPaymentGatewayData_MERCHANT_ECHO_IDValue = value

var EchoPaymentGatewayData_ORDER_TYPEValue: string
var EchoPaymentGatewayData_ORDER_TYPESet = false
proc ORDER_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORDER_TYPESet:
        EchoPaymentGatewayData_ORDER_TYPESet = true
        EchoPaymentGatewayData_ORDER_TYPEValue = "order_type"
    EchoPaymentGatewayData_ORDER_TYPEValue
proc `ORDER_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORDER_TYPESet = true
    EchoPaymentGatewayData_ORDER_TYPEValue = value

var EchoPaymentGatewayData_MERCHANT_PINValue: string
var EchoPaymentGatewayData_MERCHANT_PINSet = false
proc MERCHANT_PIN*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_PINSet:
        EchoPaymentGatewayData_MERCHANT_PINSet = true
        EchoPaymentGatewayData_MERCHANT_PINValue = "merchant_pin"
    EchoPaymentGatewayData_MERCHANT_PINValue
proc `MERCHANT_PIN=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_PINSet = true
    EchoPaymentGatewayData_MERCHANT_PINValue = value

var EchoPaymentGatewayData_ISP_ECHO_IDValue: string
var EchoPaymentGatewayData_ISP_ECHO_IDSet = false
proc ISP_ECHO_ID*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ISP_ECHO_IDSet:
        EchoPaymentGatewayData_ISP_ECHO_IDSet = true
        EchoPaymentGatewayData_ISP_ECHO_IDValue = "isp_echo_id"
    EchoPaymentGatewayData_ISP_ECHO_IDValue
proc `ISP_ECHO_ID=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ISP_ECHO_IDSet = true
    EchoPaymentGatewayData_ISP_ECHO_IDValue = value

var EchoPaymentGatewayData_ISP_PINValue: string
var EchoPaymentGatewayData_ISP_PINSet = false
proc ISP_PIN*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ISP_PINSet:
        EchoPaymentGatewayData_ISP_PINSet = true
        EchoPaymentGatewayData_ISP_PINValue = "isp_pin"
    EchoPaymentGatewayData_ISP_PINValue
proc `ISP_PIN=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ISP_PINSet = true
    EchoPaymentGatewayData_ISP_PINValue = value

var EchoPaymentGatewayData_BILLING_IP_ADDRESSValue: string
var EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = false
proc BILLING_IP_ADDRESS*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_IP_ADDRESSSet:
        EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = true
        EchoPaymentGatewayData_BILLING_IP_ADDRESSValue = "billing_ip_address"
    EchoPaymentGatewayData_BILLING_IP_ADDRESSValue
proc `BILLING_IP_ADDRESS=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = true
    EchoPaymentGatewayData_BILLING_IP_ADDRESSValue = value

var EchoPaymentGatewayData_MERCHANT_EMAILValue: string
var EchoPaymentGatewayData_MERCHANT_EMAILSet = false
proc MERCHANT_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_EMAILSet:
        EchoPaymentGatewayData_MERCHANT_EMAILSet = true
        EchoPaymentGatewayData_MERCHANT_EMAILValue = "merchant_email"
    EchoPaymentGatewayData_MERCHANT_EMAILValue
proc `MERCHANT_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_EMAILSet = true
    EchoPaymentGatewayData_MERCHANT_EMAILValue = value

var EchoPaymentGatewayData_AUTHORIZATIONValue: string
var EchoPaymentGatewayData_AUTHORIZATIONSet = false
proc AUTHORIZATION*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_AUTHORIZATIONSet:
        EchoPaymentGatewayData_AUTHORIZATIONSet = true
        EchoPaymentGatewayData_AUTHORIZATIONValue = "authorization"
    EchoPaymentGatewayData_AUTHORIZATIONValue
proc `AUTHORIZATION=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_AUTHORIZATIONSet = true
    EchoPaymentGatewayData_AUTHORIZATIONValue = value

var EchoPaymentGatewayData_BILLING_PREFIXValue: string
var EchoPaymentGatewayData_BILLING_PREFIXSet = false
proc BILLING_PREFIX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_PREFIXSet:
        EchoPaymentGatewayData_BILLING_PREFIXSet = true
        EchoPaymentGatewayData_BILLING_PREFIXValue = "billing_prefix"
    EchoPaymentGatewayData_BILLING_PREFIXValue
proc `BILLING_PREFIX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_PREFIXSet = true
    EchoPaymentGatewayData_BILLING_PREFIXValue = value

var EchoPaymentGatewayData_BILLING_NAMEValue: string
var EchoPaymentGatewayData_BILLING_NAMESet = false
proc BILLING_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_NAMESet:
        EchoPaymentGatewayData_BILLING_NAMESet = true
        EchoPaymentGatewayData_BILLING_NAMEValue = "billing_name"
    EchoPaymentGatewayData_BILLING_NAMEValue
proc `BILLING_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_NAMESet = true
    EchoPaymentGatewayData_BILLING_NAMEValue = value

var EchoPaymentGatewayData_BILLING_FIRST_NAMEValue: string
var EchoPaymentGatewayData_BILLING_FIRST_NAMESet = false
proc BILLING_FIRST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_FIRST_NAMESet:
        EchoPaymentGatewayData_BILLING_FIRST_NAMESet = true
        EchoPaymentGatewayData_BILLING_FIRST_NAMEValue = "billing_first_name"
    EchoPaymentGatewayData_BILLING_FIRST_NAMEValue
proc `BILLING_FIRST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_FIRST_NAMESet = true
    EchoPaymentGatewayData_BILLING_FIRST_NAMEValue = value

var EchoPaymentGatewayData_BILLING_LAST_NAMEValue: string
var EchoPaymentGatewayData_BILLING_LAST_NAMESet = false
proc BILLING_LAST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_LAST_NAMESet:
        EchoPaymentGatewayData_BILLING_LAST_NAMESet = true
        EchoPaymentGatewayData_BILLING_LAST_NAMEValue = "billing_last_name"
    EchoPaymentGatewayData_BILLING_LAST_NAMEValue
proc `BILLING_LAST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_LAST_NAMESet = true
    EchoPaymentGatewayData_BILLING_LAST_NAMEValue = value

var EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue: string
var EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = false
proc BILLING_COMPANY_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_COMPANY_NAMESet:
        EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = true
        EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue = "billing_company_name"
    EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue
proc `BILLING_COMPANY_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = true
    EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue = value

var EchoPaymentGatewayData_BILLING_ADDRESS1Value: string
var EchoPaymentGatewayData_BILLING_ADDRESS1Set = false
proc BILLING_ADDRESS1*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ADDRESS1Set:
        EchoPaymentGatewayData_BILLING_ADDRESS1Set = true
        EchoPaymentGatewayData_BILLING_ADDRESS1Value = "billing_address1"
    EchoPaymentGatewayData_BILLING_ADDRESS1Value
proc `BILLING_ADDRESS1=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ADDRESS1Set = true
    EchoPaymentGatewayData_BILLING_ADDRESS1Value = value

var EchoPaymentGatewayData_BILLING_ADDRESS2Value: string
var EchoPaymentGatewayData_BILLING_ADDRESS2Set = false
proc BILLING_ADDRESS2*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ADDRESS2Set:
        EchoPaymentGatewayData_BILLING_ADDRESS2Set = true
        EchoPaymentGatewayData_BILLING_ADDRESS2Value = "billing_address2"
    EchoPaymentGatewayData_BILLING_ADDRESS2Value
proc `BILLING_ADDRESS2=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ADDRESS2Set = true
    EchoPaymentGatewayData_BILLING_ADDRESS2Value = value

var EchoPaymentGatewayData_BILLING_CITYValue: string
var EchoPaymentGatewayData_BILLING_CITYSet = false
proc BILLING_CITY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_CITYSet:
        EchoPaymentGatewayData_BILLING_CITYSet = true
        EchoPaymentGatewayData_BILLING_CITYValue = "billing_city"
    EchoPaymentGatewayData_BILLING_CITYValue
proc `BILLING_CITY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_CITYSet = true
    EchoPaymentGatewayData_BILLING_CITYValue = value

var EchoPaymentGatewayData_BILLING_STATEValue: string
var EchoPaymentGatewayData_BILLING_STATESet = false
proc BILLING_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_STATESet:
        EchoPaymentGatewayData_BILLING_STATESet = true
        EchoPaymentGatewayData_BILLING_STATEValue = "billing_state"
    EchoPaymentGatewayData_BILLING_STATEValue
proc `BILLING_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_STATESet = true
    EchoPaymentGatewayData_BILLING_STATEValue = value

var EchoPaymentGatewayData_BILLING_ZIPValue: string
var EchoPaymentGatewayData_BILLING_ZIPSet = false
proc BILLING_ZIP*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ZIPSet:
        EchoPaymentGatewayData_BILLING_ZIPSet = true
        EchoPaymentGatewayData_BILLING_ZIPValue = "billing_zip"
    EchoPaymentGatewayData_BILLING_ZIPValue
proc `BILLING_ZIP=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ZIPSet = true
    EchoPaymentGatewayData_BILLING_ZIPValue = value

var EchoPaymentGatewayData_BILLING_COUNTRYValue: string
var EchoPaymentGatewayData_BILLING_COUNTRYSet = false
proc BILLING_COUNTRY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_COUNTRYSet:
        EchoPaymentGatewayData_BILLING_COUNTRYSet = true
        EchoPaymentGatewayData_BILLING_COUNTRYValue = "billing_country"
    EchoPaymentGatewayData_BILLING_COUNTRYValue
proc `BILLING_COUNTRY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_COUNTRYSet = true
    EchoPaymentGatewayData_BILLING_COUNTRYValue = value

var EchoPaymentGatewayData_BILLING_PHONEValue: string
var EchoPaymentGatewayData_BILLING_PHONESet = false
proc BILLING_PHONE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_PHONESet:
        EchoPaymentGatewayData_BILLING_PHONESet = true
        EchoPaymentGatewayData_BILLING_PHONEValue = "billing_phone"
    EchoPaymentGatewayData_BILLING_PHONEValue
proc `BILLING_PHONE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_PHONESet = true
    EchoPaymentGatewayData_BILLING_PHONEValue = value

var EchoPaymentGatewayData_BILLING_FAXValue: string
var EchoPaymentGatewayData_BILLING_FAXSet = false
proc BILLING_FAX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_FAXSet:
        EchoPaymentGatewayData_BILLING_FAXSet = true
        EchoPaymentGatewayData_BILLING_FAXValue = "billing_fax"
    EchoPaymentGatewayData_BILLING_FAXValue
proc `BILLING_FAX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_FAXSet = true
    EchoPaymentGatewayData_BILLING_FAXValue = value

var EchoPaymentGatewayData_BILLING_EMAILValue: string
var EchoPaymentGatewayData_BILLING_EMAILSet = false
proc BILLING_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_EMAILSet:
        EchoPaymentGatewayData_BILLING_EMAILSet = true
        EchoPaymentGatewayData_BILLING_EMAILValue = "billing_email"
    EchoPaymentGatewayData_BILLING_EMAILValue
proc `BILLING_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_EMAILSet = true
    EchoPaymentGatewayData_BILLING_EMAILValue = value

var EchoPaymentGatewayData_CC_NUMBERValue: string
var EchoPaymentGatewayData_CC_NUMBERSet = false
proc CC_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CC_NUMBERSet:
        EchoPaymentGatewayData_CC_NUMBERSet = true
        EchoPaymentGatewayData_CC_NUMBERValue = "cc_number"
    EchoPaymentGatewayData_CC_NUMBERValue
proc `CC_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CC_NUMBERSet = true
    EchoPaymentGatewayData_CC_NUMBERValue = value

var EchoPaymentGatewayData_CCEXP_MONTHValue: string
var EchoPaymentGatewayData_CCEXP_MONTHSet = false
proc CCEXP_MONTH*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CCEXP_MONTHSet:
        EchoPaymentGatewayData_CCEXP_MONTHSet = true
        EchoPaymentGatewayData_CCEXP_MONTHValue = "ccexp_month"
    EchoPaymentGatewayData_CCEXP_MONTHValue
proc `CCEXP_MONTH=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CCEXP_MONTHSet = true
    EchoPaymentGatewayData_CCEXP_MONTHValue = value

var EchoPaymentGatewayData_CCEXP_YEARValue: string
var EchoPaymentGatewayData_CCEXP_YEARSet = false
proc CCEXP_YEAR*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CCEXP_YEARSet:
        EchoPaymentGatewayData_CCEXP_YEARSet = true
        EchoPaymentGatewayData_CCEXP_YEARValue = "ccexp_year"
    EchoPaymentGatewayData_CCEXP_YEARValue
proc `CCEXP_YEAR=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CCEXP_YEARSet = true
    EchoPaymentGatewayData_CCEXP_YEARValue = value

var EchoPaymentGatewayData_CNP_RECURRINGValue: string
var EchoPaymentGatewayData_CNP_RECURRINGSet = false
proc CNP_RECURRING*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CNP_RECURRINGSet:
        EchoPaymentGatewayData_CNP_RECURRINGSet = true
        EchoPaymentGatewayData_CNP_RECURRINGValue = "cnp_recurring"
    EchoPaymentGatewayData_CNP_RECURRINGValue
proc `CNP_RECURRING=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CNP_RECURRINGSet = true
    EchoPaymentGatewayData_CNP_RECURRINGValue = value

var EchoPaymentGatewayData_cnp_securityValue: string
var EchoPaymentGatewayData_cnp_securitySet = false
proc cnp_security*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_cnp_securitySet:
        EchoPaymentGatewayData_cnp_securitySet = true
        EchoPaymentGatewayData_cnp_securityValue = "cnp_security"
    EchoPaymentGatewayData_cnp_securityValue
proc `cnp_security=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_cnp_securitySet = true
    EchoPaymentGatewayData_cnp_securityValue = value

var EchoPaymentGatewayData_COUNTERValue: string
var EchoPaymentGatewayData_COUNTERSet = false
proc COUNTER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_COUNTERSet:
        EchoPaymentGatewayData_COUNTERSet = true
        EchoPaymentGatewayData_COUNTERValue = "counter"
    EchoPaymentGatewayData_COUNTERValue
proc `COUNTER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_COUNTERSet = true
    EchoPaymentGatewayData_COUNTERValue = value

var EchoPaymentGatewayData_DEBUGValue: string
var EchoPaymentGatewayData_DEBUGSet = false
proc DEBUG*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_DEBUGSet:
        EchoPaymentGatewayData_DEBUGSet = true
        EchoPaymentGatewayData_DEBUGValue = "debug"
    EchoPaymentGatewayData_DEBUGValue
proc `DEBUG=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_DEBUGSet = true
    EchoPaymentGatewayData_DEBUGValue = value

var EchoPaymentGatewayData_EC_ACCOUNTValue: string
var EchoPaymentGatewayData_EC_ACCOUNTSet = false
proc EC_ACCOUNT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ACCOUNTSet:
        EchoPaymentGatewayData_EC_ACCOUNTSet = true
        EchoPaymentGatewayData_EC_ACCOUNTValue = "ec_account"
    EchoPaymentGatewayData_EC_ACCOUNTValue
proc `EC_ACCOUNT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ACCOUNTSet = true
    EchoPaymentGatewayData_EC_ACCOUNTValue = value

var EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue: string
var EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = false
proc EC_ACCOUNT_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ACCOUNT_TYPESet:
        EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = true
        EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue = "ec_account_type"
    EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue
proc `EC_ACCOUNT_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = true
    EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue = value

var EchoPaymentGatewayData_EC_ADDRESS1Value: string
var EchoPaymentGatewayData_EC_ADDRESS1Set = false
proc EC_ADDRESS1*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ADDRESS1Set:
        EchoPaymentGatewayData_EC_ADDRESS1Set = true
        EchoPaymentGatewayData_EC_ADDRESS1Value = "ec_address1"
    EchoPaymentGatewayData_EC_ADDRESS1Value
proc `EC_ADDRESS1=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ADDRESS1Set = true
    EchoPaymentGatewayData_EC_ADDRESS1Value = value

var EchoPaymentGatewayData_EC_ADDRESS2Value: string
var EchoPaymentGatewayData_EC_ADDRESS2Set = false
proc EC_ADDRESS2*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ADDRESS2Set:
        EchoPaymentGatewayData_EC_ADDRESS2Set = true
        EchoPaymentGatewayData_EC_ADDRESS2Value = "ec_address2"
    EchoPaymentGatewayData_EC_ADDRESS2Value
proc `EC_ADDRESS2=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ADDRESS2Set = true
    EchoPaymentGatewayData_EC_ADDRESS2Value = value

var EchoPaymentGatewayData_EC_BANK_NAMEValue: string
var EchoPaymentGatewayData_EC_BANK_NAMESet = false
proc EC_BANK_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_BANK_NAMESet:
        EchoPaymentGatewayData_EC_BANK_NAMESet = true
        EchoPaymentGatewayData_EC_BANK_NAMEValue = "ec_bank_name"
    EchoPaymentGatewayData_EC_BANK_NAMEValue
proc `EC_BANK_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_BANK_NAMESet = true
    EchoPaymentGatewayData_EC_BANK_NAMEValue = value

var EchoPaymentGatewayData_EC_CITYValue: string
var EchoPaymentGatewayData_EC_CITYSet = false
proc EC_CITY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_CITYSet:
        EchoPaymentGatewayData_EC_CITYSet = true
        EchoPaymentGatewayData_EC_CITYValue = "ec_city"
    EchoPaymentGatewayData_EC_CITYValue
proc `EC_CITY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_CITYSet = true
    EchoPaymentGatewayData_EC_CITYValue = value

var EchoPaymentGatewayData_EC_EMAILValue: string
var EchoPaymentGatewayData_EC_EMAILSet = false
proc EC_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_EMAILSet:
        EchoPaymentGatewayData_EC_EMAILSet = true
        EchoPaymentGatewayData_EC_EMAILValue = "ec_email"
    EchoPaymentGatewayData_EC_EMAILValue
proc `EC_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_EMAILSet = true
    EchoPaymentGatewayData_EC_EMAILValue = value

var EchoPaymentGatewayData_EC_FIRST_NAMEValue: string
var EchoPaymentGatewayData_EC_FIRST_NAMESet = false
proc EC_FIRST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_FIRST_NAMESet:
        EchoPaymentGatewayData_EC_FIRST_NAMESet = true
        EchoPaymentGatewayData_EC_FIRST_NAMEValue = "ec_first_name"
    EchoPaymentGatewayData_EC_FIRST_NAMEValue
proc `EC_FIRST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_FIRST_NAMESet = true
    EchoPaymentGatewayData_EC_FIRST_NAMEValue = value

var EchoPaymentGatewayData_EC_ID_COUNTRYValue: string
var EchoPaymentGatewayData_EC_ID_COUNTRYSet = false
proc EC_ID_COUNTRY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_COUNTRYSet:
        EchoPaymentGatewayData_EC_ID_COUNTRYSet = true
        EchoPaymentGatewayData_EC_ID_COUNTRYValue = "ec_id_country"
    EchoPaymentGatewayData_EC_ID_COUNTRYValue
proc `EC_ID_COUNTRY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_COUNTRYSet = true
    EchoPaymentGatewayData_EC_ID_COUNTRYValue = value

var EchoPaymentGatewayData_EC_ID_EXP_MMValue: string
var EchoPaymentGatewayData_EC_ID_EXP_MMSet = false
proc EC_ID_EXP_MM*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_MMSet:
        EchoPaymentGatewayData_EC_ID_EXP_MMSet = true
        EchoPaymentGatewayData_EC_ID_EXP_MMValue = "ec_id_exp_mm"
    EchoPaymentGatewayData_EC_ID_EXP_MMValue
proc `EC_ID_EXP_MM=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_MMSet = true
    EchoPaymentGatewayData_EC_ID_EXP_MMValue = value

var EchoPaymentGatewayData_EC_ID_EXP_DDValue: string
var EchoPaymentGatewayData_EC_ID_EXP_DDSet = false
proc EC_ID_EXP_DD*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_DDSet:
        EchoPaymentGatewayData_EC_ID_EXP_DDSet = true
        EchoPaymentGatewayData_EC_ID_EXP_DDValue = "ec_id_exp_dd"
    EchoPaymentGatewayData_EC_ID_EXP_DDValue
proc `EC_ID_EXP_DD=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_DDSet = true
    EchoPaymentGatewayData_EC_ID_EXP_DDValue = value

var EchoPaymentGatewayData_EC_ID_EXP_YYValue: string
var EchoPaymentGatewayData_EC_ID_EXP_YYSet = false
proc EC_ID_EXP_YY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_YYSet:
        EchoPaymentGatewayData_EC_ID_EXP_YYSet = true
        EchoPaymentGatewayData_EC_ID_EXP_YYValue = "ec_id_exp_yy"
    EchoPaymentGatewayData_EC_ID_EXP_YYValue
proc `EC_ID_EXP_YY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_YYSet = true
    EchoPaymentGatewayData_EC_ID_EXP_YYValue = value

var EchoPaymentGatewayData_EC_ID_NUMBERValue: string
var EchoPaymentGatewayData_EC_ID_NUMBERSet = false
proc EC_ID_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_NUMBERSet:
        EchoPaymentGatewayData_EC_ID_NUMBERSet = true
        EchoPaymentGatewayData_EC_ID_NUMBERValue = "ec_id_number"
    EchoPaymentGatewayData_EC_ID_NUMBERValue
proc `EC_ID_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_NUMBERSet = true
    EchoPaymentGatewayData_EC_ID_NUMBERValue = value

var EchoPaymentGatewayData_EC_ID_STATEValue: string
var EchoPaymentGatewayData_EC_ID_STATESet = false
proc EC_ID_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_STATESet:
        EchoPaymentGatewayData_EC_ID_STATESet = true
        EchoPaymentGatewayData_EC_ID_STATEValue = "ec_id_state"
    EchoPaymentGatewayData_EC_ID_STATEValue
proc `EC_ID_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_STATESet = true
    EchoPaymentGatewayData_EC_ID_STATEValue = value

var EchoPaymentGatewayData_EC_ID_TYPEValue: string
var EchoPaymentGatewayData_EC_ID_TYPESet = false
proc EC_ID_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_TYPESet:
        EchoPaymentGatewayData_EC_ID_TYPESet = true
        EchoPaymentGatewayData_EC_ID_TYPEValue = "ec_id_type"
    EchoPaymentGatewayData_EC_ID_TYPEValue
proc `EC_ID_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_TYPESet = true
    EchoPaymentGatewayData_EC_ID_TYPEValue = value

var EchoPaymentGatewayData_EC_LAST_NAMEValue: string
var EchoPaymentGatewayData_EC_LAST_NAMESet = false
proc EC_LAST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LAST_NAMESet:
        EchoPaymentGatewayData_EC_LAST_NAMESet = true
        EchoPaymentGatewayData_EC_LAST_NAMEValue = "ec_last_name"
    EchoPaymentGatewayData_EC_LAST_NAMEValue
proc `EC_LAST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LAST_NAMESet = true
    EchoPaymentGatewayData_EC_LAST_NAMEValue = value

var EchoPaymentGatewayData_EC_BUSINESS_NAMEValue: string
var EchoPaymentGatewayData_EC_BUSINESS_NAMESet = false
proc EC_BUSINESS_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_BUSINESS_NAMESet:
        EchoPaymentGatewayData_EC_BUSINESS_NAMESet = true
        EchoPaymentGatewayData_EC_BUSINESS_NAMEValue = "ec_BUSINESS_NAME"
    EchoPaymentGatewayData_EC_BUSINESS_NAMEValue
proc `EC_BUSINESS_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_BUSINESS_NAMESet = true
    EchoPaymentGatewayData_EC_BUSINESS_NAMEValue = value

var EchoPaymentGatewayData_EC_LICENSE_NUMBERValue: string
var EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = false
proc EC_LICENSE_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LICENSE_NUMBERSet:
        EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = true
        EchoPaymentGatewayData_EC_LICENSE_NUMBERValue = "ec_LICENSE_NUMBER"
    EchoPaymentGatewayData_EC_LICENSE_NUMBERValue
proc `EC_LICENSE_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = true
    EchoPaymentGatewayData_EC_LICENSE_NUMBERValue = value

var EchoPaymentGatewayData_EC_LICENSE_STATEValue: string
var EchoPaymentGatewayData_EC_LICENSE_STATESet = false
proc EC_LICENSE_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LICENSE_STATESet:
        EchoPaymentGatewayData_EC_LICENSE_STATESet = true
        EchoPaymentGatewayData_EC_LICENSE_STATEValue = "ec_LICENSE_STATE"
    EchoPaymentGatewayData_EC_LICENSE_STATEValue
proc `EC_LICENSE_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LICENSE_STATESet = true
    EchoPaymentGatewayData_EC_LICENSE_STATEValue = value

var EchoPaymentGatewayData_EC_MERCHANT_REFValue: string
var EchoPaymentGatewayData_EC_MERCHANT_REFSet = false
proc EC_MERCHANT_REF*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_MERCHANT_REFSet:
        EchoPaymentGatewayData_EC_MERCHANT_REFSet = true
        EchoPaymentGatewayData_EC_MERCHANT_REFValue = "ec_MERCHANT_REF"
    EchoPaymentGatewayData_EC_MERCHANT_REFValue
proc `EC_MERCHANT_REF=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_MERCHANT_REFSet = true
    EchoPaymentGatewayData_EC_MERCHANT_REFValue = value

var EchoPaymentGatewayData_EC_NBDS_CODEValue: string
var EchoPaymentGatewayData_EC_NBDS_CODESet = false
proc EC_NBDS_CODE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_NBDS_CODESet:
        EchoPaymentGatewayData_EC_NBDS_CODESet = true
        EchoPaymentGatewayData_EC_NBDS_CODEValue = "ec_NBDS_CODE"
    EchoPaymentGatewayData_EC_NBDS_CODEValue
proc `EC_NBDS_CODE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_NBDS_CODESet = true
    EchoPaymentGatewayData_EC_NBDS_CODEValue = value

var EchoPaymentGatewayData_EC_OTHER_NAMEValue: string
var EchoPaymentGatewayData_EC_OTHER_NAMESet = false
proc EC_OTHER_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_OTHER_NAMESet:
        EchoPaymentGatewayData_EC_OTHER_NAMESet = true
        EchoPaymentGatewayData_EC_OTHER_NAMEValue = "ec_other_name"
    EchoPaymentGatewayData_EC_OTHER_NAMEValue
proc `EC_OTHER_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_OTHER_NAMESet = true
    EchoPaymentGatewayData_EC_OTHER_NAMEValue = value

var EchoPaymentGatewayData_EC_PAYEEValue: string
var EchoPaymentGatewayData_EC_PAYEESet = false
proc EC_PAYEE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_PAYEESet:
        EchoPaymentGatewayData_EC_PAYEESet = true
        EchoPaymentGatewayData_EC_PAYEEValue = "ec_payee"
    EchoPaymentGatewayData_EC_PAYEEValue
proc `EC_PAYEE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_PAYEESet = true
    EchoPaymentGatewayData_EC_PAYEEValue = value

var EchoPaymentGatewayData_EC_PAYMENT_TYPEValue: string
var EchoPaymentGatewayData_EC_PAYMENT_TYPESet = false
proc EC_PAYMENT_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_PAYMENT_TYPESet:
        EchoPaymentGatewayData_EC_PAYMENT_TYPESet = true
        EchoPaymentGatewayData_EC_PAYMENT_TYPEValue = "ec_payment_type"
    EchoPaymentGatewayData_EC_PAYMENT_TYPEValue
proc `EC_PAYMENT_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_PAYMENT_TYPESet = true
    EchoPaymentGatewayData_EC_PAYMENT_TYPEValue = value

var EchoPaymentGatewayData_EC_RTValue: string
var EchoPaymentGatewayData_EC_RTSet = false
proc EC_RT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_RTSet:
        EchoPaymentGatewayData_EC_RTSet = true
        EchoPaymentGatewayData_EC_RTValue = "ec_rt"
    EchoPaymentGatewayData_EC_RTValue
proc `EC_RT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_RTSet = true
    EchoPaymentGatewayData_EC_RTValue = value

var EchoPaymentGatewayData_EC_SERIAL_NUMBERValue: string
var EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = false
proc EC_SERIAL_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_SERIAL_NUMBERSet:
        EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = true
        EchoPaymentGatewayData_EC_SERIAL_NUMBERValue = "ec_serial_number"
    EchoPaymentGatewayData_EC_SERIAL_NUMBERValue
proc `EC_SERIAL_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = true
    EchoPaymentGatewayData_EC_SERIAL_NUMBERValue = value

var EchoPaymentGatewayData_EC_STATEValue: string
var EchoPaymentGatewayData_EC_STATESet = false
proc EC_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_STATESet:
        EchoPaymentGatewayData_EC_STATESet = true
        EchoPaymentGatewayData_EC_STATEValue = "ec_state"
    EchoPaymentGatewayData_EC_STATEValue
proc `EC_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_STATESet = true
    EchoPaymentGatewayData_EC_STATEValue = value

var EchoPaymentGatewayData_EC_TRANSACTION_DTValue: string
var EchoPaymentGatewayData_EC_TRANSACTION_DTSet = false
proc EC_TRANSACTION_DT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_TRANSACTION_DTSet:
        EchoPaymentGatewayData_EC_TRANSACTION_DTSet = true
        EchoPaymentGatewayData_EC_TRANSACTION_DTValue = "ec_transaction_dt"
    EchoPaymentGatewayData_EC_TRANSACTION_DTValue
proc `EC_TRANSACTION_DT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_TRANSACTION_DTSet = true
    EchoPaymentGatewayData_EC_TRANSACTION_DTValue = value

var EchoPaymentGatewayData_EC_ZIPValue: string
var EchoPaymentGatewayData_EC_ZIPSet = false
proc EC_ZIP*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ZIPSet:
        EchoPaymentGatewayData_EC_ZIPSet = true
        EchoPaymentGatewayData_EC_ZIPValue = "ec_zip"
    EchoPaymentGatewayData_EC_ZIPValue
proc `EC_ZIP=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ZIPSet = true
    EchoPaymentGatewayData_EC_ZIPValue = value

var EchoPaymentGatewayData_GRAND_TOTALValue: string
var EchoPaymentGatewayData_GRAND_TOTALSet = false
proc GRAND_TOTAL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_GRAND_TOTALSet:
        EchoPaymentGatewayData_GRAND_TOTALSet = true
        EchoPaymentGatewayData_GRAND_TOTALValue = "grand_total"
    EchoPaymentGatewayData_GRAND_TOTALValue
proc `GRAND_TOTAL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_GRAND_TOTALSet = true
    EchoPaymentGatewayData_GRAND_TOTALValue = value

var EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue: string
var EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = false
proc MERCHANT_TRACE_NBR*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet:
        EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = true
        EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue = "merchant_trace_nbr"
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue
proc `MERCHANT_TRACE_NBR=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = true
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue = value

var EchoPaymentGatewayData_ORDER_NUMBERValue: string
var EchoPaymentGatewayData_ORDER_NUMBERSet = false
proc ORDER_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORDER_NUMBERSet:
        EchoPaymentGatewayData_ORDER_NUMBERSet = true
        EchoPaymentGatewayData_ORDER_NUMBERValue = "order_number"
    EchoPaymentGatewayData_ORDER_NUMBERValue
proc `ORDER_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORDER_NUMBERSet = true
    EchoPaymentGatewayData_ORDER_NUMBERValue = value

var EchoPaymentGatewayData_ORIGINAL_AMOUNTValue: string
var EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = false
proc ORIGINAL_AMOUNT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_AMOUNTSet:
        EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = true
        EchoPaymentGatewayData_ORIGINAL_AMOUNTValue = "original_amount"
    EchoPaymentGatewayData_ORIGINAL_AMOUNTValue
proc `ORIGINAL_AMOUNT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = true
    EchoPaymentGatewayData_ORIGINAL_AMOUNTValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = false
proc ORIGINAL_TRANDATE_MM*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = true
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue = "original_trandate_mm"
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue
proc `ORIGINAL_TRANDATE_MM=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = false
proc ORIGINAL_TRANDATE_DD*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = true
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue = "original_trandate_dd"
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue
proc `ORIGINAL_TRANDATE_DD=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = false
proc ORIGINAL_TRANDATE_YYYY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = true
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue = "original_trandate_yyyy"
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue
proc `ORIGINAL_TRANDATE_YYYY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue = value

var EchoPaymentGatewayData_ORIGINAL_REFERENCEValue: string
var EchoPaymentGatewayData_ORIGINAL_REFERENCESet = false
proc ORIGINAL_REFERENCE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_REFERENCESet:
        EchoPaymentGatewayData_ORIGINAL_REFERENCESet = true
        EchoPaymentGatewayData_ORIGINAL_REFERENCEValue = "original_reference"
    EchoPaymentGatewayData_ORIGINAL_REFERENCEValue
proc `ORIGINAL_REFERENCE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_REFERENCESet = true
    EchoPaymentGatewayData_ORIGINAL_REFERENCEValue = value

var EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue: string
var EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = false
proc PRODUCT_DESCRIPTION*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet:
        EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = true
        EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue = "product_description"
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue
proc `PRODUCT_DESCRIPTION=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = true
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue = value

var EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue: string
var EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = false
proc PURCHASE_ORDER_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet:
        EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = true
        EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue = "purchase_order_number"
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue
proc `PURCHASE_ORDER_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = true
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue = value

var EchoPaymentGatewayData_SALES_TAXValue: string
var EchoPaymentGatewayData_SALES_TAXSet = false
proc SALES_TAX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_SALES_TAXSet:
        EchoPaymentGatewayData_SALES_TAXSet = true
        EchoPaymentGatewayData_SALES_TAXValue = "sales_tax"
    EchoPaymentGatewayData_SALES_TAXValue
proc `SALES_TAX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_SALES_TAXSet = true
    EchoPaymentGatewayData_SALES_TAXValue = value



proc initEchoPaymentGatewayData*(this: EchoPaymentGatewayData) =
        discard
        discard

proc newEchoPaymentGatewayData*(): EchoPaymentGatewayData =
    result = EchoPaymentGatewayData()
    initEchoPaymentGatewayData(result)

