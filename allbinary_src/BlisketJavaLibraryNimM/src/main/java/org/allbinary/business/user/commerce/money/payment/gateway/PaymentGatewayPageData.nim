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
    PaymentGatewayPageData* = ref object of JObject
        MAKEPAYMENT*: string
        CHECKOUT*: string
        SHIPPING*: string
        SHIPPINGADDRESS*: string
        SHIPPINGADDRESSACTION*: string
        BILLINGADDRESS*: string
        PAYMENT*: string
        AUTHORIZE*: string
        FINISH*: string

proc newPaymentGatewayPageData*(location: string, paymentMethod: string): PaymentGatewayPageData
proc initPaymentGatewayPageData*(this: PaymentGatewayPageData, location: string, paymentMethod: string)

var PaymentGatewayPageData_EXTENSIONValue: string
var PaymentGatewayPageData_EXTENSIONSet = false
var PaymentGatewayPageData_EXTENSIONFailed = false
proc EXTENSION*(t: typedesc[PaymentGatewayPageData]): string =
    if not PaymentGatewayPageData_EXTENSIONSet:
        PaymentGatewayPageData_EXTENSIONSet = true
        try:
            PaymentGatewayPageData_EXTENSIONValue = ".jsp"
        except JException:
            PaymentGatewayPageData_EXTENSIONFailed = true
            raise
    elif PaymentGatewayPageData_EXTENSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayPageData")
    PaymentGatewayPageData_EXTENSIONValue

var PaymentGatewayPageData_FORWARDMAKEPAYMENTValue: string
var PaymentGatewayPageData_FORWARDMAKEPAYMENTSet = false
var PaymentGatewayPageData_FORWARDMAKEPAYMENTFailed = false
proc FORWARDMAKEPAYMENT*(t: typedesc[PaymentGatewayPageData]): string =
    if not PaymentGatewayPageData_FORWARDMAKEPAYMENTSet:
        PaymentGatewayPageData_FORWARDMAKEPAYMENTSet = true
        try:
            PaymentGatewayPageData_FORWARDMAKEPAYMENTValue = "MakePayment.jsp"
        except JException:
            PaymentGatewayPageData_FORWARDMAKEPAYMENTFailed = true
            raise
    elif PaymentGatewayPageData_FORWARDMAKEPAYMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayPageData")
    PaymentGatewayPageData_FORWARDMAKEPAYMENTValue

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule

var PaymentGatewayPageData_NAMEValue: string
var PaymentGatewayPageData_NAMESet = false
var PaymentGatewayPageData_NAMEFailed = false
proc NAME*(t: typedesc[PaymentGatewayPageData]): string =
    if not PaymentGatewayPageData_NAMESet:
        PaymentGatewayPageData_NAMESet = true
        try:
            PaymentGatewayPageData_NAMEValue = StringUtil.getInstance().EMPTY_STRING
        except JException:
            PaymentGatewayPageData_NAMEFailed = true
            raise
    elif PaymentGatewayPageData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayPageData")
    PaymentGatewayPageData_NAMEValue

var PaymentGatewayPageData_PAYMENTOPTIONSValue: string
var PaymentGatewayPageData_PAYMENTOPTIONSSet = false
var PaymentGatewayPageData_PAYMENTOPTIONSFailed = false
proc PAYMENTOPTIONS*(t: typedesc[PaymentGatewayPageData]): string =
    if not PaymentGatewayPageData_PAYMENTOPTIONSSet:
        PaymentGatewayPageData_PAYMENTOPTIONSSet = true
        try:
            PaymentGatewayPageData_PAYMENTOPTIONSValue = jstr("PaymentOptions") & jstr(PaymentGatewayPageData.EXTENSION)
        except JException:
            PaymentGatewayPageData_PAYMENTOPTIONSFailed = true
            raise
    elif PaymentGatewayPageData_PAYMENTOPTIONSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayPageData")
    PaymentGatewayPageData_PAYMENTOPTIONSValue

var PaymentGatewayPageData_STARTCHECKOUTValue: string
var PaymentGatewayPageData_STARTCHECKOUTSet = false
var PaymentGatewayPageData_STARTCHECKOUTFailed = false
proc STARTCHECKOUT*(t: typedesc[PaymentGatewayPageData]): string =
    if not PaymentGatewayPageData_STARTCHECKOUTSet:
        PaymentGatewayPageData_STARTCHECKOUTSet = true
        try:
            PaymentGatewayPageData_STARTCHECKOUTValue = jstr("StartCheckout") & jstr(PaymentGatewayPageData.EXTENSION)
        except JException:
            PaymentGatewayPageData_STARTCHECKOUTFailed = true
            raise
    elif PaymentGatewayPageData_STARTCHECKOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayPageData")
    PaymentGatewayPageData_STARTCHECKOUTValue


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayPageData(this: PaymentGatewayPageData) =
    
    
    
    
    
    
    
    
    
    discard

proc initPaymentGatewayPageData*(this: PaymentGatewayPageData, location: string, paymentMethod: string) =
        this.initFieldsPaymentGatewayPageData()
        let paymentMethodString: string = jstr(PaymentGatewayPageData.NAME) & jstr(paymentMethod)
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(location)
        stringBuffer.append("MakePayment")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.MAKEPAYMENT = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Checkout")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.CHECKOUT = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Shipping")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.SHIPPING = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("ShippingAddress")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.SHIPPINGADDRESS = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("ShippingAddressAction")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.SHIPPINGADDRESSACTION = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("BillingAddress")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.BILLINGADDRESS = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Payment")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.PAYMENT = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Authorize")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.AUTHORIZE = stringBuffer.toString()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("PaymentFinish")
        stringBuffer.append(PaymentGatewayPageData.EXTENSION)
        this.FINISH = stringBuffer.toString()

proc newPaymentGatewayPageData*(location: string, paymentMethod: string): PaymentGatewayPageData =
    result = jnewNamed(PaymentGatewayPageData(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData")
    initPaymentGatewayPageData(result, location, paymentMethod)

when defined(jStaticCheck):
    proc jStaticCheckPaymentGatewayPageData() {.used.} =
        discard PaymentGatewayPageData.NAME
        discard PaymentGatewayPageData.PAYMENTOPTIONS
        discard PaymentGatewayPageData.STARTCHECKOUT


when defined(jClinits):
    proc jclinitPaymentGatewayPageData*() =
        discard PaymentGatewayPageData.NAME
        discard PaymentGatewayPageData.PAYMENTOPTIONS
        discard PaymentGatewayPageData.STARTCHECKOUT


