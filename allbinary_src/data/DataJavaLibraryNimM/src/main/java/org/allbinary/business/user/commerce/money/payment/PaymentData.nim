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
var PaymentData_MINFailed = false
proc MIN*(t: typedesc[PaymentData]): int32 =
    if not PaymentData_MINSet:
        PaymentData_MINSet = true
        try:
            PaymentData_MINValue = 4
        except JException:
            PaymentData_MINFailed = true
            raise
    elif PaymentData_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_MINValue

var PaymentData_MAXValue: int32
var PaymentData_MAXSet = false
var PaymentData_MAXFailed = false
proc MAX*(t: typedesc[PaymentData]): int32 =
    if not PaymentData_MAXSet:
        PaymentData_MAXSet = true
        try:
            PaymentData_MAXValue = 19
        except JException:
            PaymentData_MAXFailed = true
            raise
    elif PaymentData_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_MAXValue

var PaymentData_ADDNEWValue: string
var PaymentData_ADDNEWSet = false
var PaymentData_ADDNEWFailed = false
proc ADDNEW*(t: typedesc[PaymentData]): string =
    if not PaymentData_ADDNEWSet:
        PaymentData_ADDNEWSet = true
        try:
            PaymentData_ADDNEWValue = "Add New Payment"
        except JException:
            PaymentData_ADDNEWFailed = true
            raise
    elif PaymentData_ADDNEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_ADDNEWValue

var PaymentData_VIEWValue: string
var PaymentData_VIEWSet = false
var PaymentData_VIEWFailed = false
proc VIEW*(t: typedesc[PaymentData]): string =
    if not PaymentData_VIEWSet:
        PaymentData_VIEWSet = true
        try:
            PaymentData_VIEWValue = "View Payment"
        except JException:
            PaymentData_VIEWFailed = true
            raise
    elif PaymentData_VIEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_VIEWValue

var PaymentData_SELECTValue: string
var PaymentData_SELECTSet = false
var PaymentData_SELECTFailed = false
proc SELECT*(t: typedesc[PaymentData]): string =
    if not PaymentData_SELECTSet:
        PaymentData_SELECTSet = true
        try:
            PaymentData_SELECTValue = "Select Payment"
        except JException:
            PaymentData_SELECTFailed = true
            raise
    elif PaymentData_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_SELECTValue

var PaymentData_CHANGEValue: string
var PaymentData_CHANGESet = false
var PaymentData_CHANGEFailed = false
proc CHANGE*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHANGESet:
        PaymentData_CHANGESet = true
        try:
            PaymentData_CHANGEValue = "Change Payment"
        except JException:
            PaymentData_CHANGEFailed = true
            raise
    elif PaymentData_CHANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_CHANGEValue

var PaymentData_PAYMENTValue: string
var PaymentData_PAYMENTSet = false
var PaymentData_PAYMENTFailed = false
proc PAYMENT*(t: typedesc[PaymentData]): string =
    if not PaymentData_PAYMENTSet:
        PaymentData_PAYMENTSet = true
        try:
            PaymentData_PAYMENTValue = "PAYMENT"
        except JException:
            PaymentData_PAYMENTFailed = true
            raise
    elif PaymentData_PAYMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_PAYMENTValue

var PaymentData_METHODValue: string
var PaymentData_METHODSet = false
var PaymentData_METHODFailed = false
proc METHOD*(t: typedesc[PaymentData]): string =
    if not PaymentData_METHODSet:
        PaymentData_METHODSet = true
        try:
            PaymentData_METHODValue = "PAYMENT_METHOD"
        except JException:
            PaymentData_METHODFailed = true
            raise
    elif PaymentData_METHODFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_METHODValue

var PaymentData_IDValue: string
var PaymentData_IDSet = false
var PaymentData_IDFailed = false
proc ID*(t: typedesc[PaymentData]): string =
    if not PaymentData_IDSet:
        PaymentData_IDSet = true
        try:
            PaymentData_IDValue = "PAYMENT_ID"
        except JException:
            PaymentData_IDFailed = true
            raise
    elif PaymentData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_IDValue

