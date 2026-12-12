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
# package org.allbinary.business.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PaymentGatewayData* = ref object of JObject
        key*: string

proc newPaymentGatewayData*(value: string): PaymentGatewayData
proc initPaymentGatewayData*(this: PaymentGatewayData, value: string)
method toString*(this: PaymentGatewayData): string {.discardable.}

var PaymentGatewayData_CRYPTNUMValue: int32
var PaymentGatewayData_CRYPTNUMSet = false
var PaymentGatewayData_CRYPTNUMFailed = false
proc CRYPTNUM*(t: typedesc[PaymentGatewayData]): int32 =
    if not PaymentGatewayData_CRYPTNUMSet:
        PaymentGatewayData_CRYPTNUMSet = true
        try:
            PaymentGatewayData_CRYPTNUMValue = 5
        except JException:
            PaymentGatewayData_CRYPTNUMFailed = true
            raise
    elif PaymentGatewayData_CRYPTNUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_CRYPTNUMValue


var PaymentGatewayData_IDValue: PaymentGatewayData
var PaymentGatewayData_IDSet = false
var PaymentGatewayData_IDFailed = false
proc ID*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_IDSet:
        PaymentGatewayData_IDSet = true
        try:
            PaymentGatewayData_IDValue = newPaymentGatewayData("PAYMENTGATEWAY_ID")
        except JException:
            PaymentGatewayData_IDFailed = true
            raise
    elif PaymentGatewayData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_IDValue

var PaymentGatewayData_NAMEValue: PaymentGatewayData
var PaymentGatewayData_NAMESet = false
var PaymentGatewayData_NAMEFailed = false
proc NAME*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_NAMESet:
        PaymentGatewayData_NAMESet = true
        try:
            PaymentGatewayData_NAMEValue = newPaymentGatewayData("PAYMENTGATEWAY_NAME")
        except JException:
            PaymentGatewayData_NAMEFailed = true
            raise
    elif PaymentGatewayData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_NAMEValue

var PaymentGatewayData_VALUEValue: PaymentGatewayData
var PaymentGatewayData_VALUESet = false
var PaymentGatewayData_VALUEFailed = false
proc VALUE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_VALUESet:
        PaymentGatewayData_VALUESet = true
        try:
            PaymentGatewayData_VALUEValue = newPaymentGatewayData("PAYMENTGATEWAY_VALUE")
        except JException:
            PaymentGatewayData_VALUEFailed = true
            raise
    elif PaymentGatewayData_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_VALUEValue

var PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue: PaymentGatewayData
var PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet = false
var PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEFailed = false
proc PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet:
        PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet = true
        try:
            PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue = newPaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")
        except JException:
            PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEFailed = true
            raise
    elif PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue

var PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue: PaymentGatewayData
var PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet = false
var PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEFailed = false
proc PAYMENTPROCESSORINTERFACEFACTORYINTERFACE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet:
        PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet = true
        try:
            PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue = newPaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")
        except JException:
            PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEFailed = true
            raise
    elif PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue

var PaymentGatewayData_MODEValue: PaymentGatewayData
var PaymentGatewayData_MODESet = false
var PaymentGatewayData_MODEFailed = false
proc MODE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_MODESet:
        PaymentGatewayData_MODESet = true
        try:
            PaymentGatewayData_MODEValue = newPaymentGatewayData("MODE")
        except JException:
            PaymentGatewayData_MODEFailed = true
            raise
    elif PaymentGatewayData_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_MODEValue

var PaymentGatewayData_SERVERPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_SERVERPROTOCOLSet = false
var PaymentGatewayData_SERVERPROTOCOLFailed = false
proc SERVERPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPROTOCOLSet:
        PaymentGatewayData_SERVERPROTOCOLSet = true
        try:
            PaymentGatewayData_SERVERPROTOCOLValue = newPaymentGatewayData("SERVERPROTOCOL")
        except JException:
            PaymentGatewayData_SERVERPROTOCOLFailed = true
            raise
    elif PaymentGatewayData_SERVERPROTOCOLFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SERVERPROTOCOLValue

