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
# package org.allbinary.business.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PaymentData* = ref object of JObject

proc newPaymentData*(): PaymentData

var PaymentData_MINValue: int32
var PaymentData_MINSet = false
proc MIN*(t: typedesc[PaymentData]): int32 =
    if not PaymentData_MINSet:
        PaymentData_MINSet = true
        PaymentData_MINValue = 4
    PaymentData_MINValue

var PaymentData_MAXValue: int32
var PaymentData_MAXSet = false
proc MAX*(t: typedesc[PaymentData]): int32 =
    if not PaymentData_MAXSet:
        PaymentData_MAXSet = true
        PaymentData_MAXValue = 19
    PaymentData_MAXValue

var PaymentData_ADDNEWValue: string
var PaymentData_ADDNEWSet = false
proc ADDNEW*(t: typedesc[PaymentData]): string =
    if not PaymentData_ADDNEWSet:
        PaymentData_ADDNEWSet = true
        PaymentData_ADDNEWValue = "Add New Payment"
    PaymentData_ADDNEWValue

var PaymentData_VIEWValue: string
var PaymentData_VIEWSet = false
proc VIEW*(t: typedesc[PaymentData]): string =
    if not PaymentData_VIEWSet:
        PaymentData_VIEWSet = true
        PaymentData_VIEWValue = "View Payment"
    PaymentData_VIEWValue

var PaymentData_SELECTValue: string
var PaymentData_SELECTSet = false
proc SELECT*(t: typedesc[PaymentData]): string =
    if not PaymentData_SELECTSet:
        PaymentData_SELECTSet = true
        PaymentData_SELECTValue = "Select Payment"
    PaymentData_SELECTValue

var PaymentData_CHANGEValue: string
var PaymentData_CHANGESet = false
proc CHANGE*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHANGESet:
        PaymentData_CHANGESet = true
        PaymentData_CHANGEValue = "Change Payment"
    PaymentData_CHANGEValue

var PaymentData_PAYMENTValue: string
var PaymentData_PAYMENTSet = false
proc PAYMENT*(t: typedesc[PaymentData]): string =
    if not PaymentData_PAYMENTSet:
        PaymentData_PAYMENTSet = true
        PaymentData_PAYMENTValue = "PAYMENT"
    PaymentData_PAYMENTValue

var PaymentData_METHODValue: string
var PaymentData_METHODSet = false
proc METHOD*(t: typedesc[PaymentData]): string =
    if not PaymentData_METHODSet:
        PaymentData_METHODSet = true
        PaymentData_METHODValue = "PAYMENT_METHOD"
    PaymentData_METHODValue

var PaymentData_IDValue: string
var PaymentData_IDSet = false
proc ID*(t: typedesc[PaymentData]): string =
    if not PaymentData_IDSet:
        PaymentData_IDSet = true
        PaymentData_IDValue = "PAYMENT_ID"
    PaymentData_IDValue

var PaymentData_NUMBERStaticValue: string
var PaymentData_NUMBERStaticSet = false
proc NUMBERStatic*(t: typedesc[PaymentData]): string =
    if not PaymentData_NUMBERStaticSet:
        PaymentData_NUMBERStaticSet = true
        PaymentData_NUMBERStaticValue = "PAYMENT_NUMBER"
    PaymentData_NUMBERStaticValue

var PaymentData_NAMEValue: string
var PaymentData_NAMESet = false
proc NAME*(t: typedesc[PaymentData]): string =
    if not PaymentData_NAMESet:
        PaymentData_NAMESet = true
        PaymentData_NAMEValue = "PAYMENT_NAME"
    PaymentData_NAMEValue

var PaymentData_TYPEValue: string
var PaymentData_TYPESet = false
proc TYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TYPESet:
        PaymentData_TYPESet = true
        PaymentData_TYPEValue = "PAYMENT_TYPE"
    PaymentData_TYPEValue

var PaymentData_EXPIRATIONValue: string
var PaymentData_EXPIRATIONSet = false
proc EXPIRATION*(t: typedesc[PaymentData]): string =
    if not PaymentData_EXPIRATIONSet:
        PaymentData_EXPIRATIONSet = true
        PaymentData_EXPIRATIONValue = "PAYMENT_EXPIRATION"
    PaymentData_EXPIRATIONValue

