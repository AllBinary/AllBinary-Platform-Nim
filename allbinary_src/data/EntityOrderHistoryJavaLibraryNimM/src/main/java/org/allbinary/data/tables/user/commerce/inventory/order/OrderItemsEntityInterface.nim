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
# package org.allbinary.data.tables.user.commerce.inventory.order

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/basket/BasketReview as BasketReviewModule
export BasketReviewModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    OrderItemsEntityInterface* = ref object of BasicDataTableInterface

proc newOrderItemsEntityInterface*(): OrderItemsEntityInterface = OrderItemsEntityInterface()



method setStatus*(this: OrderItemsEntityInterface, orderId: string, groupId: string, status: string) {.base.} =
        raise newJException("AbstractMethodError", "setStatus")

method isEverythingShipped*(this: OrderItemsEntityInterface, orderId: string): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isEverythingShipped")

method getBasketReview*(this: OrderItemsEntityInterface, orderId: string): BasketReview {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBasketReview")

method insert*(this: OrderItemsEntityInterface, userName: string, order: OrderInterface) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method insert*(this: OrderItemsEntityInterface, values: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "insert")

