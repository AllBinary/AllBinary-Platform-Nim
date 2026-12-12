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
var EchoPaymentGatewayData_TRANSACTION_TYPEFailed = false
proc TRANSACTION_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_TRANSACTION_TYPESet:
        EchoPaymentGatewayData_TRANSACTION_TYPESet = true
        try:
            EchoPaymentGatewayData_TRANSACTION_TYPEValue = "transaction_type"
        except JException:
            EchoPaymentGatewayData_TRANSACTION_TYPEFailed = true
            raise
    elif EchoPaymentGatewayData_TRANSACTION_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_TRANSACTION_TYPEValue
proc `TRANSACTION_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_TRANSACTION_TYPESet = true
    EchoPaymentGatewayData_TRANSACTION_TYPEValue = value

var EchoPaymentGatewayData_MERCHANT_ECHO_IDValue: string
var EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = false
var EchoPaymentGatewayData_MERCHANT_ECHO_IDFailed = false
proc MERCHANT_ECHO_ID*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_ECHO_IDSet:
        EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = true
        try:
            EchoPaymentGatewayData_MERCHANT_ECHO_IDValue = "merchant_echo_id"
        except JException:
            EchoPaymentGatewayData_MERCHANT_ECHO_IDFailed = true
            raise
    elif EchoPaymentGatewayData_MERCHANT_ECHO_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_MERCHANT_ECHO_IDValue
proc `MERCHANT_ECHO_ID=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_ECHO_IDSet = true
    EchoPaymentGatewayData_MERCHANT_ECHO_IDValue = value

var EchoPaymentGatewayData_ORDER_TYPEValue: string
var EchoPaymentGatewayData_ORDER_TYPESet = false
var EchoPaymentGatewayData_ORDER_TYPEFailed = false
proc ORDER_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORDER_TYPESet:
        EchoPaymentGatewayData_ORDER_TYPESet = true
        try:
            EchoPaymentGatewayData_ORDER_TYPEValue = "order_type"
        except JException:
            EchoPaymentGatewayData_ORDER_TYPEFailed = true
            raise
    elif EchoPaymentGatewayData_ORDER_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORDER_TYPEValue
proc `ORDER_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORDER_TYPESet = true
    EchoPaymentGatewayData_ORDER_TYPEValue = value

var EchoPaymentGatewayData_MERCHANT_PINValue: string
var EchoPaymentGatewayData_MERCHANT_PINSet = false
var EchoPaymentGatewayData_MERCHANT_PINFailed = false
proc MERCHANT_PIN*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_PINSet:
        EchoPaymentGatewayData_MERCHANT_PINSet = true
        try:
            EchoPaymentGatewayData_MERCHANT_PINValue = "merchant_pin"
        except JException:
            EchoPaymentGatewayData_MERCHANT_PINFailed = true
            raise
    elif EchoPaymentGatewayData_MERCHANT_PINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_MERCHANT_PINValue
proc `MERCHANT_PIN=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_PINSet = true
    EchoPaymentGatewayData_MERCHANT_PINValue = value

var EchoPaymentGatewayData_ISP_ECHO_IDValue: string
var EchoPaymentGatewayData_ISP_ECHO_IDSet = false
var EchoPaymentGatewayData_ISP_ECHO_IDFailed = false
proc ISP_ECHO_ID*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ISP_ECHO_IDSet:
        EchoPaymentGatewayData_ISP_ECHO_IDSet = true
        try:
            EchoPaymentGatewayData_ISP_ECHO_IDValue = "isp_echo_id"
        except JException:
            EchoPaymentGatewayData_ISP_ECHO_IDFailed = true
            raise
    elif EchoPaymentGatewayData_ISP_ECHO_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ISP_ECHO_IDValue
proc `ISP_ECHO_ID=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ISP_ECHO_IDSet = true
    EchoPaymentGatewayData_ISP_ECHO_IDValue = value

var EchoPaymentGatewayData_ISP_PINValue: string
var EchoPaymentGatewayData_ISP_PINSet = false
var EchoPaymentGatewayData_ISP_PINFailed = false
proc ISP_PIN*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ISP_PINSet:
        EchoPaymentGatewayData_ISP_PINSet = true
        try:
            EchoPaymentGatewayData_ISP_PINValue = "isp_pin"
        except JException:
            EchoPaymentGatewayData_ISP_PINFailed = true
            raise
    elif EchoPaymentGatewayData_ISP_PINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ISP_PINValue
proc `ISP_PIN=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ISP_PINSet = true
    EchoPaymentGatewayData_ISP_PINValue = value

var EchoPaymentGatewayData_BILLING_IP_ADDRESSValue: string
var EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = false
var EchoPaymentGatewayData_BILLING_IP_ADDRESSFailed = false
proc BILLING_IP_ADDRESS*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_IP_ADDRESSSet:
        EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = true
        try:
            EchoPaymentGatewayData_BILLING_IP_ADDRESSValue = "billing_ip_address"
        except JException:
            EchoPaymentGatewayData_BILLING_IP_ADDRESSFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_IP_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_IP_ADDRESSValue
proc `BILLING_IP_ADDRESS=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_IP_ADDRESSSet = true
    EchoPaymentGatewayData_BILLING_IP_ADDRESSValue = value

var EchoPaymentGatewayData_MERCHANT_EMAILValue: string
var EchoPaymentGatewayData_MERCHANT_EMAILSet = false
var EchoPaymentGatewayData_MERCHANT_EMAILFailed = false
proc MERCHANT_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_EMAILSet:
        EchoPaymentGatewayData_MERCHANT_EMAILSet = true
        try:
            EchoPaymentGatewayData_MERCHANT_EMAILValue = "merchant_email"
        except JException:
            EchoPaymentGatewayData_MERCHANT_EMAILFailed = true
            raise
    elif EchoPaymentGatewayData_MERCHANT_EMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_MERCHANT_EMAILValue
proc `MERCHANT_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_EMAILSet = true
    EchoPaymentGatewayData_MERCHANT_EMAILValue = value

