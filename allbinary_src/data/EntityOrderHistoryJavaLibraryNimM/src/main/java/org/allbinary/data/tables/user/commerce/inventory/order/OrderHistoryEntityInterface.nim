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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/data/tables/BasicDataTableInterface as BasicDataTableInterfaceModule
export BasicDataTableInterfaceModule

type
    OrderHistoryEntityInterface* = ref object of BasicDataTableInterface

proc newOrderHistoryEntityInterface*(): OrderHistoryEntityInterface = OrderHistoryEntityInterface()



method insert*(this: OrderHistoryEntityInterface, userName: string, order: Order) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method setStatus*(this: OrderHistoryEntityInterface, orderId: string, status: string) {.base.} =
        raise newJException("AbstractMethodError", "setStatus")

method setPaymentMethod*(this: OrderHistoryEntityInterface, orderId: string, status: string) {.base.} =
        raise newJException("AbstractMethodError", "setPaymentMethod")

method getStoreOrders*(this: OrderHistoryEntityInterface, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreOrders")

method getOrders*(this: OrderHistoryEntityInterface, userName: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrders")

method getOrders*(this: OrderHistoryEntityInterface, status: string, fromDate: string, toDate: string): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrders")

method getOrder*(this: OrderHistoryEntityInterface, id: string): OrderHistory {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrder")

method update*(this: OrderHistoryEntityInterface, whereHashMap: HashMap, orderHashMap: HashMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

