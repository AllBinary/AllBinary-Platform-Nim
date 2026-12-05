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
import org/allbinary/business/advertisement/AdvertisementInterface as AdvertisementInterfaceModule
export AdvertisementInterfaceModule

type
    AdvertisementCampaignsInterface* = ref object of JObject

proc newAdvertisementCampaignsInterface*(): AdvertisementCampaignsInterface = AdvertisementCampaignsInterface()



method add*(this: AdvertisementCampaignsInterface, advertisementInterface: AdvertisementInterface) {.base.} =
        raise newJException("AbstractMethodError", "add")

method get*(this: AdvertisementCampaignsInterface, index: int32): AdvertisementInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method size*(this: AdvertisementCampaignsInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "size")

method isEnabled*(this: AdvertisementCampaignsInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isEnabled")