var EchoPaymentGatewayData_AUTHORIZATIONValue: string
var EchoPaymentGatewayData_AUTHORIZATIONSet = false
var EchoPaymentGatewayData_AUTHORIZATIONFailed = false
proc AUTHORIZATION*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_AUTHORIZATIONSet:
        EchoPaymentGatewayData_AUTHORIZATIONSet = true
        try:
            EchoPaymentGatewayData_AUTHORIZATIONValue = "authorization"
        except JException:
            EchoPaymentGatewayData_AUTHORIZATIONFailed = true
            raise
    elif EchoPaymentGatewayData_AUTHORIZATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_AUTHORIZATIONValue
proc `AUTHORIZATION=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_AUTHORIZATIONSet = true
    EchoPaymentGatewayData_AUTHORIZATIONValue = value

var EchoPaymentGatewayData_BILLING_PREFIXValue: string
var EchoPaymentGatewayData_BILLING_PREFIXSet = false
var EchoPaymentGatewayData_BILLING_PREFIXFailed = false
proc BILLING_PREFIX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_PREFIXSet:
        EchoPaymentGatewayData_BILLING_PREFIXSet = true
        try:
            EchoPaymentGatewayData_BILLING_PREFIXValue = "billing_prefix"
        except JException:
            EchoPaymentGatewayData_BILLING_PREFIXFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_PREFIXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_PREFIXValue
proc `BILLING_PREFIX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_PREFIXSet = true
    EchoPaymentGatewayData_BILLING_PREFIXValue = value

var EchoPaymentGatewayData_BILLING_NAMEValue: string
var EchoPaymentGatewayData_BILLING_NAMESet = false
var EchoPaymentGatewayData_BILLING_NAMEFailed = false
proc BILLING_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_NAMESet:
        EchoPaymentGatewayData_BILLING_NAMESet = true
        try:
            EchoPaymentGatewayData_BILLING_NAMEValue = "billing_name"
        except JException:
            EchoPaymentGatewayData_BILLING_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_NAMEValue
proc `BILLING_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_NAMESet = true
    EchoPaymentGatewayData_BILLING_NAMEValue = value

var EchoPaymentGatewayData_BILLING_FIRST_NAMEValue: string
var EchoPaymentGatewayData_BILLING_FIRST_NAMESet = false
var EchoPaymentGatewayData_BILLING_FIRST_NAMEFailed = false
proc BILLING_FIRST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_FIRST_NAMESet:
        EchoPaymentGatewayData_BILLING_FIRST_NAMESet = true
        try:
            EchoPaymentGatewayData_BILLING_FIRST_NAMEValue = "billing_first_name"
        except JException:
            EchoPaymentGatewayData_BILLING_FIRST_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_FIRST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_FIRST_NAMEValue
proc `BILLING_FIRST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_FIRST_NAMESet = true
    EchoPaymentGatewayData_BILLING_FIRST_NAMEValue = value

var EchoPaymentGatewayData_BILLING_LAST_NAMEValue: string
var EchoPaymentGatewayData_BILLING_LAST_NAMESet = false
var EchoPaymentGatewayData_BILLING_LAST_NAMEFailed = false
proc BILLING_LAST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_LAST_NAMESet:
        EchoPaymentGatewayData_BILLING_LAST_NAMESet = true
        try:
            EchoPaymentGatewayData_BILLING_LAST_NAMEValue = "billing_last_name"
        except JException:
            EchoPaymentGatewayData_BILLING_LAST_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_LAST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_LAST_NAMEValue
proc `BILLING_LAST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_LAST_NAMESet = true
    EchoPaymentGatewayData_BILLING_LAST_NAMEValue = value

var EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue: string
var EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = false
var EchoPaymentGatewayData_BILLING_COMPANY_NAMEFailed = false
proc BILLING_COMPANY_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_COMPANY_NAMESet:
        EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = true
        try:
            EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue = "billing_company_name"
        except JException:
            EchoPaymentGatewayData_BILLING_COMPANY_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_COMPANY_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue
proc `BILLING_COMPANY_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_COMPANY_NAMESet = true
    EchoPaymentGatewayData_BILLING_COMPANY_NAMEValue = value

var EchoPaymentGatewayData_BILLING_ADDRESS1Value: string
var EchoPaymentGatewayData_BILLING_ADDRESS1Set = false
var EchoPaymentGatewayData_BILLING_ADDRESS1Failed = false
proc BILLING_ADDRESS1*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ADDRESS1Set:
        EchoPaymentGatewayData_BILLING_ADDRESS1Set = true
        try:
            EchoPaymentGatewayData_BILLING_ADDRESS1Value = "billing_address1"
        except JException:
            EchoPaymentGatewayData_BILLING_ADDRESS1Failed = true
            raise
    elif EchoPaymentGatewayData_BILLING_ADDRESS1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_ADDRESS1Value
proc `BILLING_ADDRESS1=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ADDRESS1Set = true
    EchoPaymentGatewayData_BILLING_ADDRESS1Value = value

var EchoPaymentGatewayData_BILLING_ADDRESS2Value: string
var EchoPaymentGatewayData_BILLING_ADDRESS2Set = false
var EchoPaymentGatewayData_BILLING_ADDRESS2Failed = false
proc BILLING_ADDRESS2*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ADDRESS2Set:
        EchoPaymentGatewayData_BILLING_ADDRESS2Set = true
        try:
            EchoPaymentGatewayData_BILLING_ADDRESS2Value = "billing_address2"
        except JException:
            EchoPaymentGatewayData_BILLING_ADDRESS2Failed = true
            raise
    elif EchoPaymentGatewayData_BILLING_ADDRESS2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_ADDRESS2Value
proc `BILLING_ADDRESS2=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ADDRESS2Set = true
    EchoPaymentGatewayData_BILLING_ADDRESS2Value = value

var EchoPaymentGatewayData_BILLING_CITYValue: string
var EchoPaymentGatewayData_BILLING_CITYSet = false
var EchoPaymentGatewayData_BILLING_CITYFailed = false
proc BILLING_CITY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_CITYSet:
        EchoPaymentGatewayData_BILLING_CITYSet = true
        try:
            EchoPaymentGatewayData_BILLING_CITYValue = "billing_city"
        except JException:
            EchoPaymentGatewayData_BILLING_CITYFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_CITYValue
