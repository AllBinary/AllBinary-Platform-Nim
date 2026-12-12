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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/advertisement/AdvertisementsInterface as AdvertisementsInterfaceModule
export AdvertisementsInterfaceModule
import org/allbinary/business/advertisement/search/AdvertisementSearchInterface as AdvertisementSearchInterfaceModule
export AdvertisementSearchInterfaceModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignInterface as AdvertisementCampaignInterfaceModule
export AdvertisementCampaignInterfaceModule

type
    AdvertisementCampaign* = ref object of AdvertisementCampaignInterface
        hashMap*: HashMap

proc newAdvertisementCampaign*(hashMap: HashMap): AdvertisementCampaign
proc initAdvertisementCampaign*(this: AdvertisementCampaign, hashMap: HashMap)
method getComponent*(this: AdvertisementCampaign): JObject {.discardable.}
method getName*(this: AdvertisementCampaign): string {.discardable.}
method setComponentName*(this: AdvertisementCampaign, name: string)
method setName*(this: AdvertisementCampaign, name: string)
method search*(this: AdvertisementCampaign, advertisementSearchInterface: AdvertisementSearchInterface): AdvertisementsInterface {.discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignData as AdvertisementCampaignDataModule
export AdvertisementCampaignDataModule


# Java field initializers run after the base initializer
proc initFieldsAdvertisementCampaign(this: AdvertisementCampaign) =
    
    discard

proc initAdvertisementCampaign*(this: AdvertisementCampaign, hashMap: HashMap) =
        this.initFieldsAdvertisementCampaign()
        this.hashMap = hashMap

proc newAdvertisementCampaign*(hashMap: HashMap): AdvertisementCampaign =
    result = jnewNamed(AdvertisementCampaign(), "org.allbinary.business.advertisement.campaign.AdvertisementCampaign")
    initAdvertisementCampaign(result, hashMap)

method getComponent*(this: AdvertisementCampaign): JObject {.discardable.} =
        return nil

method getName*(this: AdvertisementCampaign): string {.discardable.} =
        return jCastString(this.hashMap.get(AdvertisementCampaignData.getInstance().NAME))

method setComponentName*(this: AdvertisementCampaign, name: string) =
        this.hashMap.put(DynamicObjectData.NAME, name)

method setName*(this: AdvertisementCampaign, name: string) =
        this.hashMap.put(AdvertisementCampaignData.getInstance().NAME, name)

method search*(this: AdvertisementCampaign, advertisementSearchInterface: AdvertisementSearchInterface): AdvertisementsInterface {.discardable.} =
        return nil

