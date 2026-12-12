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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsInterface as StoreFrontOrdersHistoryStatisticsInterfaceModule
export StoreFrontOrdersHistoryStatisticsInterfaceModule

type
    StoreFrontOrdersHistoryStatistics* = ref object of StoreFrontOrdersHistoryStatisticsInterface
        numberOfOrdersLong*: int64
        subTotalMoney*: Money
        shippingCostMoney*: Money
        taxesMoney*: Money
        totalMoney*: Money

proc newStoreFrontOrdersHistoryStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontOrdersHistoryStatistics
proc initStoreFrontOrdersHistoryStatistics*(this: StoreFrontOrdersHistoryStatistics, storeFrontInterface: StoreFrontInterface)
method getNumberOfOrders*(this: StoreFrontOrdersHistoryStatistics): int64 {.discardable.}
method getSubTotal*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.}
method getShippingCost*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.}
method getTaxes*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.}
method getTotal*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.}
method toHashMap*(this: StoreFrontOrdersHistoryStatistics): HashMap {.discardable.}
method toVector*(this: StoreFrontOrdersHistoryStatistics): BasicArrayList {.discardable.}
method getKey*(this: StoreFrontOrdersHistoryStatistics): JObject {.discardable.}

import org/allbinary/business/user/commerce/inventory/order/OrderHistoryInterface as OrderHistoryInterfaceModule
export OrderHistoryInterfaceModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityInterface as OrderHistoryEntityInterfaceModule
export OrderHistoryEntityInterfaceModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/business/context/modules/storefront/statistics/orders/history/StoreFrontOrdersHistoryStatisticsData as StoreFrontOrdersHistoryStatisticsDataModule
export StoreFrontOrdersHistoryStatisticsDataModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontOrdersHistoryStatistics(this: StoreFrontOrdersHistoryStatistics) =
    
    
    
    
    
    discard

proc initStoreFrontOrdersHistoryStatistics*(this: StoreFrontOrdersHistoryStatistics, storeFrontInterface: StoreFrontInterface) =
        this.initFieldsStoreFrontOrdersHistoryStatistics()
        this.subTotalMoney = newMoney()
        this.shippingCostMoney = newMoney()
        this.taxesMoney = newMoney()
        this.totalMoney = newMoney()
        let orderHistoryEntityInterface: OrderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
        let orderHistoryInterfaceVector: BasicArrayList = orderHistoryEntityInterface.getStoreOrders(storeFrontInterface)
        var numberOfOrders: int64 = 0'i64
        var orderHistoryInterface: OrderHistoryInterface = nil
        let size: int32 = orderHistoryInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                orderHistoryInterface = OrderHistoryInterface(JObject(orderHistoryInterfaceVector.get(index)))
                numberOfOrders = numberOfOrders +% 1'i64
                this.subTotalMoney.add(orderHistoryInterface.getSubTotal())
                this.shippingCostMoney.add(orderHistoryInterface.getShippingCost())
                this.taxesMoney.add(orderHistoryInterface.getTaxes())
                this.totalMoney.add(orderHistoryInterface.getTotal())
        this.numberOfOrdersLong = numberOfOrders

proc newStoreFrontOrdersHistoryStatistics*(storeFrontInterface: StoreFrontInterface): StoreFrontOrdersHistoryStatistics =
    result = jnewNamed(StoreFrontOrdersHistoryStatistics(), "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics")
    initStoreFrontOrdersHistoryStatistics(result, storeFrontInterface)

method getNumberOfOrders*(this: StoreFrontOrdersHistoryStatistics): int64 {.discardable.} =
        return this.numberOfOrdersLong

method getSubTotal*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.} =
        return this.subTotalMoney

method getShippingCost*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.} =
        return this.shippingCostMoney

method getTaxes*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.} =
        return this.taxesMoney

method getTotal*(this: StoreFrontOrdersHistoryStatistics): Money {.discardable.} =
        return this.totalMoney

method toHashMap*(this: StoreFrontOrdersHistoryStatistics): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var storeFrontOrdersHistoryStatisticsData: StoreFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.getInstance()
        hashMap.put(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, this.getNumberOfOrders().toString())
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, this.getSubTotal().toString())
        hashMap.put(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, this.getShippingCost().toString())
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TAXES, this.getTaxes().toString())
        hashMap.put(storeFrontOrdersHistoryStatisticsData.TOTAL, this.getTotal().toString())
        return hashMap

method toVector*(this: StoreFrontOrdersHistoryStatistics): BasicArrayList {.discardable.} =
        return nil

method getKey*(this: StoreFrontOrdersHistoryStatistics): JObject {.discardable.} =
        return nil

