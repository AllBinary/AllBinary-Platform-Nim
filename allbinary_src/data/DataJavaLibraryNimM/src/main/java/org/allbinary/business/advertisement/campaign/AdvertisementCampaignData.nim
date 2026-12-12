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
# package org.allbinary.business.advertisement.campaign

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AdvertisementCampaignData* = ref object of JObject
        NAME*: string
        DESCRIPTION*: string
        CONFIG*: string

proc newAdvertisementCampaignData*(): AdvertisementCampaignData
proc initAdvertisementCampaignData*(this: AdvertisementCampaignData)
proc getInstance*(t: typedesc[AdvertisementCampaignData]): AdvertisementCampaignData {.discardable.}


var AdvertisementCampaignData_instanceValue: AdvertisementCampaignData
var AdvertisementCampaignData_instanceSet = false
var AdvertisementCampaignData_instanceFailed = false
proc instance*(t: typedesc[AdvertisementCampaignData]): AdvertisementCampaignData =
    if not AdvertisementCampaignData_instanceSet:
        AdvertisementCampaignData_instanceSet = true
        try:
            AdvertisementCampaignData_instanceValue = newAdvertisementCampaignData()
        except JException:
            AdvertisementCampaignData_instanceFailed = true
            raise
    elif AdvertisementCampaignData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdvertisementCampaignData")
    AdvertisementCampaignData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAdvertisementCampaignData(this: AdvertisementCampaignData) =
    this.NAME = "ADVERTISEMENTCAMPAIGN_NAME"
    this.DESCRIPTION = "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
    this.CONFIG = "ADVERTISEMENTCAMPAIGN_CONFIG"
    discard

proc getInstance*(t: typedesc[AdvertisementCampaignData]): AdvertisementCampaignData {.discardable.} =
        return AdvertisementCampaignData.instance

proc initAdvertisementCampaignData*(this: AdvertisementCampaignData) =
        this.initFieldsAdvertisementCampaignData()
        discard

proc newAdvertisementCampaignData*(): AdvertisementCampaignData =
    result = jnewNamed(AdvertisementCampaignData(), "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData")
    initAdvertisementCampaignData(result)

when defined(jStaticCheck):
    proc jStaticCheckAdvertisementCampaignData() {.used.} =
        discard AdvertisementCampaignData.getInstance()
        discard AdvertisementCampaignData.instance


when defined(jClinits):
    proc jclinitAdvertisementCampaignData*() =
        discard AdvertisementCampaignData.instance


