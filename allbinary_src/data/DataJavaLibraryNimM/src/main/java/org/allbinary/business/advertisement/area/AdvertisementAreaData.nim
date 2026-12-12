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
# package org.allbinary.business.advertisement.area

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AdvertisementAreaData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string
        CONSTRAINTS*: string

proc newAdvertisementAreaData*(): AdvertisementAreaData
proc initAdvertisementAreaData*(this: AdvertisementAreaData)
proc getInstance*(t: typedesc[AdvertisementAreaData]): AdvertisementAreaData {.discardable.}


var AdvertisementAreaData_instanceValue: AdvertisementAreaData
var AdvertisementAreaData_instanceSet = false
var AdvertisementAreaData_instanceFailed = false
proc instance*(t: typedesc[AdvertisementAreaData]): AdvertisementAreaData =
    if not AdvertisementAreaData_instanceSet:
        AdvertisementAreaData_instanceSet = true
        try:
            AdvertisementAreaData_instanceValue = newAdvertisementAreaData()
        except JException:
            AdvertisementAreaData_instanceFailed = true
            raise
    elif AdvertisementAreaData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementAreaData")
    AdvertisementAreaData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAdvertisementAreaData(this: AdvertisementAreaData) =
    this.NAME = "ADVERTISEMENT_NAME"
    this.DESCRIPTION = "ADVERTISEMENT_DESCRIPTION"
    this.CONSTRAINTS = "ADVERTISEMENT_CONSTRAINTS"
    discard

proc getInstance*(t: typedesc[AdvertisementAreaData]): AdvertisementAreaData {.discardable.} =
        return AdvertisementAreaData.instance

proc initAdvertisementAreaData*(this: AdvertisementAreaData) =
        this.initFieldsAdvertisementAreaData()
        discard

proc newAdvertisementAreaData*(): AdvertisementAreaData =
    result = jnewNamed(AdvertisementAreaData(), "org.allbinary.business.advertisement.area.AdvertisementAreaData")
    initAdvertisementAreaData(result)

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementAreaData() {.used.} =
        discard AdvertisementAreaData.getInstance()
        discard AdvertisementAreaData.instance


when defined(jClinits):
    proc jclinitAdvertisementAreaData*() =
        discard AdvertisementAreaData.instance


