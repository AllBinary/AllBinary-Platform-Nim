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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    PaymentGatewayEntityInterface* = ref object of BasicDataTableInterface

proc newPaymentGatewayEntityInterface*(): PaymentGatewayEntityInterface = PaymentGatewayEntityInterface()



method getPaymentGatewayInterface*(this: PaymentGatewayEntityInterface, storeName: string, paymentType: BasicPaymentType): PaymentGatewayInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentGatewayInterface")

method findPaymentTypeVectorByStore*(this: PaymentGatewayEntityInterface, storeName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "findPaymentTypeVectorByStore")

method remove*(this: PaymentGatewayEntityInterface, storeName: string, paymentType: BasicPaymentType) {.base.} =
        raise newJException("AbstractMethodError", "remove")

method add*(this: PaymentGatewayEntityInterface, paymentGatewayInterface: PaymentGatewayInterface) {.base.} =
        raise newJException("AbstractMethodError", "add")

method update*(this: PaymentGatewayEntityInterface, paymentGatewayInterface: PaymentGatewayInterface) {.base.} =
        raise newJException("AbstractMethodError", "update")