var PaymentData_NUMBERStaticValue: string
var PaymentData_NUMBERStaticSet = false
var PaymentData_NUMBERStaticFailed = false
proc NUMBERStatic*(t: typedesc[PaymentData]): string =
    if not PaymentData_NUMBERStaticSet:
        PaymentData_NUMBERStaticSet = true
        try:
            PaymentData_NUMBERStaticValue = "PAYMENT_NUMBER"
        except JException:
            PaymentData_NUMBERStaticFailed = true
            raise
    elif PaymentData_NUMBERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_NUMBERStaticValue

var PaymentData_NAMEValue: string
var PaymentData_NAMESet = false
var PaymentData_NAMEFailed = false
proc NAME*(t: typedesc[PaymentData]): string =
    if not PaymentData_NAMESet:
        PaymentData_NAMESet = true
        try:
            PaymentData_NAMEValue = "PAYMENT_NAME"
        except JException:
            PaymentData_NAMEFailed = true
            raise
    elif PaymentData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_NAMEValue

var PaymentData_TYPEValue: string
var PaymentData_TYPESet = false
var PaymentData_TYPEFailed = false
proc TYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TYPESet:
        PaymentData_TYPESet = true
        try:
            PaymentData_TYPEValue = "PAYMENT_TYPE"
        except JException:
            PaymentData_TYPEFailed = true
            raise
    elif PaymentData_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_TYPEValue

var PaymentData_EXPIRATIONValue: string
var PaymentData_EXPIRATIONSet = false
var PaymentData_EXPIRATIONFailed = false
proc EXPIRATION*(t: typedesc[PaymentData]): string =
    if not PaymentData_EXPIRATIONSet:
        PaymentData_EXPIRATIONSet = true
        try:
            PaymentData_EXPIRATIONValue = "PAYMENT_EXPIRATION"
        except JException:
            PaymentData_EXPIRATIONFailed = true
            raise
    elif PaymentData_EXPIRATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_EXPIRATIONValue

var PaymentData_TENDERTYPEValue: string
var PaymentData_TENDERTYPESet = false
var PaymentData_TENDERTYPEFailed = false
proc TENDERTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TENDERTYPESet:
        PaymentData_TENDERTYPESet = true
        try:
            PaymentData_TENDERTYPEValue = "PAYMENT_TENDERTYPE"
        except JException:
            PaymentData_TENDERTYPEFailed = true
            raise
    elif PaymentData_TENDERTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_TENDERTYPEValue

var PaymentData_TRANSACTIONTYPEValue: string
var PaymentData_TRANSACTIONTYPESet = false
var PaymentData_TRANSACTIONTYPEFailed = false
proc TRANSACTIONTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_TRANSACTIONTYPESet:
        PaymentData_TRANSACTIONTYPESet = true
        try:
            PaymentData_TRANSACTIONTYPEValue = "PAYMENT_TRANSACTIONTYPE"
        except JException:
            PaymentData_TRANSACTIONTYPEFailed = true
            raise
    elif PaymentData_TRANSACTIONTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_TRANSACTIONTYPEValue

var PaymentData_ABAValue: string
var PaymentData_ABASet = false
var PaymentData_ABAFailed = false
proc ABA*(t: typedesc[PaymentData]): string =
    if not PaymentData_ABASet:
        PaymentData_ABASet = true
        try:
            PaymentData_ABAValue = "PAYMENT_ABA"
        except JException:
            PaymentData_ABAFailed = true
            raise
    elif PaymentData_ABAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_ABAValue

var PaymentData_ACCOUNTValue: string
var PaymentData_ACCOUNTSet = false
var PaymentData_ACCOUNTFailed = false
proc ACCOUNT*(t: typedesc[PaymentData]): string =
    if not PaymentData_ACCOUNTSet:
        PaymentData_ACCOUNTSet = true
        try:
            PaymentData_ACCOUNTValue = "PAYMENT_ACCOUNT"
        except JException:
            PaymentData_ACCOUNTFailed = true
            raise
    elif PaymentData_ACCOUNTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_ACCOUNTValue