proc `BILLING_CITY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_CITYSet = true
    EchoPaymentGatewayData_BILLING_CITYValue = value

var EchoPaymentGatewayData_BILLING_STATEValue: string
var EchoPaymentGatewayData_BILLING_STATESet = false
var EchoPaymentGatewayData_BILLING_STATEFailed = false
proc BILLING_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_STATESet:
        EchoPaymentGatewayData_BILLING_STATESet = true
        try:
            EchoPaymentGatewayData_BILLING_STATEValue = "billing_state"
        except JException:
            EchoPaymentGatewayData_BILLING_STATEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_STATEValue
proc `BILLING_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_STATESet = true
    EchoPaymentGatewayData_BILLING_STATEValue = value

var EchoPaymentGatewayData_BILLING_ZIPValue: string
var EchoPaymentGatewayData_BILLING_ZIPSet = false
var EchoPaymentGatewayData_BILLING_ZIPFailed = false
proc BILLING_ZIP*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_ZIPSet:
        EchoPaymentGatewayData_BILLING_ZIPSet = true
        try:
            EchoPaymentGatewayData_BILLING_ZIPValue = "billing_zip"
        except JException:
            EchoPaymentGatewayData_BILLING_ZIPFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_ZIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_ZIPValue
proc `BILLING_ZIP=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_ZIPSet = true
    EchoPaymentGatewayData_BILLING_ZIPValue = value

var EchoPaymentGatewayData_BILLING_COUNTRYValue: string
var EchoPaymentGatewayData_BILLING_COUNTRYSet = false
var EchoPaymentGatewayData_BILLING_COUNTRYFailed = false
proc BILLING_COUNTRY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_COUNTRYSet:
        EchoPaymentGatewayData_BILLING_COUNTRYSet = true
        try:
            EchoPaymentGatewayData_BILLING_COUNTRYValue = "billing_country"
        except JException:
            EchoPaymentGatewayData_BILLING_COUNTRYFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_COUNTRYValue
proc `BILLING_COUNTRY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_COUNTRYSet = true
    EchoPaymentGatewayData_BILLING_COUNTRYValue = value

var EchoPaymentGatewayData_BILLING_PHONEValue: string
var EchoPaymentGatewayData_BILLING_PHONESet = false
var EchoPaymentGatewayData_BILLING_PHONEFailed = false
proc BILLING_PHONE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_PHONESet:
        EchoPaymentGatewayData_BILLING_PHONESet = true
        try:
            EchoPaymentGatewayData_BILLING_PHONEValue = "billing_phone"
        except JException:
            EchoPaymentGatewayData_BILLING_PHONEFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_PHONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_PHONEValue
proc `BILLING_PHONE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_PHONESet = true
    EchoPaymentGatewayData_BILLING_PHONEValue = value

var EchoPaymentGatewayData_BILLING_FAXValue: string
var EchoPaymentGatewayData_BILLING_FAXSet = false
var EchoPaymentGatewayData_BILLING_FAXFailed = false
proc BILLING_FAX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_FAXSet:
        EchoPaymentGatewayData_BILLING_FAXSet = true
        try:
            EchoPaymentGatewayData_BILLING_FAXValue = "billing_fax"
        except JException:
            EchoPaymentGatewayData_BILLING_FAXFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_FAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_FAXValue
proc `BILLING_FAX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_FAXSet = true
    EchoPaymentGatewayData_BILLING_FAXValue = value

var EchoPaymentGatewayData_BILLING_EMAILValue: string
var EchoPaymentGatewayData_BILLING_EMAILSet = false
var EchoPaymentGatewayData_BILLING_EMAILFailed = false
proc BILLING_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_BILLING_EMAILSet:
        EchoPaymentGatewayData_BILLING_EMAILSet = true
        try:
            EchoPaymentGatewayData_BILLING_EMAILValue = "billing_email"
        except JException:
            EchoPaymentGatewayData_BILLING_EMAILFailed = true
            raise
    elif EchoPaymentGatewayData_BILLING_EMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_BILLING_EMAILValue
proc `BILLING_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_BILLING_EMAILSet = true
    EchoPaymentGatewayData_BILLING_EMAILValue = value

var EchoPaymentGatewayData_CC_NUMBERValue: string
var EchoPaymentGatewayData_CC_NUMBERSet = false
var EchoPaymentGatewayData_CC_NUMBERFailed = false
proc CC_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CC_NUMBERSet:
        EchoPaymentGatewayData_CC_NUMBERSet = true
        try:
            EchoPaymentGatewayData_CC_NUMBERValue = "cc_number"
        except JException:
            EchoPaymentGatewayData_CC_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_CC_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_CC_NUMBERValue
proc `CC_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CC_NUMBERSet = true
    EchoPaymentGatewayData_CC_NUMBERValue = value

var EchoPaymentGatewayData_CCEXP_MONTHValue: string
var EchoPaymentGatewayData_CCEXP_MONTHSet = false
var EchoPaymentGatewayData_CCEXP_MONTHFailed = false
proc CCEXP_MONTH*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CCEXP_MONTHSet:
        EchoPaymentGatewayData_CCEXP_MONTHSet = true
        try:
            EchoPaymentGatewayData_CCEXP_MONTHValue = "ccexp_month"
        except JException:
            EchoPaymentGatewayData_CCEXP_MONTHFailed = true
            raise
    elif EchoPaymentGatewayData_CCEXP_MONTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_CCEXP_MONTHValue
proc `CCEXP_MONTH=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CCEXP_MONTHSet = true
    EchoPaymentGatewayData_CCEXP_MONTHValue = value

var EchoPaymentGatewayData_CCEXP_YEARValue: string
var EchoPaymentGatewayData_CCEXP_YEARSet = false
var EchoPaymentGatewayData_CCEXP_YEARFailed = false
proc CCEXP_YEAR*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CCEXP_YEARSet:
        EchoPaymentGatewayData_CCEXP_YEARSet = true
        try:
            EchoPaymentGatewayData_CCEXP_YEARValue = "ccexp_year"
        except JException:
            EchoPaymentGatewayData_CCEXP_YEARFailed = true
            raise
    elif EchoPaymentGatewayData_CCEXP_YEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_CCEXP_YEARValue
proc `CCEXP_YEAR=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CCEXP_YEARSet = true
    EchoPaymentGatewayData_CCEXP_YEARValue = value

