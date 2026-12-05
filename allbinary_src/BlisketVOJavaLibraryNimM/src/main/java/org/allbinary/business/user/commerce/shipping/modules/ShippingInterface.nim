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
# package org.allbinary.business.user.commerce.shipping.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule

type
    ShippingInterface* = ref object of JObject

proc newShippingInterface*(): ShippingInterface = ShippingInterface()



method getCost*(this: ShippingInterface, order: OrderInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCost")

method getName*(this: ShippingInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getDescription*(this: ShippingInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDescription")

