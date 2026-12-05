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
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule

type
    StoreFrontOrdersHistoryStatisticsInterface* = ref object of TableMappingInterface

proc newStoreFrontOrdersHistoryStatisticsInterface*(): StoreFrontOrdersHistoryStatisticsInterface = StoreFrontOrdersHistoryStatisticsInterface()



method getNumberOfOrders*(this: StoreFrontOrdersHistoryStatisticsInterface): int64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getNumberOfOrders")

method getSubTotal*(this: StoreFrontOrdersHistoryStatisticsInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSubTotal")

method getShippingCost*(this: StoreFrontOrdersHistoryStatisticsInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getShippingCost")

method getTaxes*(this: StoreFrontOrdersHistoryStatisticsInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTaxes")

method getTotal*(this: StoreFrontOrdersHistoryStatisticsInterface): Money {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTotal")

