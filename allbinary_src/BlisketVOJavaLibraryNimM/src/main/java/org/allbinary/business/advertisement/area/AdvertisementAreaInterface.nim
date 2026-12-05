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
import org/allbinary/business/advertisement/area/AdvertisementAreaConstraintsInterface as AdvertisementAreaConstraintsInterfaceModule
export AdvertisementAreaConstraintsInterfaceModule

type
    AdvertisementAreaInterface* = ref object of JObject

proc newAdvertisementAreaInterface*(): AdvertisementAreaInterface = AdvertisementAreaInterface()



method getName*(this: AdvertisementAreaInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getStoreName*(this: AdvertisementAreaInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getStoreName")

method getDescription*(this: AdvertisementAreaInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDescription")

method getConstraints*(this: AdvertisementAreaInterface): AdvertisementAreaConstraintsInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getConstraints")

method getCampaign*(this: AdvertisementAreaInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCampaign")

method setName*(this: AdvertisementAreaInterface, name: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setStoreName*(this: AdvertisementAreaInterface, storeName: string) {.base.} =
        raise newJException("AbstractMethodError", "setStoreName")

method setDescription*(this: AdvertisementAreaInterface, description: string) {.base.} =
        raise newJException("AbstractMethodError", "setDescription")

method setConstraints*(this: AdvertisementAreaInterface, advertisementConstraintsInterface: AdvertisementAreaConstraintsInterface) {.base.} =
        raise newJException("AbstractMethodError", "setConstraints")

method setCampaign*(this: AdvertisementAreaInterface, campaign: string) {.base.} =
        raise newJException("AbstractMethodError", "setCampaign")

