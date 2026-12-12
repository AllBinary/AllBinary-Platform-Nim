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
# package org.allbinary.business.context.modules.storefront.statistics.users

{.warning[UnusedImport]: off.}
import allbinary_java

type
    StoreFrontUsersStatisticsData* = ref object of JObject
        NAME*: string
        NUMBEROFUSERS*: string

proc newStoreFrontUsersStatisticsData*(): StoreFrontUsersStatisticsData
proc initStoreFrontUsersStatisticsData*(this: StoreFrontUsersStatisticsData)
proc getInstance*(t: typedesc[StoreFrontUsersStatisticsData]): StoreFrontUsersStatisticsData {.discardable.}


var StoreFrontUsersStatisticsData_instanceValue: StoreFrontUsersStatisticsData
var StoreFrontUsersStatisticsData_instanceSet = false
var StoreFrontUsersStatisticsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontUsersStatisticsData]): StoreFrontUsersStatisticsData =
    if not StoreFrontUsersStatisticsData_instanceSet:
        StoreFrontUsersStatisticsData_instanceSet = true
        try:
            StoreFrontUsersStatisticsData_instanceValue = newStoreFrontUsersStatisticsData()
        except JException:
            StoreFrontUsersStatisticsData_instanceFailed = true
            raise
    elif StoreFrontUsersStatisticsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontUsersStatisticsData")
    StoreFrontUsersStatisticsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontUsersStatisticsData(this: StoreFrontUsersStatisticsData) =
    this.NAME = "STOREFRONT_USERS_STATISTICS_NAME"
    this.NUMBEROFUSERS = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
    discard

proc initStoreFrontUsersStatisticsData*(this: StoreFrontUsersStatisticsData) =
        this.initFieldsStoreFrontUsersStatisticsData()
        discard

proc newStoreFrontUsersStatisticsData*(): StoreFrontUsersStatisticsData =
    result = jnewNamed(StoreFrontUsersStatisticsData(), "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData")
    initStoreFrontUsersStatisticsData(result)

proc getInstance*(t: typedesc[StoreFrontUsersStatisticsData]): StoreFrontUsersStatisticsData {.discardable.} =
        return StoreFrontUsersStatisticsData.instance

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontUsersStatisticsData() {.used.} =
        discard StoreFrontUsersStatisticsData.getInstance()
        discard StoreFrontUsersStatisticsData.instance


when defined(jClinits):
    proc jclinitStoreFrontUsersStatisticsData*() =
        discard StoreFrontUsersStatisticsData.instance


