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
import org/allbinary/business/advertisement/AdvertisementsInterface as AdvertisementsInterfaceModule
export AdvertisementsInterfaceModule
import org/allbinary/business/advertisement/search/AdvertisementSearchInterface as AdvertisementSearchInterfaceModule
export AdvertisementSearchInterfaceModule

type
    AdvertisementCampaignInterface* = ref object of JObject

proc newAdvertisementCampaignInterface*(): AdvertisementCampaignInterface = AdvertisementCampaignInterface()



method getName*(this: AdvertisementCampaignInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getComponent*(this: AdvertisementCampaignInterface): JObject {.base, discardable.} =
        raise newJException("AbstractMethodError", "getComponent")

method setName*(this: AdvertisementCampaignInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setComponentName*(this: AdvertisementCampaignInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "setComponentName")

method search*(this: AdvertisementCampaignInterface, advertisementSearchInterface: AdvertisementSearchInterface): AdvertisementsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "search")

