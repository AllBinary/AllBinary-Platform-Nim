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
proc CRYPTNUM*(t: typedesc[PaymentGatewayData]): int32 =
    if not PaymentGatewayData_CRYPTNUMSet:
        PaymentGatewayData_CRYPTNUMSet = true
        PaymentGatewayData_CRYPTNUMValue = 5
    PaymentGatewayData_CRYPTNUMValue


var PaymentGatewayData_IDValue: PaymentGatewayData
var PaymentGatewayData_IDSet = false
proc ID*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_IDSet:
        PaymentGatewayData_IDSet = true
        PaymentGatewayData_IDValue = newPaymentGatewayData("PAYMENTGATEWAY_ID")
    PaymentGatewayData_IDValue

var PaymentGatewayData_NAMEValue: PaymentGatewayData
var PaymentGatewayData_NAMESet = false
proc NAME*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_NAMESet:
        PaymentGatewayData_NAMESet = true
        PaymentGatewayData_NAMEValue = newPaymentGatewayData("PAYMENTGATEWAY_NAME")
    PaymentGatewayData_NAMEValue

var PaymentGatewayData_VALUEValue: PaymentGatewayData
var PaymentGatewayData_VALUESet = false
proc VALUE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_VALUESet:
        PaymentGatewayData_VALUESet = true
        PaymentGatewayData_VALUEValue = newPaymentGatewayData("PAYMENTGATEWAY_VALUE")
    PaymentGatewayData_VALUEValue

var PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue: PaymentGatewayData
var PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet = false
proc PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet:
        PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACESet = true
        PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue = newPaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")
    PaymentGatewayData_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACEValue

var PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue: PaymentGatewayData
var PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet = false
proc PAYMENTPROCESSORINTERFACEFACTORYINTERFACE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet:
        PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACESet = true
        PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue = newPaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")
    PaymentGatewayData_PAYMENTPROCESSORINTERFACEFACTORYINTERFACEValue

var PaymentGatewayData_MODEValue: PaymentGatewayData
var PaymentGatewayData_MODESet = false
proc MODE*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_MODESet:
        PaymentGatewayData_MODESet = true
        PaymentGatewayData_MODEValue = newPaymentGatewayData("MODE")
    PaymentGatewayData_MODEValue

var PaymentGatewayData_SERVERPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_SERVERPROTOCOLSet = false
proc SERVERPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPROTOCOLSet:
        PaymentGatewayData_SERVERPROTOCOLSet = true
        PaymentGatewayData_SERVERPROTOCOLValue = newPaymentGatewayData("SERVERPROTOCOL")
    PaymentGatewayData_SERVERPROTOCOLValue

var PaymentGatewayData_SERVERValue: PaymentGatewayData
var PaymentGatewayData_SERVERSet = false
proc SERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERSet:
        PaymentGatewayData_SERVERSet = true
        PaymentGatewayData_SERVERValue = newPaymentGatewayData("SERVER")
    PaymentGatewayData_SERVERValue

var PaymentGatewayData_SERVERPORTValue: PaymentGatewayData
var PaymentGatewayData_SERVERPORTSet = false
proc SERVERPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPORTSet:
        PaymentGatewayData_SERVERPORTSet = true
        PaymentGatewayData_SERVERPORTValue = newPaymentGatewayData("SERVERPORT")
    PaymentGatewayData_SERVERPORTValue

var PaymentGatewayData_SERVERPATHValue: PaymentGatewayData
var PaymentGatewayData_SERVERPATHSet = false
proc SERVERPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SERVERPATHSet:
        PaymentGatewayData_SERVERPATHSet = true
        PaymentGatewayData_SERVERPATHValue = newPaymentGatewayData("SERVERPATH")
    PaymentGatewayData_SERVERPATHValue

var PaymentGatewayData_TESTPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_TESTPROTOCOLSet = false
proc TESTPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPROTOCOLSet:
        PaymentGatewayData_TESTPROTOCOLSet = true
        PaymentGatewayData_TESTPROTOCOLValue = newPaymentGatewayData("TESTSERVERPROTOCOL")
    PaymentGatewayData_TESTPROTOCOLValue

