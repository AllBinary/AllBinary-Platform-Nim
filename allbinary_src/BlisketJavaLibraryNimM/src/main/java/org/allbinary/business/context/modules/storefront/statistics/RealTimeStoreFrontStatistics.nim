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
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsInterface as StoreFrontAdvertisementsStatisticsInterfaceModule
export StoreFrontAdvertisementsStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsInterface as StoreFrontInventoryStatisticsInterfaceModule
export StoreFrontInventoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsInterface as StoreFrontOrdersHistoryStatisticsInterfaceModule
export StoreFrontOrdersHistoryStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatisticsInterface as StoreFrontUsersStatisticsInterfaceModule
export StoreFrontUsersStatisticsInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/StoreFrontStatisticsInterface as StoreFrontStatisticsInterfaceModule
export StoreFrontStatisticsInterfaceModule

type
    RealTimeStoreFrontStatistics* = ref object of StoreFrontStatisticsInterface
        storeFrontAdvertisementsStatisticsInterface*: StoreFrontAdvertisementsStatisticsInterface
        storeFrontUsersStatisticsInterface*: StoreFrontUsersStatisticsInterface
        storeFrontInventoryStatisticsInterface*: StoreFrontInventoryStatisticsInterface
        storeFrontOrderHistoryStatisticsInterface*: StoreFrontOrdersHistoryStatisticsInterface

proc newRealTimeStoreFrontStatistics*(storeFrontInterface: StoreFrontInterface): RealTimeStoreFrontStatistics
proc initRealTimeStoreFrontStatistics*(this: RealTimeStoreFrontStatistics, storeFrontInterface: StoreFrontInterface)
method getAdvertisements*(this: RealTimeStoreFrontStatistics): StoreFrontAdvertisementsStatisticsInterface {.discardable.}
method getUsers*(this: RealTimeStoreFrontStatistics): StoreFrontUsersStatisticsInterface {.discardable.}
method getInventory*(this: RealTimeStoreFrontStatistics): StoreFrontInventoryStatisticsInterface {.discardable.}
method getOrders*(this: RealTimeStoreFrontStatistics): StoreFrontOrdersHistoryStatisticsInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatistics as StoreFrontAdvertisementsStatisticsModule
export StoreFrontAdvertisementsStatisticsModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatistics as StoreFrontInventoryStatisticsModule
export StoreFrontInventoryStatisticsModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatistics as StoreFrontOrdersHistoryStatisticsModule
export StoreFrontOrdersHistoryStatisticsModule
import org/allbinary/business/context/modules/storefront/statistics/users/StoreFrontUsersStatistics as StoreFrontUsersStatisticsModule
export StoreFrontUsersStatisticsModule


# Java field initializers run after the base initializer
proc initFieldsRealTimeStoreFrontStatistics(this: RealTimeStoreFrontStatistics) =
    
    
    
    
    discard

proc initRealTimeStoreFrontStatistics*(this: RealTimeStoreFrontStatistics, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsRealTimeStoreFrontStatistics()
        this.storeFrontAdvertisementsStatisticsInterface = StoreFrontAdvertisementsStatisticsInterface(JObject(newStoreFrontAdvertisementsStatistics(storeFrontInterface)))
        this.storeFrontUsersStatisticsInterface = StoreFrontUsersStatisticsInterface(JObject(newStoreFrontUsersStatistics(storeFrontInterface)))
        this.storeFrontInventoryStatisticsInterface = StoreFrontInventoryStatisticsInterface(JObject(newStoreFrontInventoryStatistics(storeFrontInterface)))
        this.storeFrontOrderHistoryStatisticsInterface = StoreFrontOrdersHistoryStatisticsInterface(JObject(newStoreFrontOrdersHistoryStatistics(storeFrontInterface)))

proc newRealTimeStoreFrontStatistics*(storeFrontInterface: StoreFrontInterface): RealTimeStoreFrontStatistics =
    result = jnewNamed(RealTimeStoreFrontStatistics(), "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics")
    initRealTimeStoreFrontStatistics(result, storeFrontInterface)

method getAdvertisements*(this: RealTimeStoreFrontStatistics): StoreFrontAdvertisementsStatisticsInterface {.discardable.} =
        return this.storeFrontAdvertisementsStatisticsInterface

method getUsers*(this: RealTimeStoreFrontStatistics): StoreFrontUsersStatisticsInterface {.discardable.} =
        return this.storeFrontUsersStatisticsInterface

method getInventory*(this: RealTimeStoreFrontStatistics): StoreFrontInventoryStatisticsInterface {.discardable.} =
        return this.storeFrontInventoryStatisticsInterface

method getOrders*(this: RealTimeStoreFrontStatistics): StoreFrontOrdersHistoryStatisticsInterface {.discardable.} =
        return this.storeFrontOrderHistoryStatisticsInterface

