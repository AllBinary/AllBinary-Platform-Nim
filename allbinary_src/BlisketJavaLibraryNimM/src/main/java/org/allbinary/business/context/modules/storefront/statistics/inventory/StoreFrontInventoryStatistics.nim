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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsInterface as StoreFrontInventoryStatisticsInterfaceModule
export StoreFrontInventoryStatisticsInterfaceModule

type
    StoreFrontInventoryStatistics* = ref object of StoreFrontInventoryStatisticsInterface
        totalNumberOfItems*: int64
        totalInventorySaleValueMoney*: Money

proc newStoreFrontInventoryStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontInventoryStatistics
proc initStoreFrontInventoryStatistics*(this: StoreFrontInventoryStatistics, storeFrontInterface: StoreFrontInterface)
method getNumber*(this: StoreFrontInventoryStatistics): int64 {.discardable.}
method getTotal*(this: StoreFrontInventoryStatistics): Money {.discardable.}
method toHashMap*(this: StoreFrontInventoryStatistics): HashMap {.discardable.}
method toVector*(this: StoreFrontInventoryStatistics): BasicArrayList {.discardable.}
method getKey*(this: StoreFrontInventoryStatistics): JObject {.discardable.}

import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityInterface as InventoryEntityInterfaceModule
export InventoryEntityInterfaceModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/business/context/modules/storefront/statistics/inventory/StoreFrontInventoryStatisticsData as StoreFrontInventoryStatisticsDataModule
export StoreFrontInventoryStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontInventoryStatistics(this: StoreFrontInventoryStatistics) =
    this.totalNumberOfItems = 0
    
    discard

proc initStoreFrontInventoryStatistics*(this: StoreFrontInventoryStatistics, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsStoreFrontInventoryStatistics()
        this.totalInventorySaleValueMoney = newMoney()
        var inventoryEntityInterface: InventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
        var itemVector: BasicArrayList = inventoryEntityInterface.getItems(storeFrontInterface)
        let size: int32 = itemVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var itemInterface: ItemInterface = ItemInterface(JObject(itemVector.get(index)))
                var numberInStock: int32 = jValueOfInt(itemInterface.getNumber()).intValue()
                this.totalNumberOfItems = this.totalNumberOfItems +% int64(numberInStock)
                var itemPriceMoney: Money = itemInterface.getPrice()
                itemPriceMoney.multiply(numberInStock)
                this.totalInventorySaleValueMoney.add(itemPriceMoney.toString())

proc newStoreFrontInventoryStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontInventoryStatistics =
    result = jnewNamed(StoreFrontInventoryStatistics(), "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics")
    initStoreFrontInventoryStatistics(result, storeFrontInterface)

method getNumber*(this: StoreFrontInventoryStatistics): int64 {.discardable.} =
        return this.totalNumberOfItems

method getTotal*(this: StoreFrontInventoryStatistics): Money {.discardable.} =
        return this.totalInventorySaleValueMoney

method toHashMap*(this: StoreFrontInventoryStatistics): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(StoreFrontInventoryStatisticsData.getInstance().NUMBEROFITEMS, this.getNumber().toString())
        hashMap.put(StoreFrontInventoryStatisticsData.getInstance().TOTALVALUE, this.getTotal().toString())
        return hashMap

method toVector*(this: StoreFrontInventoryStatistics): BasicArrayList {.discardable.} =
        return nil

method getKey*(this: StoreFrontInventoryStatistics): JObject {.discardable.} =
        return nil

