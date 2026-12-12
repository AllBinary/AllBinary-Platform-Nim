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
# package org.allbinary.business.advertisement.search

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AdvertisementSearchData* = ref object of JObject
        TITLE*: string
        PRICE*: string
        RELEVANCY*: string
        POPULARITY*: string

proc newAdvertisementSearchData*(): AdvertisementSearchData
proc initAdvertisementSearchData*(this: AdvertisementSearchData)
proc getInstance*(t: typedesc[AdvertisementSearchData]): AdvertisementSearchData {.discardable.}


var AdvertisementSearchData_instanceValue: AdvertisementSearchData
var AdvertisementSearchData_instanceSet = false
var AdvertisementSearchData_instanceFailed = false
proc instance*(t: typedesc[AdvertisementSearchData]): AdvertisementSearchData =
    if not AdvertisementSearchData_instanceSet:
        AdvertisementSearchData_instanceSet = true
        try:
            AdvertisementSearchData_instanceValue = newAdvertisementSearchData()
        except JException:
            AdvertisementSearchData_instanceFailed = true
            raise
    elif AdvertisementSearchData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementSearchData")
    AdvertisementSearchData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAdvertisementSearchData(this: AdvertisementSearchData) =
    this.TITLE = "AFFILIATE_TITLE"
    this.PRICE = "AFFILIATE_PRICE"
    this.RELEVANCY = "AFFILIATE_RELEVANCY"
    this.POPULARITY = "AFFILIATE_POPULARITY"
    discard

proc getInstance*(t: typedesc[AdvertisementSearchData]): AdvertisementSearchData {.discardable.} =
        return AdvertisementSearchData.instance

proc initAdvertisementSearchData*(this: AdvertisementSearchData) =
        this.initFieldsAdvertisementSearchData()
        discard

proc newAdvertisementSearchData*(): AdvertisementSearchData =
    result = jnewNamed(AdvertisementSearchData(), "org.allbinary.business.advertisement.search.AdvertisementSearchData")
    initAdvertisementSearchData(result)

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementSearchData() {.used.} =
        discard AdvertisementSearchData.getInstance()
        discard AdvertisementSearchData.instance


when defined(jClinits):
    proc jclinitAdvertisementSearchData*() =
        discard AdvertisementSearchData.instance


