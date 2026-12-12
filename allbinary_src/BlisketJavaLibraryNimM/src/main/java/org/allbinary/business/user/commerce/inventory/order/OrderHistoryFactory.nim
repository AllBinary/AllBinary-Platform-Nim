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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule

#Retrieves a single order for a user
type
    OrderHistoryFactory* = ref object of JObject
        logUtil*: LogUtil

proc newOrderHistoryFactory*(): OrderHistoryFactory
proc initOrderHistoryFactory*(this: OrderHistoryFactory)
proc getInstance*(t: typedesc[OrderHistoryFactory], id: string): OrderHistory {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity as OrderHistoryEntityModule
export OrderHistoryEntityModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryFactory(this: OrderHistoryFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initOrderHistoryFactory*(this: OrderHistoryFactory) =
        this.initFieldsOrderHistoryFactory()
        discard

proc newOrderHistoryFactory*(): OrderHistoryFactory =
    result = jnewNamed(OrderHistoryFactory(), "org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory")
    initOrderHistoryFactory(result)

proc getInstance*(t: typedesc[OrderHistoryFactory], id: string): OrderHistory {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            var orderHistoryEntityInterface: OrderHistoryEntity = newOrderHistoryEntity()
            return OrderHistory(JObject(orderHistoryEntityInterface.getOrder(id)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "OrderHistoryFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckOrderHistoryFactory() {.used.} =
        discard OrderHistoryFactory.getInstance(default(string))


