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
# package org.allbinary.business.user.commerce.money.payment.transaction

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PaymentTransactionData* = ref object of JObject

proc newPaymentTransactionData*(): PaymentTransactionData
proc initPaymentTransactionData*(this: PaymentTransactionData)

var PaymentTransactionData_NAMEValue: string
var PaymentTransactionData_NAMESet = false
var PaymentTransactionData_NAMEFailed = false
proc NAME*(t: typedesc[PaymentTransactionData]): string =
    if not PaymentTransactionData_NAMESet:
        PaymentTransactionData_NAMESet = true
        try:
            PaymentTransactionData_NAMEValue = "PAYMENTTRANSACTION_NAME"
        except JException:
            PaymentTransactionData_NAMEFailed = true
            raise
    elif PaymentTransactionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionData")
    PaymentTransactionData_NAMEValue
proc `NAME=`*(t: typedesc[PaymentTransactionData], value: string) =
    PaymentTransactionData_NAMESet = true
    PaymentTransactionData_NAMEValue = value



proc initPaymentTransactionData*(this: PaymentTransactionData) =
        discard
        discard

proc newPaymentTransactionData*(): PaymentTransactionData =
    result = jnewNamed(PaymentTransactionData(), "org.allbinary.business.user.commerce.money.payment.transaction.PaymentTransactionData")
    initPaymentTransactionData(result)

