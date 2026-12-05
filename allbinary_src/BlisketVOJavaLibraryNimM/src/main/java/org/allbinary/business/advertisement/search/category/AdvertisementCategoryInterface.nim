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
# package org.allbinary.business.advertisement.search.category

{.warning[UnusedImport]: off.}
import allbinary_java

type
    AdvertisementCategoryInterface* = ref object of JObject

proc newAdvertisementCategoryInterface*(): AdvertisementCategoryInterface = AdvertisementCategoryInterface()



method toString*(this: AdvertisementCategoryInterface): string {.discardable.} =
        raise newJException("AbstractMethodError", "toString")

