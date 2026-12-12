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
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntity as OrderItemsEntityModule
export OrderItemsEntityModule

type
    OrderItemsEntityFactory* = ref object of JObject

proc newOrderItemsEntityFactory*(): OrderItemsEntityFactory
proc initOrderItemsEntityFactory*(this: OrderItemsEntityFactory)
proc getInstance*(t: typedesc[OrderItemsEntityFactory]): OrderItemsEntity {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initOrderItemsEntityFactory*(this: OrderItemsEntityFactory) =
        discard
        discard

proc newOrderItemsEntityFactory*(): OrderItemsEntityFactory =
    result = jnewNamed(OrderItemsEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory")
    initOrderItemsEntityFactory(result)

proc getInstance*(t: typedesc[OrderItemsEntityFactory]): OrderItemsEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newOrderItemsEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "OrderItemsEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckOrderItemsEntityFactory() {.used.} =
        discard OrderItemsEntityFactory.getInstance()


