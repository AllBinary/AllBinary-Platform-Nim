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
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule

type
    OrderProcessorUtil* = ref object of JObject
        ORDER_PROCESSED*: string

proc newOrderProcessorUtil*(): OrderProcessorUtil
proc getInstance*(t: typedesc[OrderProcessorUtil]): OrderProcessorUtil {.discardable.}
method process*(this: OrderProcessorUtil, userName: string, order: Order): string {.base, discardable.}

import org/allbinary/data/generator/OrderIdGenerator as OrderIdGeneratorModule
export OrderIdGeneratorModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity as OrderHistoryEntityModule
export OrderHistoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntity as OrderItemsEntityModule
export OrderItemsEntityModule

var OrderProcessorUtil_instanceValue: OrderProcessorUtil
var OrderProcessorUtil_instanceSet = false
var OrderProcessorUtil_instanceFailed = false
proc instance*(t: typedesc[OrderProcessorUtil]): OrderProcessorUtil =
    if not OrderProcessorUtil_instanceSet:
        OrderProcessorUtil_instanceSet = true
        try:
            OrderProcessorUtil_instanceValue = newOrderProcessorUtil()
        except JException:
            OrderProcessorUtil_instanceFailed = true
            raise
    elif OrderProcessorUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderProcessorUtil")
    OrderProcessorUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOrderProcessorUtil(this: OrderProcessorUtil) =
    this.ORDER_PROCESSED = "Order Processed"
    discard

proc initOrderProcessorUtil*(this: OrderProcessorUtil) =
    this.initFieldsOrderProcessorUtil()

proc newOrderProcessorUtil*(): OrderProcessorUtil =
    result = jnewNamed(OrderProcessorUtil(), "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil")
    initOrderProcessorUtil(result)

proc getInstance*(t: typedesc[OrderProcessorUtil]): OrderProcessorUtil {.discardable.} =
        return OrderProcessorUtil.instance

method process*(this: OrderProcessorUtil, userName: string, order: Order): string {.base, discardable.} =
        var orderItems: OrderItemsEntity = newOrderItemsEntity()
        var orderHistory: OrderHistoryEntity = newOrderHistoryEntity()
        order.setId(newOrderIdGenerator().getNext())
        orderItems.insert(userName, order)
        orderHistory.insert(userName, order)
        return this.ORDER_PROCESSED

when defined(jStaticCheck):
    proc jStaticCheckOrderProcessorUtil() {.used.} =
        discard OrderProcessorUtil.getInstance()
        discard OrderProcessorUtil.instance


when defined(jClinits):
    proc jclinitOrderProcessorUtil*() =
        discard OrderProcessorUtil.instance


