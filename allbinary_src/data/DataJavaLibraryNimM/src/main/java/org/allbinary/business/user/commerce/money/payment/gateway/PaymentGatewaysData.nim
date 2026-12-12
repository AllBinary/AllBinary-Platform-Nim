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
    PaymentGatewaysData* = ref object of JObject

proc newPaymentGatewaysData*(): PaymentGatewaysData
proc initPaymentGatewaysData*(this: PaymentGatewaysData)

var PaymentGatewaysData_NAMEValue: string
var PaymentGatewaysData_NAMESet = false
var PaymentGatewaysData_NAMEFailed = false
proc NAME*(t: typedesc[PaymentGatewaysData]): string =
    if not PaymentGatewaysData_NAMESet:
        PaymentGatewaysData_NAMESet = true
        try:
            PaymentGatewaysData_NAMEValue = "PAYMENTGATEWAYS_NAME"
        except JException:
            PaymentGatewaysData_NAMEFailed = true
            raise
    elif PaymentGatewaysData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewaysData")
    PaymentGatewaysData_NAMEValue
proc `NAME=`*(t: typedesc[PaymentGatewaysData], value: string) =
    PaymentGatewaysData_NAMESet = true
    PaymentGatewaysData_NAMEValue = value



proc initPaymentGatewaysData*(this: PaymentGatewaysData) =
        discard
        discard

proc newPaymentGatewaysData*(): PaymentGatewaysData =
    result = jnewNamed(PaymentGatewaysData(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewaysData")
    initPaymentGatewaysData(result)

