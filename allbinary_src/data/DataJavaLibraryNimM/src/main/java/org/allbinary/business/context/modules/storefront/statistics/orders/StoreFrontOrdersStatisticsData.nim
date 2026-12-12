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
# package org.allbinary.business.context.modules.storefront.statistics.orders

{.warning[UnusedImport]: off.}
import allbinary_java

type
    StoreFrontOrdersStatisticsData* = ref object of JObject
        NAME*: string

proc newStoreFrontOrdersStatisticsData*(): StoreFrontOrdersStatisticsData
proc initStoreFrontOrdersStatisticsData*(this: StoreFrontOrdersStatisticsData)
proc getInstance*(t: typedesc[StoreFrontOrdersStatisticsData]): StoreFrontOrdersStatisticsData {.discardable.}


var StoreFrontOrdersStatisticsData_instanceValue: StoreFrontOrdersStatisticsData
var StoreFrontOrdersStatisticsData_instanceSet = false
var StoreFrontOrdersStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontOrdersStatisticsData]): StoreFrontOrdersStatisticsData =
    if not StoreFrontOrdersStatisticsData_instanceSet:
        StoreFrontOrdersStatisticsData_instanceSet = true
        try:
            StoreFrontOrdersStatisticsData_instanceValue = newStoreFrontOrdersStatisticsData()
        except JException:
            StoreFrontOrdersStatisticsData_instanceFailed = true
            raise
    elif StoreFrontOrdersStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontOrdersStatisticsData")
    StoreFrontOrdersStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontOrdersStatisticsData(this: StoreFrontOrdersStatisticsData) =
    this.NAME = "STOREFRONT_ORDERS_STATISTICS_NAME"
    discard

proc getInstance*(t: typedesc[StoreFrontOrdersStatisticsData]): StoreFrontOrdersStatisticsData {.discardable.} =
        return StoreFrontOrdersStatisticsData.instance

proc initStoreFrontOrdersStatisticsData*(this: StoreFrontOrdersStatisticsData) =
        this.initFieldsStoreFrontOrdersStatisticsData()
        discard

proc newStoreFrontOrdersStatisticsData*(): StoreFrontOrdersStatisticsData =
    result = jnewNamed(StoreFrontOrdersStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.orders.StoreFrontOrdersStatisticsData")
    initStoreFrontOrdersStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontOrdersStatisticsData() {.used.} =
        discard StoreFrontOrdersStatisticsData.getInstance()
        discard StoreFrontOrdersStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontOrdersStatisticsData*() =
        discard StoreFrontOrdersStatisticsData.instance