var PaymentData_TENDERTYPEValue: string
var PaymentData_TENDERTYPESet = false
proc TENDERTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TENDERTYPESet:
        PaymentData_TENDERTYPESet = true
        PaymentData_TENDERTYPEValue = "PAYMENT_TENDERTYPE"
    PaymentData_TENDERTYPEValue

var PaymentData_TRANSACTIONTYPEValue: string
var PaymentData_TRANSACTIONTYPESet = false
proc TRANSACTIONTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TRANSACTIONTYPESet:
        PaymentData_TRANSACTIONTYPESet = true
        PaymentData_TRANSACTIONTYPEValue = "PAYMENT_TRANSACTIONTYPE"
    PaymentData_TRANSACTIONTYPEValue

var PaymentData_ABAValue: string
var PaymentData_ABASet = false
proc ABA*(t: typedesc[PaymentData]): string =
    if not PaymentData_ABASet:
        PaymentData_ABASet = true
        PaymentData_ABAValue = "PAYMENT_ABA"
    PaymentData_ABAValue

var PaymentData_ACCOUNTValue: string
var PaymentData_ACCOUNTSet = false
proc ACCOUNT*(t: typedesc[PaymentData]): string =
    if not PaymentData_ACCOUNTSet:
        PaymentData_ACCOUNTSet = true
        PaymentData_ACCOUNTValue = "PAYMENT_ACCOUNT"
    PaymentData_ACCOUNTValue

var PaymentData_ACCOUNTTYPEValue: string
var PaymentData_ACCOUNTTYPESet = false
proc ACCOUNTTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_ACCOUNTTYPESet:
        PaymentData_ACCOUNTTYPESet = true
        PaymentData_ACCOUNTTYPEValue = "PAYMENT_ACCOUNTTYPE"
    PaymentData_ACCOUNTTYPEValue

var PaymentData_AUTHORIZATIONCODEValue: string
var PaymentData_AUTHORIZATIONCODESet = false
proc AUTHORIZATIONCODE*(t: typedesc[PaymentData]): string =
    if not PaymentData_AUTHORIZATIONCODESet:
        PaymentData_AUTHORIZATIONCODESet = true
        PaymentData_AUTHORIZATIONCODEValue = "PAYMENT_AUTHORIZATIONCODE"
    PaymentData_AUTHORIZATIONCODEValue

var PaymentData_CHECKNUMBERValue: string
var PaymentData_CHECKNUMBERSet = false
proc CHECKNUMBER*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHECKNUMBERSet:
        PaymentData_CHECKNUMBERSet = true
        PaymentData_CHECKNUMBERValue = "PAYMENT_CHECKNUMBER"
    PaymentData_CHECKNUMBERValue

var PaymentData_CHECKTYPEValue: string
var PaymentData_CHECKTYPESet = false
proc CHECKTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHECKTYPESet:
        PaymentData_CHECKTYPESet = true
        PaymentData_CHECKTYPEValue = "PAYMENT_CHECKTYPE"
    PaymentData_CHECKTYPEValue

var PaymentData_DRIVERSLICENSEValue: string
var PaymentData_DRIVERSLICENSESet = false
proc DRIVERSLICENSE*(t: typedesc[PaymentData]): string =
    if not PaymentData_DRIVERSLICENSESet:
        PaymentData_DRIVERSLICENSESet = true
        PaymentData_DRIVERSLICENSEValue = "PAYMENT_DRIVERSLICENSE"
    PaymentData_DRIVERSLICENSEValue

var PaymentData_MAGNETICINKCHECKREADERValue: string
var PaymentData_MAGNETICINKCHECKREADERSet = false
proc MAGNETICINKCHECKREADER*(t: typedesc[PaymentData]): string =
    if not PaymentData_MAGNETICINKCHECKREADERSet:
        PaymentData_MAGNETICINKCHECKREADERSet = true
        PaymentData_MAGNETICINKCHECKREADERValue = "PAYMENT_MAGNETICINKCHECKREADER"
    PaymentData_MAGNETICINKCHECKREADERValue



proc initPaymentData*(this: PaymentData) =
    discard

proc newPaymentData*(): PaymentData =
    result = PaymentData()
    initPaymentData(result)

