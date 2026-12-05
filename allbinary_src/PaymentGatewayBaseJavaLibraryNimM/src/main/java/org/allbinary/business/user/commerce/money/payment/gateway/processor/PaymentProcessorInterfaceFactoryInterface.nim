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
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterface as PaymentTransactionInterfaceModule
export PaymentTransactionInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterface as PaymentProcessorInterfaceModule
export PaymentProcessorInterfaceModule

type
    PaymentProcessorInterfaceFactoryInterface* = ref object of JObject

proc newPaymentProcessorInterfaceFactoryInterface*(): PaymentProcessorInterfaceFactoryInterface = PaymentProcessorInterfaceFactoryInterface()



method getInstance*(this: PaymentProcessorInterfaceFactoryInterface, transformInfoInterface: TransformInfoInterface, paymentTransactionInterface: PaymentTransactionInterface): PaymentProcessorInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

