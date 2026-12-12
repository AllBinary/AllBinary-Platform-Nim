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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/advertisement/AdvertisementInterface as AdvertisementInterfaceModule
export AdvertisementInterfaceModule
import org/allbinary/business/advertisement/AdvertisementsInterface as AdvertisementsInterfaceModule
export AdvertisementsInterfaceModule
import org/allbinary/business/advertisement/search/AdvertisementSearchInterface as AdvertisementSearchInterfaceModule
export AdvertisementSearchInterfaceModule
import org/allbinary/business/advertisement/campaign/AdvertisementCampaignsInterface as AdvertisementCampaignsInterfaceModule
export AdvertisementCampaignsInterfaceModule

type
    AdvertisementCampaigns* = ref object of AdvertisementCampaignsInterface
        advertisementsVector*: BasicArrayList

proc newAdvertisementCampaigns*(vector: BasicArrayList): AdvertisementCampaigns
proc initAdvertisementCampaigns*(this: AdvertisementCampaigns, vector: BasicArrayList)
method add*(this: AdvertisementCampaigns, advertisementInterface: AdvertisementInterface)
method get*(this: AdvertisementCampaigns, index: int32): AdvertisementInterface {.discardable.}
method size*(this: AdvertisementCampaigns): int32 {.discardable.}
method isEnabled*(this: AdvertisementCampaigns): bool {.discardable.}
method search*(this: AdvertisementCampaigns, advertisementSearchInterface: AdvertisementSearchInterface): AdvertisementsInterface {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsAdvertisementCampaigns(this: AdvertisementCampaigns) =
    
    discard

proc initAdvertisementCampaigns*(this: AdvertisementCampaigns, vector: BasicArrayList) =
        this.initFieldsAdvertisementCampaigns()
        this.advertisementsVector = this.advertisementsVector

proc newAdvertisementCampaigns*(vector: BasicArrayList): AdvertisementCampaigns =
    result = jnewNamed(AdvertisementCampaigns(), "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns")
    initAdvertisementCampaigns(result, vector)

method add*(this: AdvertisementCampaigns, advertisementInterface: AdvertisementInterface) =
        this.advertisementsVector.add(advertisementInterface)

method get*(this: AdvertisementCampaigns, index: int32): AdvertisementInterface {.discardable.} =
        return AdvertisementInterface(JObject(this.advertisementsVector.get(index)))

method size*(this: AdvertisementCampaigns): int32 {.discardable.} =
        return this.advertisementsVector.size()

method isEnabled*(this: AdvertisementCampaigns): bool {.discardable.} =
        return true

method search*(this: AdvertisementCampaigns, advertisementSearchInterface: AdvertisementSearchInterface): AdvertisementsInterface {.base, discardable.} =
        return nil

