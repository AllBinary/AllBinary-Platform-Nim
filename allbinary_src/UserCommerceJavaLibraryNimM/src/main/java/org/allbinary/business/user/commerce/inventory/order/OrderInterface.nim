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
# package org.allbinary.business.user.commerce.inventory.order

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule

type
    OrderInterface* = ref object of JObject

proc newOrderInterface*(): OrderInterface = OrderInterface()



method setShippingMethod*(this: OrderInterface, shippingType: string) {.base.} =
        raise newJException("AbstractMethodError", "setShippingMethod")

method setPaymentMethod*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPaymentMethod")

method setSpecial*(this: OrderInterface, special: string) {.base.} =
        raise newJException("AbstractMethodError", "setSpecial")

method setStoreName*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreName")

method setUserComments*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserComments")

method setUserCancelComments*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserCancelComments")

method setStoreComments*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreComments")

method setStoreCancelComments*(this: OrderInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreCancelComments")

method getBasket*(this: OrderInterface): BasketInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBasket")

method getShippingMethod*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingMethod")

method getPaymentMethod*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPaymentMethod")

method getSpecial*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSpecial")

method getId*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getId")

method getStoreName*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

method getUserComments*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserComments")

method getUserCancelComments*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserCancelComments")

method getStoreComments*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreComments")

method getStoreCancelComments*(this: OrderInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreCancelComments")

