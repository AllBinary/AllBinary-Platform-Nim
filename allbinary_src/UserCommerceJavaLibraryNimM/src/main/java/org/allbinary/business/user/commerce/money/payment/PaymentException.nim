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
    PaymentException* = ref object of JException

proc newPaymentException*(error: string): PaymentException
proc initPaymentException*(this: PaymentException, error: string)



proc initPaymentException*(this: PaymentException, error: string) =
        initJException(this, error)

proc newPaymentException*(error: string): PaymentException =
    result = jnewNamed(PaymentException(), "org.allbinary.business.user.commerce.money.payment.PaymentException")
    initPaymentException(result, error)

when declared(newPaymentExceptionHook1):
    newPaymentExceptionHook1 = proc (error: string): JException = newPaymentException(error)

