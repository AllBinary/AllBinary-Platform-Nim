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
# package org.allbinary.business.context.modules.storefront.statistics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsInterface as StoreFrontAdvertisementsStatisticsInterfaceModule
export StoreFrontAdvertisementsStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsInterface as StoreFrontInventoryStatisticsInterfaceModule
export StoreFrontInventoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsInterface as StoreFrontOrdersHistoryStatisticsInterfaceModule
export StoreFrontOrdersHistoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsInterface as StoreFrontUsersStatisticsInterfaceModule
export StoreFrontUsersStatisticsInterfaceModule

type
    StoreFrontStatisticsInterface* = ref object of JObject

proc newStoreFrontStatisticsInterface*(): StoreFrontStatisticsInterface = StoreFrontStatisticsInterface()



method getAdvertisements*(this: StoreFrontStatisticsInterface): StoreFrontAdvertisementsStatisticsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAdvertisements")

method getUsers*(this: StoreFrontStatisticsInterface): StoreFrontUsersStatisticsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUsers")

method getInventory*(this: StoreFrontStatisticsInterface): StoreFrontInventoryStatisticsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInventory")

method getOrders*(this: StoreFrontStatisticsInterface): StoreFrontOrdersHistoryStatisticsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getOrders")

