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
# package org.allbinary.business.advertisement

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AdvertisementData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string

proc newAdvertisementData*(): AdvertisementData
proc initAdvertisementData*(this: AdvertisementData)
proc getInstance*(t: typedesc[AdvertisementData]): AdvertisementData {.discardable.}


var AdvertisementData_instanceValue: AdvertisementData
var AdvertisementData_instanceSet = false
var AdvertisementData_instanceFailed = false
proc instance*(t: typedesc[AdvertisementData]): AdvertisementData =
    if not AdvertisementData_instanceSet:
        AdvertisementData_instanceSet = true
        try:
            AdvertisementData_instanceValue = newAdvertisementData()
        except JException:
            AdvertisementData_instanceFailed = true
            raise
    elif AdvertisementData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementData")
    AdvertisementData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAdvertisementData(this: AdvertisementData) =
    this.NAME = "ADVERTISEMENT_NAME"
    this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
    discard

proc getInstance*(t: typedesc[AdvertisementData]): AdvertisementData {.discardable.} =
        return AdvertisementData.instance

proc initAdvertisementData*(this: AdvertisementData) =
        this.initFieldsAdvertisementData()
        discard

proc newAdvertisementData*(): AdvertisementData =
    result = jnewNamed(AdvertisementData(), "org.allbinary.business.advertisement.AdvertisementData")
    initAdvertisementData(result)

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementData() {.used.} =
        discard AdvertisementData.getInstance()
        discard AdvertisementData.instance


when defined(jClinits):
    proc jclinitAdvertisementData*() =
        discard AdvertisementData.instance


