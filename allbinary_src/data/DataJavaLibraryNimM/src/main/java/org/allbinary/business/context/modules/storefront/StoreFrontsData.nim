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
# package org.allbinary.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java

type
    StoreFrontsData* = ref object of JObject
        TYPE*: string
        RETAIL*: string
        SUBSCRIPTION*: string
        AUCTION*: string
        NEWS*: string
        BLOG*: string
        FORUM*: string

proc newStoreFrontsData*(): StoreFrontsData
proc getInstance*(t: typedesc[StoreFrontsData]): StoreFrontsData {.discardable.}


var StoreFrontsData_instanceValue: StoreFrontsData
var StoreFrontsData_instanceSet = false
var StoreFrontsData_instanceFailed = false
proc instance*(t: typedesc[StoreFrontsData]): StoreFrontsData =
    if not StoreFrontsData_instanceSet:
        StoreFrontsData_instanceSet = true
        try:
            StoreFrontsData_instanceValue = newStoreFrontsData()
        except JException:
            StoreFrontsData_instanceFailed = true
            raise
    elif StoreFrontsData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsData")
    StoreFrontsData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreFrontsData(this: StoreFrontsData) =
    this.TYPE = "STOREFRONTS_TYPE"
    this.RETAIL = "STOREFRONTS_RETAIL"
    this.SUBSCRIPTION = "STOREFRONTS_SUBSCRIPTION"
    this.AUCTION = "STOREFRONTS_AUCTION"
    this.NEWS = "STOREFRONTS_NEWS"
    this.BLOG = "STOREFRONTS_BLOG"
    this.FORUM = "STOREFRONTS_FORUM"
    discard

proc initStoreFrontsData*(this: StoreFrontsData) =
    this.initFieldsStoreFrontsData()

proc newStoreFrontsData*(): StoreFrontsData =
    result = jnewNamed(StoreFrontsData(), "org.allbinary.business.context.modules.storefront.StoreFrontsData")
    initStoreFrontsData(result)

proc getInstance*(t: typedesc[StoreFrontsData]): StoreFrontsData {.discardable.} =
        return StoreFrontsData.instance

when defined(jStaticCheck):
    proc jStaticCheckStoreFrontsData() {.used.} =
        discard StoreFrontsData.getInstance()
        discard StoreFrontsData.instance


when defined(jClinits):
    proc jclinitStoreFrontsData*() =
        discard StoreFrontsData.instance