var PaymentGatewayData_SERVERValue: PaymentGatewayData
var PaymentGatewayData_SERVERSet = false
var PaymentGatewayData_SERVERFailed = false
proc SERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERSet:
        PaymentGatewayData_SERVERSet = true
        try:
            PaymentGatewayData_SERVERValue = newPaymentGatewayData("SERVER")
        except JException:
            PaymentGatewayData_SERVERFailed = true
            raise
    elif PaymentGatewayData_SERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SERVERValue

var PaymentGatewayData_SERVERPORTValue: PaymentGatewayData
var PaymentGatewayData_SERVERPORTSet = false
var PaymentGatewayData_SERVERPORTFailed = false
proc SERVERPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPORTSet:
        PaymentGatewayData_SERVERPORTSet = true
        try:
            PaymentGatewayData_SERVERPORTValue = newPaymentGatewayData("SERVERPORT")
        except JException:
            PaymentGatewayData_SERVERPORTFailed = true
            raise
    elif PaymentGatewayData_SERVERPORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SERVERPORTValue

var PaymentGatewayData_SERVERPATHValue: PaymentGatewayData
var PaymentGatewayData_SERVERPATHSet = false
var PaymentGatewayData_SERVERPATHFailed = false
proc SERVERPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPATHSet:
        PaymentGatewayData_SERVERPATHSet = true
        try:
            PaymentGatewayData_SERVERPATHValue = newPaymentGatewayData("SERVERPATH")
        except JException:
            PaymentGatewayData_SERVERPATHFailed = true
            raise
    elif PaymentGatewayData_SERVERPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SERVERPATHValue

var PaymentGatewayData_TESTPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_TESTPROTOCOLSet = false
var PaymentGatewayData_TESTPROTOCOLFailed = false
proc TESTPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPROTOCOLSet:
        PaymentGatewayData_TESTPROTOCOLSet = true
        try:
            PaymentGatewayData_TESTPROTOCOLValue = newPaymentGatewayData("TESTSERVERPROTOCOL")
        except JException:
            PaymentGatewayData_TESTPROTOCOLFailed = true
            raise
    elif PaymentGatewayData_TESTPROTOCOLFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_TESTPROTOCOLValue

var PaymentGatewayData_TESTSERVERValue: PaymentGatewayData
var PaymentGatewayData_TESTSERVERSet = false
var PaymentGatewayData_TESTSERVERFailed = false
proc TESTSERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTSERVERSet:
        PaymentGatewayData_TESTSERVERSet = true
        try:
            PaymentGatewayData_TESTSERVERValue = newPaymentGatewayData("TESTSERVER")
        except JException:
            PaymentGatewayData_TESTSERVERFailed = true
            raise
    elif PaymentGatewayData_TESTSERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_TESTSERVERValue

var PaymentGatewayData_TESTPORTValue: PaymentGatewayData
var PaymentGatewayData_TESTPORTSet = false
var PaymentGatewayData_TESTPORTFailed = false
proc TESTPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPORTSet:
        PaymentGatewayData_TESTPORTSet = true
        try:
            PaymentGatewayData_TESTPORTValue = newPaymentGatewayData("TESTPORT")
        except JException:
            PaymentGatewayData_TESTPORTFailed = true
            raise
    elif PaymentGatewayData_TESTPORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_TESTPORTValue

var PaymentGatewayData_TESTPATHValue: PaymentGatewayData
var PaymentGatewayData_TESTPATHSet = false
var PaymentGatewayData_TESTPATHFailed = false
proc TESTPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPATHSet:
        PaymentGatewayData_TESTPATHSet = true
        try:
            PaymentGatewayData_TESTPATHValue = newPaymentGatewayData("TESTSERVERPATH")
        except JException:
            PaymentGatewayData_TESTPATHFailed = true
            raise
    elif PaymentGatewayData_TESTPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_TESTPATHValue

var PaymentGatewayData_TIMEOUTValue: PaymentGatewayData
var PaymentGatewayData_TIMEOUTSet = false
var PaymentGatewayData_TIMEOUTFailed = false
proc TIMEOUT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TIMEOUTSet:
        PaymentGatewayData_TIMEOUTSet = true
        try:
            PaymentGatewayData_TIMEOUTValue = newPaymentGatewayData("TIMEOUT")
        except JException:
            PaymentGatewayData_TIMEOUTFailed = true
            raise
    elif PaymentGatewayData_TIMEOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_TIMEOUTValue