var EchoPaymentGatewayData_CNP_RECURRINGValue: string
var EchoPaymentGatewayData_CNP_RECURRINGSet = false
var EchoPaymentGatewayData_CNP_RECURRINGFailed = false
proc CNP_RECURRING*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_CNP_RECURRINGSet:
        EchoPaymentGatewayData_CNP_RECURRINGSet = true
        try:
            EchoPaymentGatewayData_CNP_RECURRINGValue = "cnp_recurring"
        except JException:
            EchoPaymentGatewayData_CNP_RECURRINGFailed = true
            raise
    elif EchoPaymentGatewayData_CNP_RECURRINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_CNP_RECURRINGValue
proc `CNP_RECURRING=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_CNP_RECURRINGSet = true
    EchoPaymentGatewayData_CNP_RECURRINGValue = value

var EchoPaymentGatewayData_cnp_securityValue: string
var EchoPaymentGatewayData_cnp_securitySet = false
var EchoPaymentGatewayData_cnp_securityFailed = false
proc cnp_security*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_cnp_securitySet:
        EchoPaymentGatewayData_cnp_securitySet = true
        try:
            EchoPaymentGatewayData_cnp_securityValue = "cnp_security"
        except JException:
            EchoPaymentGatewayData_cnp_securityFailed = true
            raise
    elif EchoPaymentGatewayData_cnp_securityFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_cnp_securityValue
proc `cnp_security=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_cnp_securitySet = true
    EchoPaymentGatewayData_cnp_securityValue = value

var EchoPaymentGatewayData_COUNTERValue: string
var EchoPaymentGatewayData_COUNTERSet = false
var EchoPaymentGatewayData_COUNTERFailed = false
proc COUNTER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_COUNTERSet:
        EchoPaymentGatewayData_COUNTERSet = true
        try:
            EchoPaymentGatewayData_COUNTERValue = "counter"
        except JException:
            EchoPaymentGatewayData_COUNTERFailed = true
            raise
    elif EchoPaymentGatewayData_COUNTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_COUNTERValue
proc `COUNTER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_COUNTERSet = true
    EchoPaymentGatewayData_COUNTERValue = value

var EchoPaymentGatewayData_DEBUGValue: string
var EchoPaymentGatewayData_DEBUGSet = false
var EchoPaymentGatewayData_DEBUGFailed = false
proc DEBUG*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_DEBUGSet:
        EchoPaymentGatewayData_DEBUGSet = true
        try:
            EchoPaymentGatewayData_DEBUGValue = "debug"
        except JException:
            EchoPaymentGatewayData_DEBUGFailed = true
            raise
    elif EchoPaymentGatewayData_DEBUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_DEBUGValue
proc `DEBUG=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_DEBUGSet = true
    EchoPaymentGatewayData_DEBUGValue = value

var EchoPaymentGatewayData_EC_ACCOUNTValue: string
var EchoPaymentGatewayData_EC_ACCOUNTSet = false
var EchoPaymentGatewayData_EC_ACCOUNTFailed = false
proc EC_ACCOUNT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ACCOUNTSet:
        EchoPaymentGatewayData_EC_ACCOUNTSet = true
        try:
            EchoPaymentGatewayData_EC_ACCOUNTValue = "ec_account"
        except JException:
            EchoPaymentGatewayData_EC_ACCOUNTFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ACCOUNTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ACCOUNTValue
proc `EC_ACCOUNT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ACCOUNTSet = true
    EchoPaymentGatewayData_EC_ACCOUNTValue = value

var EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue: string
var EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = false
var EchoPaymentGatewayData_EC_ACCOUNT_TYPEFailed = false
proc EC_ACCOUNT_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ACCOUNT_TYPESet:
        EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = true
        try:
            EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue = "ec_account_type"
        except JException:
            EchoPaymentGatewayData_EC_ACCOUNT_TYPEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ACCOUNT_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue
proc `EC_ACCOUNT_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ACCOUNT_TYPESet = true
    EchoPaymentGatewayData_EC_ACCOUNT_TYPEValue = value

var EchoPaymentGatewayData_EC_ADDRESS1Value: string
var EchoPaymentGatewayData_EC_ADDRESS1Set = false
var EchoPaymentGatewayData_EC_ADDRESS1Failed = false
proc EC_ADDRESS1*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ADDRESS1Set:
        EchoPaymentGatewayData_EC_ADDRESS1Set = true
        try:
            EchoPaymentGatewayData_EC_ADDRESS1Value = "ec_address1"
        except JException:
            EchoPaymentGatewayData_EC_ADDRESS1Failed = true
            raise
    elif EchoPaymentGatewayData_EC_ADDRESS1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ADDRESS1Value
proc `EC_ADDRESS1=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ADDRESS1Set = true
    EchoPaymentGatewayData_EC_ADDRESS1Value = value

var EchoPaymentGatewayData_EC_ADDRESS2Value: string
var EchoPaymentGatewayData_EC_ADDRESS2Set = false
var EchoPaymentGatewayData_EC_ADDRESS2Failed = false
proc EC_ADDRESS2*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ADDRESS2Set:
        EchoPaymentGatewayData_EC_ADDRESS2Set = true
        try:
            EchoPaymentGatewayData_EC_ADDRESS2Value = "ec_address2"
        except JException:
            EchoPaymentGatewayData_EC_ADDRESS2Failed = true
            raise
    elif EchoPaymentGatewayData_EC_ADDRESS2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ADDRESS2Value
proc `EC_ADDRESS2=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ADDRESS2Set = true
    EchoPaymentGatewayData_EC_ADDRESS2Value = value

var EchoPaymentGatewayData_EC_BANK_NAMEValue: string
var EchoPaymentGatewayData_EC_BANK_NAMESet = false
var EchoPaymentGatewayData_EC_BANK_NAMEFailed = false
proc EC_BANK_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_BANK_NAMESet:
        EchoPaymentGatewayData_EC_BANK_NAMESet = true
        try:
            EchoPaymentGatewayData_EC_BANK_NAMEValue = "ec_bank_name"
        except JException:
            EchoPaymentGatewayData_EC_BANK_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_BANK_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_BANK_NAMEValue