var PaymentGatewayData_TESTSERVERValue: PaymentGatewayData
var PaymentGatewayData_TESTSERVERSet = false
proc TESTSERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTSERVERSet:
        PaymentGatewayData_TESTSERVERSet = true
        PaymentGatewayData_TESTSERVERValue = newPaymentGatewayData("TESTSERVER")
    PaymentGatewayData_TESTSERVERValue

var PaymentGatewayData_TESTPORTValue: PaymentGatewayData
var PaymentGatewayData_TESTPORTSet = false
proc TESTPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPORTSet:
        PaymentGatewayData_TESTPORTSet = true
        PaymentGatewayData_TESTPORTValue = newPaymentGatewayData("TESTPORT")
    PaymentGatewayData_TESTPORTValue

var PaymentGatewayData_TESTPATHValue: PaymentGatewayData
var PaymentGatewayData_TESTPATHSet = false
proc TESTPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TESTPATHSet:
        PaymentGatewayData_TESTPATHSet = true
        PaymentGatewayData_TESTPATHValue = newPaymentGatewayData("TESTSERVERPATH")
    PaymentGatewayData_TESTPATHValue

var PaymentGatewayData_TIMEOUTValue: PaymentGatewayData
var PaymentGatewayData_TIMEOUTSet = false
proc TIMEOUT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_TIMEOUTSet:
        PaymentGatewayData_TIMEOUTSet = true
        PaymentGatewayData_TIMEOUTValue = newPaymentGatewayData("TIMEOUT")
    PaymentGatewayData_TIMEOUTValue

var PaymentGatewayData_PROXYPROTOCOLValue: PaymentGatewayData
var PaymentGatewayData_PROXYPROTOCOLSet = false
proc PROXYPROTOCOL*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPROTOCOLSet:
        PaymentGatewayData_PROXYPROTOCOLSet = true
        PaymentGatewayData_PROXYPROTOCOLValue = newPaymentGatewayData("PROXYPROTOCOL")
    PaymentGatewayData_PROXYPROTOCOLValue

var PaymentGatewayData_PROXYSERVERValue: PaymentGatewayData
var PaymentGatewayData_PROXYSERVERSet = false
proc PROXYSERVER*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYSERVERSet:
        PaymentGatewayData_PROXYSERVERSet = true
        PaymentGatewayData_PROXYSERVERValue = newPaymentGatewayData("PROXYSERVER")
    PaymentGatewayData_PROXYSERVERValue

var PaymentGatewayData_PROXYPATHValue: PaymentGatewayData
var PaymentGatewayData_PROXYPATHSet = false
proc PROXYPATH*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPATHSet:
        PaymentGatewayData_PROXYPATHSet = true
        PaymentGatewayData_PROXYPATHValue = newPaymentGatewayData("PROXYPATH")
    PaymentGatewayData_PROXYPATHValue

var PaymentGatewayData_PROXYUSERNAMEValue: PaymentGatewayData
var PaymentGatewayData_PROXYUSERNAMESet = false
proc PROXYUSERNAME*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYUSERNAMESet:
        PaymentGatewayData_PROXYUSERNAMESet = true
        PaymentGatewayData_PROXYUSERNAMEValue = newPaymentGatewayData("PROXYUSERNAME")
    PaymentGatewayData_PROXYUSERNAMEValue

var PaymentGatewayData_PROXYPASSWORDValue: PaymentGatewayData
var PaymentGatewayData_PROXYPASSWORDSet = false
proc PROXYPASSWORD*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPASSWORDSet:
        PaymentGatewayData_PROXYPASSWORDSet = true
        PaymentGatewayData_PROXYPASSWORDValue = newPaymentGatewayData("PROXYPASSWORD")
    PaymentGatewayData_PROXYPASSWORDValue

var PaymentGatewayData_PROXYPORTValue: PaymentGatewayData
var PaymentGatewayData_PROXYPORTSet = false
proc PROXYPORT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYPORTSet:
        PaymentGatewayData_PROXYPORTSet = true
        PaymentGatewayData_PROXYPORTValue = newPaymentGatewayData("PROXYPORT")
    PaymentGatewayData_PROXYPORTValue

