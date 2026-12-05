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
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule

type
    PaymentTransactionInterface* = ref object of TableMappingInterface

converter jAsDomNodeInterface*(value: PaymentTransactionInterface): DomNodeInterface = cast[DomNodeInterface](value)
proc newPaymentTransactionInterface*(): PaymentTransactionInterface = PaymentTransactionInterface()



method getOrderHistory*(this: PaymentTransactionInterface): OrderHistory {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrderHistory")