proc `EC_BANK_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_BANK_NAMESet = true
    EchoPaymentGatewayData_EC_BANK_NAMEValue = value

var EchoPaymentGatewayData_EC_CITYValue: string
var EchoPaymentGatewayData_EC_CITYSet = false
var EchoPaymentGatewayData_EC_CITYFailed = false
proc EC_CITY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_CITYSet:
        EchoPaymentGatewayData_EC_CITYSet = true
        try:
            EchoPaymentGatewayData_EC_CITYValue = "ec_city"
        except JException:
            EchoPaymentGatewayData_EC_CITYFailed = true
            raise
    elif EchoPaymentGatewayData_EC_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_CITYValue
proc `EC_CITY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_CITYSet = true
    EchoPaymentGatewayData_EC_CITYValue = value

var EchoPaymentGatewayData_EC_EMAILValue: string
var EchoPaymentGatewayData_EC_EMAILSet = false
var EchoPaymentGatewayData_EC_EMAILFailed = false
proc EC_EMAIL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_EMAILSet:
        EchoPaymentGatewayData_EC_EMAILSet = true
        try:
            EchoPaymentGatewayData_EC_EMAILValue = "ec_email"
        except JException:
            EchoPaymentGatewayData_EC_EMAILFailed = true
            raise
    elif EchoPaymentGatewayData_EC_EMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_EMAILValue
proc `EC_EMAIL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_EMAILSet = true
    EchoPaymentGatewayData_EC_EMAILValue = value

var EchoPaymentGatewayData_EC_FIRST_NAMEValue: string
var EchoPaymentGatewayData_EC_FIRST_NAMESet = false
var EchoPaymentGatewayData_EC_FIRST_NAMEFailed = false
proc EC_FIRST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_FIRST_NAMESet:
        EchoPaymentGatewayData_EC_FIRST_NAMESet = true
        try:
            EchoPaymentGatewayData_EC_FIRST_NAMEValue = "ec_first_name"
        except JException:
            EchoPaymentGatewayData_EC_FIRST_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_FIRST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_FIRST_NAMEValue
proc `EC_FIRST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_FIRST_NAMESet = true
    EchoPaymentGatewayData_EC_FIRST_NAMEValue = value

var EchoPaymentGatewayData_EC_ID_COUNTRYValue: string
var EchoPaymentGatewayData_EC_ID_COUNTRYSet = false
var EchoPaymentGatewayData_EC_ID_COUNTRYFailed = false
proc EC_ID_COUNTRY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_COUNTRYSet:
        EchoPaymentGatewayData_EC_ID_COUNTRYSet = true
        try:
            EchoPaymentGatewayData_EC_ID_COUNTRYValue = "ec_id_country"
        except JException:
            EchoPaymentGatewayData_EC_ID_COUNTRYFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_COUNTRYValue
proc `EC_ID_COUNTRY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_COUNTRYSet = true
    EchoPaymentGatewayData_EC_ID_COUNTRYValue = value

var EchoPaymentGatewayData_EC_ID_EXP_MMValue: string
var EchoPaymentGatewayData_EC_ID_EXP_MMSet = false
var EchoPaymentGatewayData_EC_ID_EXP_MMFailed = false
proc EC_ID_EXP_MM*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_MMSet:
        EchoPaymentGatewayData_EC_ID_EXP_MMSet = true
        try:
            EchoPaymentGatewayData_EC_ID_EXP_MMValue = "ec_id_exp_mm"
        except JException:
            EchoPaymentGatewayData_EC_ID_EXP_MMFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_EXP_MMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_EXP_MMValue
proc `EC_ID_EXP_MM=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_MMSet = true
    EchoPaymentGatewayData_EC_ID_EXP_MMValue = value

var EchoPaymentGatewayData_EC_ID_EXP_DDValue: string
var EchoPaymentGatewayData_EC_ID_EXP_DDSet = false
var EchoPaymentGatewayData_EC_ID_EXP_DDFailed = false
proc EC_ID_EXP_DD*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_DDSet:
        EchoPaymentGatewayData_EC_ID_EXP_DDSet = true
        try:
            EchoPaymentGatewayData_EC_ID_EXP_DDValue = "ec_id_exp_dd"
        except JException:
            EchoPaymentGatewayData_EC_ID_EXP_DDFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_EXP_DDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_EXP_DDValue
proc `EC_ID_EXP_DD=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_DDSet = true
    EchoPaymentGatewayData_EC_ID_EXP_DDValue = value

var EchoPaymentGatewayData_EC_ID_EXP_YYValue: string
var EchoPaymentGatewayData_EC_ID_EXP_YYSet = false
var EchoPaymentGatewayData_EC_ID_EXP_YYFailed = false
proc EC_ID_EXP_YY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_EXP_YYSet:
        EchoPaymentGatewayData_EC_ID_EXP_YYSet = true
        try:
            EchoPaymentGatewayData_EC_ID_EXP_YYValue = "ec_id_exp_yy"
        except JException:
            EchoPaymentGatewayData_EC_ID_EXP_YYFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_EXP_YYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_EXP_YYValue
proc `EC_ID_EXP_YY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_EXP_YYSet = true
    EchoPaymentGatewayData_EC_ID_EXP_YYValue = value

var EchoPaymentGatewayData_EC_ID_NUMBERValue: string
var EchoPaymentGatewayData_EC_ID_NUMBERSet = false
var EchoPaymentGatewayData_EC_ID_NUMBERFailed = false
proc EC_ID_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_NUMBERSet:
        EchoPaymentGatewayData_EC_ID_NUMBERSet = true
        try:
            EchoPaymentGatewayData_EC_ID_NUMBERValue = "ec_id_number"
        except JException:
            EchoPaymentGatewayData_EC_ID_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_NUMBERValue
