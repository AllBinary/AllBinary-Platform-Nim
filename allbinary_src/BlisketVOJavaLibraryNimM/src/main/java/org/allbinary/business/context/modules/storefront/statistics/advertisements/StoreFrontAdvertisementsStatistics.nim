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
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/context/modules/storefront/statistics/advertisements/StoreFrontAdvertisementsStatisticsInterface as StoreFrontAdvertisementsStatisticsInterfaceModule
export StoreFrontAdvertisementsStatisticsInterfaceModule

type
    StoreFrontAdvertisementsStatistics* = ref object of StoreFrontAdvertisementsStatisticsInterface

proc newStoreFrontAdvertisementsStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontAdvertisementsStatistics
proc initStoreFrontAdvertisementsStatistics*(this: StoreFrontAdvertisementsStatistics, storeFrontInterface: StoreFrontInterface)
method toHashMap*(this: StoreFrontAdvertisementsStatistics): HashMap {.discardable.}
method toVector*(this: StoreFrontAdvertisementsStatistics): BasicArrayList {.discardable.}
method getKey*(this: StoreFrontAdvertisementsStatistics): JObject {.discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule


proc initStoreFrontAdvertisementsStatistics*(this: StoreFrontAdvertisementsStatistics, storeFrontInterface: StoreFrontInterface) =
        discard
        discard

proc newStoreFrontAdvertisementsStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontAdvertisementsStatistics =
    result = jnewNamed(StoreFrontAdvertisementsStatistics(), "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics")
    initStoreFrontAdvertisementsStatistics(result, storeFrontInterface)

method toHashMap*(this: StoreFrontAdvertisementsStatistics): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        return hashMap

method toVector*(this: StoreFrontAdvertisementsStatistics): BasicArrayList {.discardable.} =
        return nil

method getKey*(this: StoreFrontAdvertisementsStatistics): JObject {.discardable.} =
        return nil