var PaymentGatewayData_PROXYPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_PROXYPROTOCOLSet = false
var PaymentGatewayData_PROXYPROTOCOLFailed = false
proc PROXYPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPROTOCOLSet:
        PaymentGatewayData_PROXYPROTOCOLSet = true
        try:
            PaymentGatewayData_PROXYPROTOCOLValue = newPaymentGatewayData("PROXYPROTOCOL")
        except JException:
            PaymentGatewayData_PROXYPROTOCOLFailed = true
            raise
    elif PaymentGatewayData_PROXYPROTOCOLFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYPROTOCOLValue

var PaymentGatewayData_PROXYSERVERValue: PaymentGatewayData
var PaymentGatewayData_PROXYSERVERSet = false
var PaymentGatewayData_PROXYSERVERFailed = false
proc PROXYSERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYSERVERSet:
        PaymentGatewayData_PROXYSERVERSet = true
        try:
            PaymentGatewayData_PROXYSERVERValue = newPaymentGatewayData("PROXYSERVER")
        except JException:
            PaymentGatewayData_PROXYSERVERFailed = true
            raise
    elif PaymentGatewayData_PROXYSERVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYSERVERValue

var PaymentGatewayData_PROXYPATHValue: PaymentGatewayData
var PaymentGatewayData_PROXYPATHSet = false
var PaymentGatewayData_PROXYPATHFailed = false
proc PROXYPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPATHSet:
        PaymentGatewayData_PROXYPATHSet = true
        try:
            PaymentGatewayData_PROXYPATHValue = newPaymentGatewayData("PROXYPATH")
        except JException:
            PaymentGatewayData_PROXYPATHFailed = true
            raise
    elif PaymentGatewayData_PROXYPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYPATHValue

var PaymentGatewayData_PROXYUSERNAMEValue: PaymentGatewayData
var PaymentGatewayData_PROXYUSERNAMESet = false
var PaymentGatewayData_PROXYUSERNAMEFailed = false
proc PROXYUSERNAME*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYUSERNAMESet:
        PaymentGatewayData_PROXYUSERNAMESet = true
        try:
            PaymentGatewayData_PROXYUSERNAMEValue = newPaymentGatewayData("PROXYUSERNAME")
        except JException:
            PaymentGatewayData_PROXYUSERNAMEFailed = true
            raise
    elif PaymentGatewayData_PROXYUSERNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYUSERNAMEValue

var PaymentGatewayData_PROXYPASSWORDValue: PaymentGatewayData
var PaymentGatewayData_PROXYPASSWORDSet = false
var PaymentGatewayData_PROXYPASSWORDFailed = false
proc PROXYPASSWORD*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPASSWORDSet:
        PaymentGatewayData_PROXYPASSWORDSet = true
        try:
            PaymentGatewayData_PROXYPASSWORDValue = newPaymentGatewayData("PROXYPASSWORD")
        except JException:
            PaymentGatewayData_PROXYPASSWORDFailed = true
            raise
    elif PaymentGatewayData_PROXYPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYPASSWORDValue

var PaymentGatewayData_PROXYPORTValue: PaymentGatewayData
var PaymentGatewayData_PROXYPORTSet = false
var PaymentGatewayData_PROXYPORTFailed = false
proc PROXYPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPORTSet:
        PaymentGatewayData_PROXYPORTSet = true
        try:
            PaymentGatewayData_PROXYPORTValue = newPaymentGatewayData("PROXYPORT")
        except JException:
            PaymentGatewayData_PROXYPORTFailed = true
            raise
    elif PaymentGatewayData_PROXYPORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYPORTValue

var PaymentGatewayData_PROXYTIMEOUTValue: PaymentGatewayData
var PaymentGatewayData_PROXYTIMEOUTSet = false
var PaymentGatewayData_PROXYTIMEOUTFailed = false
proc PROXYTIMEOUT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYTIMEOUTSet:
        PaymentGatewayData_PROXYTIMEOUTSet = true
        try:
            PaymentGatewayData_PROXYTIMEOUTValue = newPaymentGatewayData("PROXYTIMEOUT")
        except JException:
            PaymentGatewayData_PROXYTIMEOUTFailed = true
            raise
    elif PaymentGatewayData_PROXYTIMEOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_PROXYTIMEOUTValue