var PaymentGatewayData_PROXYTIMEOUTValue: PaymentGatewayData
var PaymentGatewayData_PROXYTIMEOUTSet = false
proc PROXYTIMEOUT*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_PROXYTIMEOUTSet:
        PaymentGatewayData_PROXYTIMEOUTSet = true
        PaymentGatewayData_PROXYTIMEOUTValue = newPaymentGatewayData("PROXYTIMEOUT")
    PaymentGatewayData_PROXYTIMEOUTValue

var PaymentGatewayData_SPECIAL1Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL1Set = false
proc SPECIAL1*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL1Set:
        PaymentGatewayData_SPECIAL1Set = true
        PaymentGatewayData_SPECIAL1Value = newPaymentGatewayData("SPECIAL1")
    PaymentGatewayData_SPECIAL1Value

var PaymentGatewayData_SPECIAL2Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL2Set = false
proc SPECIAL2*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL2Set:
        PaymentGatewayData_SPECIAL2Set = true
        PaymentGatewayData_SPECIAL2Value = newPaymentGatewayData("SPECIAL2")
    PaymentGatewayData_SPECIAL2Value

var PaymentGatewayData_SPECIAL3Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL3Set = false
proc SPECIAL3*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL3Set:
        PaymentGatewayData_SPECIAL3Set = true
        PaymentGatewayData_SPECIAL3Value = newPaymentGatewayData("SPECIAL3")
    PaymentGatewayData_SPECIAL3Value

var PaymentGatewayData_SPECIAL4Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL4Set = false
proc SPECIAL4*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL4Set:
        PaymentGatewayData_SPECIAL4Set = true
        PaymentGatewayData_SPECIAL4Value = newPaymentGatewayData("SPECIAL4")
    PaymentGatewayData_SPECIAL4Value

var PaymentGatewayData_SPECIAL5Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL5Set = false
proc SPECIAL5*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL5Set:
        PaymentGatewayData_SPECIAL5Set = true
        PaymentGatewayData_SPECIAL5Value = newPaymentGatewayData("SPECIAL5")
    PaymentGatewayData_SPECIAL5Value

var PaymentGatewayData_SPECIAL6Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL6Set = false
proc SPECIAL6*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL6Set:
        PaymentGatewayData_SPECIAL6Set = true
        PaymentGatewayData_SPECIAL6Value = newPaymentGatewayData("SPECIAL6")
    PaymentGatewayData_SPECIAL6Value

var PaymentGatewayData_SPECIAL7Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL7Set = false
proc SPECIAL7*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL7Set:
        PaymentGatewayData_SPECIAL7Set = true
        PaymentGatewayData_SPECIAL7Value = newPaymentGatewayData("SPECIAL7")
    PaymentGatewayData_SPECIAL7Value

var PaymentGatewayData_SPECIAL8Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL8Set = false
proc SPECIAL8*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL8Set:
        PaymentGatewayData_SPECIAL8Set = true
        PaymentGatewayData_SPECIAL8Value = newPaymentGatewayData("SPECIAL8")
    PaymentGatewayData_SPECIAL8Value

var PaymentGatewayData_SPECIAL9Value: PaymentGatewayData
var PaymentGatewayData_SPECIAL9Set = false
proc SPECIAL9*(t: typedesc[PaymentGatewayData]): PaymentGatewayData =
    if not PaymentGatewayData_SPECIAL9Set:
        PaymentGatewayData_SPECIAL9Set = true
        PaymentGatewayData_SPECIAL9Value = newPaymentGatewayData("SPECIAL9")
    PaymentGatewayData_SPECIAL9Value


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayData(this: PaymentGatewayData) =
    
    discard

proc initPaymentGatewayData*(this: PaymentGatewayData, value: string) =
        this.initFieldsPaymentGatewayData()
        this.key = value

proc newPaymentGatewayData*(value: string): PaymentGatewayData =
    result = PaymentGatewayData()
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