proc `EC_ID_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_NUMBERSet = true
    EchoPaymentGatewayData_EC_ID_NUMBERValue = value

var EchoPaymentGatewayData_EC_ID_STATEValue: string
var EchoPaymentGatewayData_EC_ID_STATESet = false
var EchoPaymentGatewayData_EC_ID_STATEFailed = false
proc EC_ID_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_STATESet:
        EchoPaymentGatewayData_EC_ID_STATESet = true
        try:
            EchoPaymentGatewayData_EC_ID_STATEValue = "ec_id_state"
        except JException:
            EchoPaymentGatewayData_EC_ID_STATEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_STATEValue
proc `EC_ID_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_STATESet = true
    EchoPaymentGatewayData_EC_ID_STATEValue = value

var EchoPaymentGatewayData_EC_ID_TYPEValue: string
var EchoPaymentGatewayData_EC_ID_TYPESet = false
var EchoPaymentGatewayData_EC_ID_TYPEFailed = false
proc EC_ID_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ID_TYPESet:
        EchoPaymentGatewayData_EC_ID_TYPESet = true
        try:
            EchoPaymentGatewayData_EC_ID_TYPEValue = "ec_id_type"
        except JException:
            EchoPaymentGatewayData_EC_ID_TYPEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ID_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ID_TYPEValue
proc `EC_ID_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ID_TYPESet = true
    EchoPaymentGatewayData_EC_ID_TYPEValue = value

var EchoPaymentGatewayData_EC_LAST_NAMEValue: string
var EchoPaymentGatewayData_EC_LAST_NAMESet = false
var EchoPaymentGatewayData_EC_LAST_NAMEFailed = false
proc EC_LAST_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LAST_NAMESet:
        EchoPaymentGatewayData_EC_LAST_NAMESet = true
        try:
            EchoPaymentGatewayData_EC_LAST_NAMEValue = "ec_last_name"
        except JException:
            EchoPaymentGatewayData_EC_LAST_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_LAST_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_LAST_NAMEValue
proc `EC_LAST_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LAST_NAMESet = true
    EchoPaymentGatewayData_EC_LAST_NAMEValue = value

var EchoPaymentGatewayData_EC_BUSINESS_NAMEValue: string
var EchoPaymentGatewayData_EC_BUSINESS_NAMESet = false
var EchoPaymentGatewayData_EC_BUSINESS_NAMEFailed = false
proc EC_BUSINESS_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_BUSINESS_NAMESet:
        EchoPaymentGatewayData_EC_BUSINESS_NAMESet = true
        try:
            EchoPaymentGatewayData_EC_BUSINESS_NAMEValue = "ec_BUSINESS_NAME"
        except JException:
            EchoPaymentGatewayData_EC_BUSINESS_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_BUSINESS_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_BUSINESS_NAMEValue
proc `EC_BUSINESS_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_BUSINESS_NAMESet = true
    EchoPaymentGatewayData_EC_BUSINESS_NAMEValue = value

var EchoPaymentGatewayData_EC_LICENSE_NUMBERValue: string
var EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = false
var EchoPaymentGatewayData_EC_LICENSE_NUMBERFailed = false
proc EC_LICENSE_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LICENSE_NUMBERSet:
        EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = true
        try:
            EchoPaymentGatewayData_EC_LICENSE_NUMBERValue = "ec_LICENSE_NUMBER"
        except JException:
            EchoPaymentGatewayData_EC_LICENSE_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_EC_LICENSE_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_LICENSE_NUMBERValue
proc `EC_LICENSE_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LICENSE_NUMBERSet = true
    EchoPaymentGatewayData_EC_LICENSE_NUMBERValue = value

var EchoPaymentGatewayData_EC_LICENSE_STATEValue: string
var EchoPaymentGatewayData_EC_LICENSE_STATESet = false
var EchoPaymentGatewayData_EC_LICENSE_STATEFailed = false
proc EC_LICENSE_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_LICENSE_STATESet:
        EchoPaymentGatewayData_EC_LICENSE_STATESet = true
        try:
            EchoPaymentGatewayData_EC_LICENSE_STATEValue = "ec_LICENSE_STATE"
        except JException:
            EchoPaymentGatewayData_EC_LICENSE_STATEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_LICENSE_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_LICENSE_STATEValue
proc `EC_LICENSE_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_LICENSE_STATESet = true
    EchoPaymentGatewayData_EC_LICENSE_STATEValue = value

var EchoPaymentGatewayData_EC_MERCHANT_REFValue: string
var EchoPaymentGatewayData_EC_MERCHANT_REFSet = false
var EchoPaymentGatewayData_EC_MERCHANT_REFFailed = false
proc EC_MERCHANT_REF*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_MERCHANT_REFSet:
        EchoPaymentGatewayData_EC_MERCHANT_REFSet = true
        try:
            EchoPaymentGatewayData_EC_MERCHANT_REFValue = "ec_MERCHANT_REF"
        except JException:
            EchoPaymentGatewayData_EC_MERCHANT_REFFailed = true
            raise
    elif EchoPaymentGatewayData_EC_MERCHANT_REFFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_MERCHANT_REFValue
proc `EC_MERCHANT_REF=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_MERCHANT_REFSet = true
    EchoPaymentGatewayData_EC_MERCHANT_REFValue = value

var EchoPaymentGatewayData_EC_NBDS_CODEValue: string
var EchoPaymentGatewayData_EC_NBDS_CODESet = false
var EchoPaymentGatewayData_EC_NBDS_CODEFailed = false
proc EC_NBDS_CODE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_NBDS_CODESet:
        EchoPaymentGatewayData_EC_NBDS_CODESet = true
        try:
            EchoPaymentGatewayData_EC_NBDS_CODEValue = "ec_NBDS_CODE"
        except JException:
            EchoPaymentGatewayData_EC_NBDS_CODEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_NBDS_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_NBDS_CODEValue
proc `EC_NBDS_CODE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_NBDS_CODESet = true
    EchoPaymentGatewayData_EC_NBDS_CODEValue = value

var EchoPaymentGatewayData_EC_OTHER_NAMEValue: string
var EchoPaymentGatewayData_EC_OTHER_NAMESet = false
var EchoPaymentGatewayData_EC_OTHER_NAMEFailed = false
proc EC_OTHER_NAME*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_OTHER_NAMESet:
        EchoPaymentGatewayData_EC_OTHER_NAMESet = true
        try:
            EchoPaymentGatewayData_EC_OTHER_NAMEValue = "ec_other_name"
        except JException:
            EchoPaymentGatewayData_EC_OTHER_NAMEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_OTHER_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_OTHER_NAMEValue
proc `EC_OTHER_NAME=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_OTHER_NAMESet = true
    EchoPaymentGatewayData_EC_OTHER_NAMEValue = value

