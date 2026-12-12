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
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntity as OrderHistoryEntityModule
export OrderHistoryEntityModule

type
    OrderHistoryEntityFactory* = ref object of JObject

proc newOrderHistoryEntityFactory*(): OrderHistoryEntityFactory
proc initOrderHistoryEntityFactory*(this: OrderHistoryEntityFactory)
proc getInstance*(t: typedesc[OrderHistoryEntityFactory]): OrderHistoryEntity {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initOrderHistoryEntityFactory*(this: OrderHistoryEntityFactory) =
        discard
        discard

proc newOrderHistoryEntityFactory*(): OrderHistoryEntityFactory =
    result = jnewNamed(OrderHistoryEntityFactory(), "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory")
    initOrderHistoryEntityFactory(result)

proc getInstance*(t: typedesc[OrderHistoryEntityFactory]): OrderHistoryEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newOrderHistoryEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "OrderHistoryEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckOrderHistoryEntityFactory() {.used.} =
        discard OrderHistoryEntityFactory.getInstance()


