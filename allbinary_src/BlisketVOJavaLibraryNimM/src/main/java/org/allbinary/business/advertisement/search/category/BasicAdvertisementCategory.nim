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
import org/allbinary/business/advertisement/search/category/AdvertisementCategoryInterface as AdvertisementCategoryInterfaceModule
export AdvertisementCategoryInterfaceModule

type
    BasicAdvertisementCategory* = ref object of AdvertisementCategoryInterface
        categoryId*: string

proc newBasicAdvertisementCategory*(categoryId: string): BasicAdvertisementCategory
proc initBasicAdvertisementCategory*(this: BasicAdvertisementCategory, categoryId: string)
method toString*(this: BasicAdvertisementCategory): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsBasicAdvertisementCategory(this: BasicAdvertisementCategory) =
    
    discard

proc initBasicAdvertisementCategory*(this: BasicAdvertisementCategory, categoryId: string) =
        this.initFieldsBasicAdvertisementCategory()
        this.categoryId = categoryId

proc newBasicAdvertisementCategory*(categoryId: string): BasicAdvertisementCategory =
    result = jnewNamed(BasicAdvertisementCategory(), "org.allbinary.business.advertisement.search.category.BasicAdvertisementCategory")
    initBasicAdvertisementCategory(result, categoryId)

method toString*(this: BasicAdvertisementCategory): string {.discardable.} =
        return this.categoryId