var EchoPaymentGatewayData_EC_PAYEEValue: string
var EchoPaymentGatewayData_EC_PAYEESet = false
var EchoPaymentGatewayData_EC_PAYEEFailed = false
proc EC_PAYEE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_PAYEESet:
        EchoPaymentGatewayData_EC_PAYEESet = true
        try:
            EchoPaymentGatewayData_EC_PAYEEValue = "ec_payee"
        except JException:
            EchoPaymentGatewayData_EC_PAYEEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_PAYEEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_PAYEEValue
proc `EC_PAYEE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_PAYEESet = true
    EchoPaymentGatewayData_EC_PAYEEValue = value

var EchoPaymentGatewayData_EC_PAYMENT_TYPEValue: string
var EchoPaymentGatewayData_EC_PAYMENT_TYPESet = false
var EchoPaymentGatewayData_EC_PAYMENT_TYPEFailed = false
proc EC_PAYMENT_TYPE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_PAYMENT_TYPESet:
        EchoPaymentGatewayData_EC_PAYMENT_TYPESet = true
        try:
            EchoPaymentGatewayData_EC_PAYMENT_TYPEValue = "ec_payment_type"
        except JException:
            EchoPaymentGatewayData_EC_PAYMENT_TYPEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_PAYMENT_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_PAYMENT_TYPEValue
proc `EC_PAYMENT_TYPE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_PAYMENT_TYPESet = true
    EchoPaymentGatewayData_EC_PAYMENT_TYPEValue = value

var EchoPaymentGatewayData_EC_RTValue: string
var EchoPaymentGatewayData_EC_RTSet = false
var EchoPaymentGatewayData_EC_RTFailed = false
proc EC_RT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_RTSet:
        EchoPaymentGatewayData_EC_RTSet = true
        try:
            EchoPaymentGatewayData_EC_RTValue = "ec_rt"
        except JException:
            EchoPaymentGatewayData_EC_RTFailed = true
            raise
    elif EchoPaymentGatewayData_EC_RTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_RTValue
proc `EC_RT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_RTSet = true
    EchoPaymentGatewayData_EC_RTValue = value

var EchoPaymentGatewayData_EC_SERIAL_NUMBERValue: string
var EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = false
var EchoPaymentGatewayData_EC_SERIAL_NUMBERFailed = false
proc EC_SERIAL_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_SERIAL_NUMBERSet:
        EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = true
        try:
            EchoPaymentGatewayData_EC_SERIAL_NUMBERValue = "ec_serial_number"
        except JException:
            EchoPaymentGatewayData_EC_SERIAL_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_EC_SERIAL_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_SERIAL_NUMBERValue
proc `EC_SERIAL_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_SERIAL_NUMBERSet = true
    EchoPaymentGatewayData_EC_SERIAL_NUMBERValue = value

var EchoPaymentGatewayData_EC_STATEValue: string
var EchoPaymentGatewayData_EC_STATESet = false
var EchoPaymentGatewayData_EC_STATEFailed = false
proc EC_STATE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_STATESet:
        EchoPaymentGatewayData_EC_STATESet = true
        try:
            EchoPaymentGatewayData_EC_STATEValue = "ec_state"
        except JException:
            EchoPaymentGatewayData_EC_STATEFailed = true
            raise
    elif EchoPaymentGatewayData_EC_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_STATEValue
proc `EC_STATE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_STATESet = true
    EchoPaymentGatewayData_EC_STATEValue = value

var EchoPaymentGatewayData_EC_TRANSACTION_DTValue: string
var EchoPaymentGatewayData_EC_TRANSACTION_DTSet = false
var EchoPaymentGatewayData_EC_TRANSACTION_DTFailed = false
proc EC_TRANSACTION_DT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_TRANSACTION_DTSet:
        EchoPaymentGatewayData_EC_TRANSACTION_DTSet = true
        try:
            EchoPaymentGatewayData_EC_TRANSACTION_DTValue = "ec_transaction_dt"
        except JException:
            EchoPaymentGatewayData_EC_TRANSACTION_DTFailed = true
            raise
    elif EchoPaymentGatewayData_EC_TRANSACTION_DTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_TRANSACTION_DTValue
proc `EC_TRANSACTION_DT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_TRANSACTION_DTSet = true
    EchoPaymentGatewayData_EC_TRANSACTION_DTValue = value

var EchoPaymentGatewayData_EC_ZIPValue: string
var EchoPaymentGatewayData_EC_ZIPSet = false
var EchoPaymentGatewayData_EC_ZIPFailed = false
proc EC_ZIP*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_EC_ZIPSet:
        EchoPaymentGatewayData_EC_ZIPSet = true
        try:
            EchoPaymentGatewayData_EC_ZIPValue = "ec_zip"
        except JException:
            EchoPaymentGatewayData_EC_ZIPFailed = true
            raise
    elif EchoPaymentGatewayData_EC_ZIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_EC_ZIPValue
proc `EC_ZIP=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_EC_ZIPSet = true
    EchoPaymentGatewayData_EC_ZIPValue = value

var EchoPaymentGatewayData_GRAND_TOTALValue: string
var EchoPaymentGatewayData_GRAND_TOTALSet = false
var EchoPaymentGatewayData_GRAND_TOTALFailed = false
proc GRAND_TOTAL*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_GRAND_TOTALSet:
        EchoPaymentGatewayData_GRAND_TOTALSet = true
        try:
            EchoPaymentGatewayData_GRAND_TOTALValue = "grand_total"
        except JException:
            EchoPaymentGatewayData_GRAND_TOTALFailed = true
            raise
    elif EchoPaymentGatewayData_GRAND_TOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_GRAND_TOTALValue
proc `GRAND_TOTAL=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_GRAND_TOTALSet = true
    EchoPaymentGatewayData_GRAND_TOTALValue = value

var EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue: string
var EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = false
var EchoPaymentGatewayData_MERCHANT_TRACE_NBRFailed = false
proc MERCHANT_TRACE_NBR*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet:
        EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = true
        try:
            EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue = "merchant_trace_nbr"
        except JException:
            EchoPaymentGatewayData_MERCHANT_TRACE_NBRFailed = true
            raise
    elif EchoPaymentGatewayData_MERCHANT_TRACE_NBRFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue
proc `MERCHANT_TRACE_NBR=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRSet = true
    EchoPaymentGatewayData_MERCHANT_TRACE_NBRValue = value

var EchoPaymentGatewayData_ORDER_NUMBERValue: string
var EchoPaymentGatewayData_ORDER_NUMBERSet = false
var EchoPaymentGatewayData_ORDER_NUMBERFailed = false
proc ORDER_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORDER_NUMBERSet:
        EchoPaymentGatewayData_ORDER_NUMBERSet = true
        try:
            EchoPaymentGatewayData_ORDER_NUMBERValue = "order_number"
        except JException:
            EchoPaymentGatewayData_ORDER_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_ORDER_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORDER_NUMBERValue
proc `ORDER_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORDER_NUMBERSet = true
    EchoPaymentGatewayData_ORDER_NUMBERValue = value

var EchoPaymentGatewayData_ORIGINAL_AMOUNTValue: string
var EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = false
var EchoPaymentGatewayData_ORIGINAL_AMOUNTFailed = false
proc ORIGINAL_AMOUNT*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_AMOUNTSet:
        EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = true
        try:
            EchoPaymentGatewayData_ORIGINAL_AMOUNTValue = "original_amount"
        except JException:
            EchoPaymentGatewayData_ORIGINAL_AMOUNTFailed = true
            raise
    elif EchoPaymentGatewayData_ORIGINAL_AMOUNTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORIGINAL_AMOUNTValue
proc `ORIGINAL_AMOUNT=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_AMOUNTSet = true
    EchoPaymentGatewayData_ORIGINAL_AMOUNTValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = false
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMFailed = false
proc ORIGINAL_TRANDATE_MM*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = true
        try:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue = "original_trandate_mm"
        except JException:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMFailed = true
            raise
    elif EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue
proc `ORIGINAL_TRANDATE_MM=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_MMValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = false
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDFailed = false
proc ORIGINAL_TRANDATE_DD*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = true
        try:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue = "original_trandate_dd"
        except JException:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDFailed = true
            raise
    elif EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue
proc `ORIGINAL_TRANDATE_DD=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_DDValue = value

var EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue: string
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = false
var EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYFailed = false
proc ORIGINAL_TRANDATE_YYYY*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet:
        EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = true
        try:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue = "original_trandate_yyyy"
        except JException:
            EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYFailed = true
            raise
    elif EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue
proc `ORIGINAL_TRANDATE_YYYY=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYSet = true
    EchoPaymentGatewayData_ORIGINAL_TRANDATE_YYYYValue = value

var EchoPaymentGatewayData_ORIGINAL_REFERENCEValue: string
var EchoPaymentGatewayData_ORIGINAL_REFERENCESet = false
var EchoPaymentGatewayData_ORIGINAL_REFERENCEFailed = false
proc ORIGINAL_REFERENCE*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_ORIGINAL_REFERENCESet:
        EchoPaymentGatewayData_ORIGINAL_REFERENCESet = true
        try:
            EchoPaymentGatewayData_ORIGINAL_REFERENCEValue = "original_reference"
        except JException:
            EchoPaymentGatewayData_ORIGINAL_REFERENCEFailed = true
            raise
    elif EchoPaymentGatewayData_ORIGINAL_REFERENCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_ORIGINAL_REFERENCEValue
proc `ORIGINAL_REFERENCE=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_ORIGINAL_REFERENCESet = true
    EchoPaymentGatewayData_ORIGINAL_REFERENCEValue = value

var EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue: string
var EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = false
var EchoPaymentGatewayData_PRODUCT_DESCRIPTIONFailed = false
proc PRODUCT_DESCRIPTION*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet:
        EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = true
        try:
            EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue = "product_description"
        except JException:
            EchoPaymentGatewayData_PRODUCT_DESCRIPTIONFailed = true
            raise
    elif EchoPaymentGatewayData_PRODUCT_DESCRIPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue
proc `PRODUCT_DESCRIPTION=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONSet = true
    EchoPaymentGatewayData_PRODUCT_DESCRIPTIONValue = value

var EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue: string
var EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = false
var EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERFailed = false
proc PURCHASE_ORDER_NUMBER*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet:
        EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = true
        try:
            EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue = "purchase_order_number"
        except JException:
            EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERFailed = true
            raise
    elif EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue
proc `PURCHASE_ORDER_NUMBER=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERSet = true
    EchoPaymentGatewayData_PURCHASE_ORDER_NUMBERValue = value

var EchoPaymentGatewayData_SALES_TAXValue: string
var EchoPaymentGatewayData_SALES_TAXSet = false
var EchoPaymentGatewayData_SALES_TAXFailed = false
proc SALES_TAX*(t: typedesc[EchoPaymentGatewayData]): string =
    if not EchoPaymentGatewayData_SALES_TAXSet:
        EchoPaymentGatewayData_SALES_TAXSet = true
        try:
            EchoPaymentGatewayData_SALES_TAXValue = "sales_tax"
        except JException:
            EchoPaymentGatewayData_SALES_TAXFailed = true
            raise
    elif EchoPaymentGatewayData_SALES_TAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class EchoPaymentGatewayData")
    EchoPaymentGatewayData_SALES_TAXValue
proc `SALES_TAX=`*(t: typedesc[EchoPaymentGatewayData], value: string) =
    EchoPaymentGatewayData_SALES_TAXSet = true
    EchoPaymentGatewayData_SALES_TAXValue = value



proc initEchoPaymentGatewayData*(this: EchoPaymentGatewayData) =
        discard
        discard

proc newEchoPaymentGatewayData*(): EchoPaymentGatewayData =
    result = jnewNamed(EchoPaymentGatewayData(), "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.EchoPaymentGatewayData")
    initEchoPaymentGatewayData(result)

