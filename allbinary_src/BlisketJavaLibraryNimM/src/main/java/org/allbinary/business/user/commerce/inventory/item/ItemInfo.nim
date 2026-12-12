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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ItemInfo* = ref object of JObject
        `type`*: JArray[string]
        view*: JArray[string]
        data*: JArray[string]
        creationDate*: JArray[string]
        lastModified*: JArray[string]

proc newItemInfo*(): ItemInfo
proc initItemInfo*(this: ItemInfo)



# Java field initializers run after the base initializer
proc initFieldsItemInfo(this: ItemInfo) =
    
    
    
    
    
    discard

proc initItemInfo*(this: ItemInfo) =
        this.initFieldsItemInfo()
        discard

proc newItemInfo*(): ItemInfo =
    result = jnewNamed(ItemInfo(), "org.allbinary.business.user.commerce.inventory.item.ItemInfo")
    initItemInfo(result)

