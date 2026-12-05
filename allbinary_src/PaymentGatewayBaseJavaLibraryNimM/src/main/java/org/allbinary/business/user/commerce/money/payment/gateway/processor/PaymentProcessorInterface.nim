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
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    PaymentProcessorInterface* = ref object of DomNodeInterface

proc newPaymentProcessorInterface*(): PaymentProcessorInterface = PaymentProcessorInterface()

import org/allbinary/business/user/commerce/money/payment/PaymentException as PaymentExceptionModule
export PaymentExceptionModule


method process*(this: PaymentProcessorInterface) {.base.} =
        raise newJException("AbstractMethodError", "process")

