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

type
    StoreFrontInventoryStatisticsData* = ref object of JObject
        NAME*: string
        NUMBEROFITEMS*: string
        TOTALVALUE*: string

proc newStoreFrontInventoryStatisticsData*(): StoreFrontInventoryStatisticsData
proc initStoreFrontInventoryStatisticsData*(this: StoreFrontInventoryStatisticsData)
proc getInstance*(t: typedesc[StoreFrontInventoryStatisticsData]): StoreFrontInventoryStatisticsData {.discardable.}


var StoreFrontInventoryStatisticsData_instanceValue: StoreFrontInventoryStatisticsData
var StoreFrontInventoryStatisticsData_instanceSet = false
var StoreFrontInventoryStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontInventoryStatisticsData]): StoreFrontInventoryStatisticsData =
    if not StoreFrontInventoryStatisticsData_instanceSet:
        StoreFrontInventoryStatisticsData_instanceSet = true
        try:
            StoreFrontInventoryStatisticsData_instanceValue = newStoreFrontInventoryStatisticsData()
        except JException:
            StoreFrontInventoryStatisticsData_instanceFailed = true
            raise
    elif StoreFrontInventoryStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontInventoryStatisticsData")
    StoreFrontInventoryStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontInventoryStatisticsData(this: StoreFrontInventoryStatisticsData) =
    this.NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME"
    this.NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
    this.TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
    discard

proc getInstance*(t: typedesc[StoreFrontInventoryStatisticsData]): StoreFrontInventoryStatisticsData {.discardable.} =
        return StoreFrontInventoryStatisticsData.instance

proc initStoreFrontInventoryStatisticsData*(this: StoreFrontInventoryStatisticsData) =
        this.initFieldsStoreFrontInventoryStatisticsData()
        discard

proc newStoreFrontInventoryStatisticsData*(): StoreFrontInventoryStatisticsData =
    result = jnewNamed(StoreFrontInventoryStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData")
    initStoreFrontInventoryStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontInventoryStatisticsData() {.used.} =
        discard StoreFrontInventoryStatisticsData.getInstance()
        discard StoreFrontInventoryStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontInventoryStatisticsData*() =
        discard StoreFrontInventoryStatisticsData.instance


