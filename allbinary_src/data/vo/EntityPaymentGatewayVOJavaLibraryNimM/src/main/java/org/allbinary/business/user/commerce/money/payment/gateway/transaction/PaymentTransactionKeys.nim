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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

{.warning[UnusedImport]: off.}
import allbinary_java

type
    PaymentTransactionKeys* = ref object of JObject
        key*: string

proc newPaymentTransactionKeys*(value: string): PaymentTransactionKeys
proc initPaymentTransactionKeys*(this: PaymentTransactionKeys, value: string)
method toString*(this: PaymentTransactionKeys): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionKeys(this: PaymentTransactionKeys) =
    
    discard

proc initPaymentTransactionKeys*(this: PaymentTransactionKeys, value: string) =
        this.initFieldsPaymentTransactionKeys()
        this.key = value

proc newPaymentTransactionKeys*(value: string): PaymentTransactionKeys =
    result = jnewNamed(PaymentTransactionKeys(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeys")
    initPaymentTransactionKeys(result, value)

method toString*(this: PaymentTransactionKeys): string {.discardable.} =
        return this.key

