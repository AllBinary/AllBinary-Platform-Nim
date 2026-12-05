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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule

type
    OrderItemInterface* = ref object of ItemInterface

proc newOrderItemInterface*(): OrderItemInterface = OrderItemInterface()



method setGroup*(this: OrderItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setGroup")

method setTax*(this: OrderItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setTax")

method setShippingType*(this: OrderItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setShippingType")

method setShippingCost*(this: OrderItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setShippingCost")

method setShippingAddress*(this: OrderItemInterface, value: StreetAddress) {.base.} =
        raise newJException("AbstractMethodError", "setShippingAddress")

method setSpecial*(this: OrderItemInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial")

method getGroup*(this: OrderItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGroup")

method getTax*(this: OrderItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTax")

method getShippingType*(this: OrderItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingType")

method getShippingCost*(this: OrderItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingCost")

method getShippingAddress*(this: OrderItemInterface): StreetAddress {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingAddress")

method getSpecial*(this: OrderItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial")

