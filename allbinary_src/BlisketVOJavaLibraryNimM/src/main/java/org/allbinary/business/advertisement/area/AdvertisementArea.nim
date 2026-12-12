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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/advertisement/area/AdvertisementAreaInterface as AdvertisementAreaInterfaceModule
export AdvertisementAreaInterfaceModule
import org/allbinary/business/advertisement/area/AdvertisementAreaConstraintsInterface as AdvertisementAreaConstraintsInterfaceModule
export AdvertisementAreaConstraintsInterfaceModule

type
    AdvertisementArea* = ref object of AdvertisementAreaInterface
        name*: string
        storeName*: string
        description*: string
        advertisementAreaConstraintsInterface*: AdvertisementAreaConstraintsInterface
        campaign*: string

proc newAdvertisementArea*(hashMap: HashMap): AdvertisementArea
proc initAdvertisementArea*(this: AdvertisementArea, hashMap: HashMap)
method getName*(this: AdvertisementArea): string {.discardable.}
method getStoreName*(this: AdvertisementArea): string {.discardable.}
method getDescription*(this: AdvertisementArea): string {.discardable.}
method getConstraints*(this: AdvertisementArea): AdvertisementAreaConstraintsInterface {.discardable.}
method getCampaign*(this: AdvertisementArea): string {.discardable.}
method setName*(this: AdvertisementArea, name: string)
method setStoreName*(this: AdvertisementArea, storeName: string)
method setDescription*(this: AdvertisementArea, description: string)
method setConstraints*(this: AdvertisementArea, advertisementConstraintsInterface: AdvertisementAreaConstraintsInterface)
method setCampaign*(this: AdvertisementArea, campaign: string)

import org/allbinary/business/advertisement/campaign/AdvertisementCampaignData as AdvertisementCampaignDataModule
export AdvertisementCampaignDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/advertisement/area/AdvertisementAreaData as AdvertisementAreaDataModule
export AdvertisementAreaDataModule
import org/allbinary/business/advertisement/area/AdvertisementAreaConstraints as AdvertisementAreaConstraintsModule
export AdvertisementAreaConstraintsModule


# Java field initializers run after the base initializer
proc initFieldsAdvertisementArea(this: AdvertisementArea) =
    
    
    
    
    
    discard

proc initAdvertisementArea*(this: AdvertisementArea, hashMap: HashMap) =
        this.initFieldsAdvertisementArea()
        this.name = jCastString(hashMap.get(AdvertisementAreaData.getInstance().NAME))
        this.storeName = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        this.description = jCastString(hashMap.get(AdvertisementAreaData.getInstance().DESCRIPTION))
        var constraintsDomString: string = jCastString(hashMap.get(AdvertisementAreaData.getInstance().CONSTRAINTS))
        var document: Document = DomDocumentHelper.create(constraintsDomString)
        this.advertisementAreaConstraintsInterface = newAdvertisementAreaConstraints(document)
        this.campaign = jCastString(hashMap.get(AdvertisementCampaignData.getInstance().NAME))

proc newAdvertisementArea*(hashMap: HashMap): AdvertisementArea =
    result = jnewNamed(AdvertisementArea(), "org.allbinary.business.advertisement.area.AdvertisementArea")
    initAdvertisementArea(result, hashMap)

method getName*(this: AdvertisementArea): string {.discardable.} =
        return this.name

method getStoreName*(this: AdvertisementArea): string {.discardable.} =
        return this.storeName

method getDescription*(this: AdvertisementArea): string {.discardable.} =
        return this.description

method getConstraints*(this: AdvertisementArea): AdvertisementAreaConstraintsInterface {.discardable.} =
        return this.advertisementAreaConstraintsInterface

method getCampaign*(this: AdvertisementArea): string {.discardable.} =
        return this.campaign

method setName*(this: AdvertisementArea, name: string) =
        this.name = name

method setStoreName*(this: AdvertisementArea, storeName: string) =
        this.storeName = storeName

method setDescription*(this: AdvertisementArea, description: string) =
        this.description = description

method setConstraints*(this: AdvertisementArea, advertisementConstraintsInterface: AdvertisementAreaConstraintsInterface) =
        this.advertisementAreaConstraintsInterface = this.advertisementAreaConstraintsInterface

method setCampaign*(this: AdvertisementArea, campaign: string) =
        this.campaign = campaign

