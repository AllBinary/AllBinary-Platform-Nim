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
# package org.allbinary.business.user.commerce.inventory.item.custom

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CustomItemData* = ref object of JObject

proc newCustomItemData*(): CustomItemData

var CustomItemData_PACKAGEValue: string
var CustomItemData_PACKAGESet = false
var CustomItemData_PACKAGEFailed = false
proc PACKAGE*(t: typedesc[CustomItemData]): string =
    if not CustomItemData_PACKAGESet:
        CustomItemData_PACKAGESet = true
        try:
            CustomItemData_PACKAGEValue = "CUSTOMITEM_PACKAGE"
        except JException:
            CustomItemData_PACKAGEFailed = true
            raise
    elif CustomItemData_PACKAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemData")
    CustomItemData_PACKAGEValue



proc initCustomItemData*(this: CustomItemData) =
    discard

proc newCustomItemData*(): CustomItemData =
    result = jnewNamed(CustomItemData(), "org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData")
    initCustomItemData(result)