var PaymentData_ACCOUNTTYPEValue: string
var PaymentData_ACCOUNTTYPESet = false
var PaymentData_ACCOUNTTYPEFailed = false
proc ACCOUNTTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_ACCOUNTTYPESet:
        PaymentData_ACCOUNTTYPESet = true
        try:
            PaymentData_ACCOUNTTYPEValue = "PAYMENT_ACCOUNTTYPE"
        except JException:
            PaymentData_ACCOUNTTYPEFailed = true
            raise
    elif PaymentData_ACCOUNTTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_ACCOUNTTYPEValue

var PaymentData_AUTHORIZATIONCODEValue: string
var PaymentData_AUTHORIZATIONCODESet = false
var PaymentData_AUTHORIZATIONCODEFailed = false
proc AUTHORIZATIONCODE*(t: typedesc[PaymentData]): string =
    if not PaymentData_AUTHORIZATIONCODESet:
        PaymentData_AUTHORIZATIONCODESet = true
        try:
            PaymentData_AUTHORIZATIONCODEValue = "PAYMENT_AUTHORIZATIONCODE"
        except JException:
            PaymentData_AUTHORIZATIONCODEFailed = true
            raise
    elif PaymentData_AUTHORIZATIONCODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_AUTHORIZATIONCODEValue

var PaymentData_CHECKNUMBERValue: string
var PaymentData_CHECKNUMBERSet = false
var PaymentData_CHECKNUMBERFailed = false
proc CHECKNUMBER*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHECKNUMBERSet:
        PaymentData_CHECKNUMBERSet = true
        try:
            PaymentData_CHECKNUMBERValue = "PAYMENT_CHECKNUMBER"
        except JException:
            PaymentData_CHECKNUMBERFailed = true
            raise
    elif PaymentData_CHECKNUMBERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_CHECKNUMBERValue

var PaymentData_CHECKTYPEValue: string
var PaymentData_CHECKTYPESet = false
var PaymentData_CHECKTYPEFailed = false
proc CHECKTYPE*(t: typedesc[PaymentData]): string =
    if not PaymentData_CHECKTYPESet:
        PaymentData_CHECKTYPESet = true
        try:
            PaymentData_CHECKTYPEValue = "PAYMENT_CHECKTYPE"
        except JException:
            PaymentData_CHECKTYPEFailed = true
            raise
    elif PaymentData_CHECKTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_CHECKTYPEValue

var PaymentData_DRIVERSLICENSEValue: string
var PaymentData_DRIVERSLICENSESet = false
var PaymentData_DRIVERSLICENSEFailed = false
proc DRIVERSLICENSE*(t: typedesc[PaymentData]): string =
    if not PaymentData_DRIVERSLICENSESet:
        PaymentData_DRIVERSLICENSESet = true
        try:
            PaymentData_DRIVERSLICENSEValue = "PAYMENT_DRIVERSLICENSE"
        except JException:
            PaymentData_DRIVERSLICENSEFailed = true
            raise
    elif PaymentData_DRIVERSLICENSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_DRIVERSLICENSEValue

var PaymentData_MAGNETICINKCHECKREADERValue: string
var PaymentData_MAGNETICINKCHECKREADERSet = false
var PaymentData_MAGNETICINKCHECKREADERFailed = false
proc MAGNETICINKCHECKREADER*(t: typedesc[PaymentData]): string =
    if not PaymentData_MAGNETICINKCHECKREADERSet:
        PaymentData_MAGNETICINKCHECKREADERSet = true
        try:
            PaymentData_MAGNETICINKCHECKREADERValue = "PAYMENT_MAGNETICINKCHECKREADER"
        except JException:
            PaymentData_MAGNETICINKCHECKREADERFailed = true
            raise
    elif PaymentData_MAGNETICINKCHECKREADERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentData")
    PaymentData_MAGNETICINKCHECKREADERValue



proc initPaymentData*(this: PaymentData) =
    discard

proc newPaymentData*(): PaymentData =
    result = jnewNamed(PaymentData(), "org.allbinary.business.user.commerce.money.payment.PaymentData")
    initPaymentData(result)

