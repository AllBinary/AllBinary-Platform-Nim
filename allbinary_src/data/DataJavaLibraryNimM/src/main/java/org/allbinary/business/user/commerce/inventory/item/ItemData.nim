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
    ItemData* = ref object of JObject

proc newItemData*(): ItemData

var ItemData_ITEMValue: string
var ItemData_ITEMSet = false
var ItemData_ITEMFailed = false
proc ITEM*(t: typedesc[ItemData]): string =
    if not ItemData_ITEMSet:
        ItemData_ITEMSet = true
        try:
            ItemData_ITEMValue = "ITEM"
        except JException:
            ItemData_ITEMFailed = true
            raise
    elif ItemData_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ItemData")
    ItemData_ITEMValue



proc initItemData*(this: ItemData) =
    discard

proc newItemData*(): ItemData =
    result = jnewNamed(ItemData(), "org.allbinary.business.user.commerce.inventory.item.ItemData")
    initItemData(result)

