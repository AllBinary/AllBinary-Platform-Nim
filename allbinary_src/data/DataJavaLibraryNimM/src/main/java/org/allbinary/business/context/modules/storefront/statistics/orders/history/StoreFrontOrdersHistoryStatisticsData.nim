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

type
    StoreFrontOrdersHistoryStatisticsData* = ref object of JObject
        NAME*: string
        NUMBEROFORDERS*: string
        SUBTOTAL*: string
        SHIPPINGCOST*: string
        TAXES*: string
        TOTAL*: string

proc newStoreFrontOrdersHistoryStatisticsData*(): StoreFrontOrdersHistoryStatisticsData
proc initStoreFrontOrdersHistoryStatisticsData*(this: StoreFrontOrdersHistoryStatisticsData)
proc getInstance*(t: typedesc[StoreFrontOrdersHistoryStatisticsData]): StoreFrontOrdersHistoryStatisticsData {.discardable.}


var StoreFrontOrdersHistoryStatisticsData_instanceValue: StoreFrontOrdersHistoryStatisticsData
var StoreFrontOrdersHistoryStatisticsData_instanceSet = false
var StoreFrontOrdersHistoryStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontOrdersHistoryStatisticsData]): StoreFrontOrdersHistoryStatisticsData =
    if not StoreFrontOrdersHistoryStatisticsData_instanceSet:
        StoreFrontOrdersHistoryStatisticsData_instanceSet = true
        try:
            StoreFrontOrdersHistoryStatisticsData_instanceValue = newStoreFrontOrdersHistoryStatisticsData()
        except JException:
            StoreFrontOrdersHistoryStatisticsData_instanceFailed = true
            raise
    elif StoreFrontOrdersHistoryStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontOrdersHistoryStatisticsData")
    StoreFrontOrdersHistoryStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontOrdersHistoryStatisticsData(this: StoreFrontOrdersHistoryStatisticsData) =
    this.NAME = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
    this.NUMBEROFORDERS = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
    this.SUBTOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
    this.SHIPPINGCOST = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
    this.TAXES = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
    this.TOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
    discard

proc getInstance*(t: typedesc[StoreFrontOrdersHistoryStatisticsData]): StoreFrontOrdersHistoryStatisticsData {.discardable.} =
        return StoreFrontOrdersHistoryStatisticsData.instance

proc initStoreFrontOrdersHistoryStatisticsData*(this: StoreFrontOrdersHistoryStatisticsData) =
        this.initFieldsStoreFrontOrdersHistoryStatisticsData()
        discard

proc newStoreFrontOrdersHistoryStatisticsData*(): StoreFrontOrdersHistoryStatisticsData =
    result = jnewNamed(StoreFrontOrdersHistoryStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData")
    initStoreFrontOrdersHistoryStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontOrdersHistoryStatisticsData() {.used.} =
        discard StoreFrontOrdersHistoryStatisticsData.getInstance()
        discard StoreFrontOrdersHistoryStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontOrdersHistoryStatisticsData*() =
        discard StoreFrontOrdersHistoryStatisticsData.instance


