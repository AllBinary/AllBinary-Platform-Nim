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
# package org.allbinary.business.advertisement.search.website

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/advertisement/search/website/AdvertisementWebsiteInterface as AdvertisementWebsiteInterfaceModule
export AdvertisementWebsiteInterfaceModule

type
    BasicAdvertisementWebsite* = ref object of AdvertisementWebsiteInterface
        websiteId*: string

proc newBasicAdvertisementWebsite*(websiteId: string): BasicAdvertisementWebsite
proc initBasicAdvertisementWebsite*(this: BasicAdvertisementWebsite, websiteId: string)
method toString*(this: BasicAdvertisementWebsite): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsBasicAdvertisementWebsite(this: BasicAdvertisementWebsite) =
    
    discard

proc initBasicAdvertisementWebsite*(this: BasicAdvertisementWebsite, websiteId: string) =
        this.initFieldsBasicAdvertisementWebsite()
        this.websiteId = websiteId

proc newBasicAdvertisementWebsite*(websiteId: string): BasicAdvertisementWebsite =
    result = jnewNamed(BasicAdvertisementWebsite(), "org.allbinary.business.advertisement.search.website.BasicAdvertisementWebsite")
    initBasicAdvertisementWebsite(result, websiteId)

method toString*(this: BasicAdvertisementWebsite): string {.discardable.} =
        return this.websiteId