var PaymentGatewayData_SPECIAL1Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL1Set = false
var PaymentGatewayData_SPECIAL1Failed = false
proc SPECIAL1*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL1Set:
        PaymentGatewayData_SPECIAL1Set = true
        try:
            PaymentGatewayData_SPECIAL1Value = newPaymentGatewayData("SPECIAL1")
        except JException:
            PaymentGatewayData_SPECIAL1Failed = true
            raise
    elif PaymentGatewayData_SPECIAL1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL1Value

var PaymentGatewayData_SPECIAL2Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL2Set = false
var PaymentGatewayData_SPECIAL2Failed = false
proc SPECIAL2*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL2Set:
        PaymentGatewayData_SPECIAL2Set = true
        try:
            PaymentGatewayData_SPECIAL2Value = newPaymentGatewayData("SPECIAL2")
        except JException:
            PaymentGatewayData_SPECIAL2Failed = true
            raise
    elif PaymentGatewayData_SPECIAL2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL2Value

var PaymentGatewayData_SPECIAL3Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL3Set = false
var PaymentGatewayData_SPECIAL3Failed = false
proc SPECIAL3*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL3Set:
        PaymentGatewayData_SPECIAL3Set = true
        try:
            PaymentGatewayData_SPECIAL3Value = newPaymentGatewayData("SPECIAL3")
        except JException:
            PaymentGatewayData_SPECIAL3Failed = true
            raise
    elif PaymentGatewayData_SPECIAL3Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL3Value

var PaymentGatewayData_SPECIAL4Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL4Set = false
var PaymentGatewayData_SPECIAL4Failed = false
proc SPECIAL4*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL4Set:
        PaymentGatewayData_SPECIAL4Set = true
        try:
            PaymentGatewayData_SPECIAL4Value = newPaymentGatewayData("SPECIAL4")
        except JException:
            PaymentGatewayData_SPECIAL4Failed = true
            raise
    elif PaymentGatewayData_SPECIAL4Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL4Value

var PaymentGatewayData_SPECIAL5Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL5Set = false
var PaymentGatewayData_SPECIAL5Failed = false
proc SPECIAL5*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL5Set:
        PaymentGatewayData_SPECIAL5Set = true
        try:
            PaymentGatewayData_SPECIAL5Value = newPaymentGatewayData("SPECIAL5")
        except JException:
            PaymentGatewayData_SPECIAL5Failed = true
            raise
    elif PaymentGatewayData_SPECIAL5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL5Value

var PaymentGatewayData_SPECIAL6Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL6Set = false
var PaymentGatewayData_SPECIAL6Failed = false
proc SPECIAL6*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL6Set:
        PaymentGatewayData_SPECIAL6Set = true
        try:
            PaymentGatewayData_SPECIAL6Value = newPaymentGatewayData("SPECIAL6")
        except JException:
            PaymentGatewayData_SPECIAL6Failed = true
            raise
    elif PaymentGatewayData_SPECIAL6Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL6Value

var PaymentGatewayData_SPECIAL7Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL7Set = false
var PaymentGatewayData_SPECIAL7Failed = false
proc SPECIAL7*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL7Set:
        PaymentGatewayData_SPECIAL7Set = true
        try:
            PaymentGatewayData_SPECIAL7Value = newPaymentGatewayData("SPECIAL7")
        except JException:
            PaymentGatewayData_SPECIAL7Failed = true
            raise
    elif PaymentGatewayData_SPECIAL7Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL7Value

var PaymentGatewayData_SPECIAL8Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL8Set = false
var PaymentGatewayData_SPECIAL8Failed = false
proc SPECIAL8*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL8Set:
        PaymentGatewayData_SPECIAL8Set = true
        try:
            PaymentGatewayData_SPECIAL8Value = newPaymentGatewayData("SPECIAL8")
        except JException:
            PaymentGatewayData_SPECIAL8Failed = true
            raise
    elif PaymentGatewayData_SPECIAL8Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL8Value

