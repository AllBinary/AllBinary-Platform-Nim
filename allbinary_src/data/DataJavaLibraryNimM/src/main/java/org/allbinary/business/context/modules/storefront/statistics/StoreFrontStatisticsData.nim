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

type
    StoreFrontStatisticsData* = ref object of JObject
        NAME*: string

proc newStoreFrontStatisticsData*(): StoreFrontStatisticsData
proc initStoreFrontStatisticsData*(this: StoreFrontStatisticsData)
proc getInstance*(t: typedesc[StoreFrontStatisticsData]): StoreFrontStatisticsData {.discardable.}


var StoreFrontStatisticsData_instanceValue: StoreFrontStatisticsData
var StoreFrontStatisticsData_instanceSet = false
var StoreFrontStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontStatisticsData]): StoreFrontStatisticsData =
    if not StoreFrontStatisticsData_instanceSet:
        StoreFrontStatisticsData_instanceSet = true
        try:
            StoreFrontStatisticsData_instanceValue = newStoreFrontStatisticsData()
        except JException:
            StoreFrontStatisticsData_instanceFailed = true
            raise
    elif StoreFrontStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontStatisticsData")
    StoreFrontStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontStatisticsData(this: StoreFrontStatisticsData) =
    this.NAME = "STOREFRONT_STATISTICS_NAME"
    discard

proc getInstance*(t: typedesc[StoreFrontStatisticsData]): StoreFrontStatisticsData {.discardable.} =
        return StoreFrontStatisticsData.instance

proc initStoreFrontStatisticsData*(this: StoreFrontStatisticsData) =
        this.initFieldsStoreFrontStatisticsData()
        discard

proc newStoreFrontStatisticsData*(): StoreFrontStatisticsData =
    result = jnewNamed(StoreFrontStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData")
    initStoreFrontStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontStatisticsData() {.used.} =
        discard StoreFrontStatisticsData.getInstance()
        discard StoreFrontStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontStatisticsData*() =
        discard StoreFrontStatisticsData.instance


