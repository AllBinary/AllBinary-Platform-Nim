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

type
    StoreFrontAdvertisementsStatisticsData* = ref object of JObject
        NAME*: string

proc newStoreFrontAdvertisementsStatisticsData*(): StoreFrontAdvertisementsStatisticsData
proc initStoreFrontAdvertisementsStatisticsData*(this: StoreFrontAdvertisementsStatisticsData)
proc getInstance*(t: typedesc[StoreFrontAdvertisementsStatisticsData]): StoreFrontAdvertisementsStatisticsData {.discardable.}


var StoreFrontAdvertisementsStatisticsData_instanceValue: StoreFrontAdvertisementsStatisticsData
var StoreFrontAdvertisementsStatisticsData_instanceSet = false
var StoreFrontAdvertisementsStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontAdvertisementsStatisticsData]): StoreFrontAdvertisementsStatisticsData =
    if not StoreFrontAdvertisementsStatisticsData_instanceSet:
        StoreFrontAdvertisementsStatisticsData_instanceSet = true
        try:
            StoreFrontAdvertisementsStatisticsData_instanceValue = newStoreFrontAdvertisementsStatisticsData()
        except JException:
            StoreFrontAdvertisementsStatisticsData_instanceFailed = true
            raise
    elif StoreFrontAdvertisementsStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontAdvertisementsStatisticsData")
    StoreFrontAdvertisementsStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontAdvertisementsStatisticsData(this: StoreFrontAdvertisementsStatisticsData) =
    this.NAME = "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
    discard

proc getInstance*(t: typedesc[StoreFrontAdvertisementsStatisticsData]): StoreFrontAdvertisementsStatisticsData {.discardable.} =
        return StoreFrontAdvertisementsStatisticsData.instance

proc initStoreFrontAdvertisementsStatisticsData*(this: StoreFrontAdvertisementsStatisticsData) =
        this.initFieldsStoreFrontAdvertisementsStatisticsData()
        discard

proc newStoreFrontAdvertisementsStatisticsData*(): StoreFrontAdvertisementsStatisticsData =
    result = jnewNamed(StoreFrontAdvertisementsStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsData")
    initStoreFrontAdvertisementsStatisticsData(result)

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontAdvertisementsStatisticsData() {.used.} =
        discard StoreFrontAdvertisementsStatisticsData.getInstance()
        discard StoreFrontAdvertisementsStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontAdvertisementsStatisticsData*() =
        discard StoreFrontAdvertisementsStatisticsData.instance