var PaymentGatewayData_SPECIAL9Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL9Set = false
var PaymentGatewayData_SPECIAL9Failed = false
proc SPECIAL9*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL9Set:
        PaymentGatewayData_SPECIAL9Set = true
        try:
            PaymentGatewayData_SPECIAL9Value = newPaymentGatewayData("SPECIAL9")
        except JException:
            PaymentGatewayData_SPECIAL9Failed = true
            raise
    elif PaymentGatewayData_SPECIAL9Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayData")
    PaymentGatewayData_SPECIAL9Value


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayData(this: PaymentGatewayData) =
    
    discard

proc initPaymentGatewayData*(this: PaymentGatewayData, value: string) =
        this.initFieldsPaymentGatewayData()
        this.key = value

proc newPaymentGatewayData*(value: string): PaymentGatewayData =
    result = jnewNamed(PaymentGatewayData(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData")
    initPaymentGatewayData(result, value)

method toString*(this: PaymentGatewayData): string {.discardable.} =
        return this.key

when defined(jStaticCheck):
    proc jStaticCheckPaymentGatewayData() {.used.} =
        discard PaymentGatewayData.ID
        discard PaymentGatewayData.NAME
        discard PaymentGatewayData.VALUE
        discard PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE
        discard PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE
        discard PaymentGatewayData.MODE
        discard PaymentGatewayData.SERVERPROTOCOL
        discard PaymentGatewayData.SERVER
        discard PaymentGatewayData.SERVERPORT
        discard PaymentGatewayData.SERVERPATH
        discard PaymentGatewayData.TESTPROTOCOL
        discard PaymentGatewayData.TESTSERVER
        discard PaymentGatewayData.TESTPORT
        discard PaymentGatewayData.TESTPATH
        discard PaymentGatewayData.TIMEOUT
        discard PaymentGatewayData.PROXYPROTOCOL
        discard PaymentGatewayData.PROXYSERVER
        discard PaymentGatewayData.PROXYPATH
        discard PaymentGatewayData.PROXYUSERNAME
        discard PaymentGatewayData.PROXYPASSWORD
        discard PaymentGatewayData.PROXYPORT
        discard PaymentGatewayData.PROXYTIMEOUT
        discard PaymentGatewayData.SPECIAL1
        discard PaymentGatewayData.SPECIAL2
        discard PaymentGatewayData.SPECIAL3
        discard PaymentGatewayData.SPECIAL4
        discard PaymentGatewayData.SPECIAL5
        discard PaymentGatewayData.SPECIAL6
        discard PaymentGatewayData.SPECIAL7
        discard PaymentGatewayData.SPECIAL8
        discard PaymentGatewayData.SPECIAL9


when defined(jClinits):
    proc jclinitPaymentGatewayData*() =
        discard PaymentGatewayData.ID
        discard PaymentGatewayData.NAME
        discard PaymentGatewayData.VALUE
        discard PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE
        discard PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE
        discard PaymentGatewayData.MODE
        discard PaymentGatewayData.SERVERPROTOCOL
        discard PaymentGatewayData.SERVER
        discard PaymentGatewayData.SERVERPORT
        discard PaymentGatewayData.SERVERPATH
        discard PaymentGatewayData.TESTPROTOCOL
        discard PaymentGatewayData.TESTSERVER
        discard PaymentGatewayData.TESTPORT
        discard PaymentGatewayData.TESTPATH
        discard PaymentGatewayData.TIMEOUT
        discard PaymentGatewayData.PROXYPROTOCOL
        discard PaymentGatewayData.PROXYSERVER
        discard PaymentGatewayData.PROXYPATH
        discard PaymentGatewayData.PROXYUSERNAME
        discard PaymentGatewayData.PROXYPASSWORD
        discard PaymentGatewayData.PROXYPORT
        discard PaymentGatewayData.PROXYTIMEOUT
        discard PaymentGatewayData.SPECIAL1
        discard PaymentGatewayData.SPECIAL2
        discard PaymentGatewayData.SPECIAL3
        discard PaymentGatewayData.SPECIAL4
        discard PaymentGatewayData.SPECIAL5
        discard PaymentGatewayData.SPECIAL6
        discard PaymentGatewayData.SPECIAL7
        discard PaymentGatewayData.SPECIAL8
        discard PaymentGatewayData.SPECIAL9


