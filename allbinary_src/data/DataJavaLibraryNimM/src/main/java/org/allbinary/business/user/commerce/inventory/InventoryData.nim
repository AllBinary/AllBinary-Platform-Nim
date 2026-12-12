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
# package org.allbinary.business.user.commerce.inventory

{.warning[UnusedImport]: off.}
import allbinary_java

type
    InventoryData* = ref object of JObject

proc newInventoryData*(): InventoryData

var InventoryData_INVENTORYValue: string
var InventoryData_INVENTORYSet = false
var InventoryData_INVENTORYFailed = false
proc INVENTORY*(t: typedesc[InventoryData]): string =
    if not InventoryData_INVENTORYSet:
        InventoryData_INVENTORYSet = true
        try:
            InventoryData_INVENTORYValue = "INVENTORY"
        except JException:
            InventoryData_INVENTORYFailed = true
            raise
    elif InventoryData_INVENTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryData")
    InventoryData_INVENTORYValue



proc initInventoryData*(this: InventoryData) =
    discard

proc newInventoryData*(): InventoryData =
    result = jnewNamed(InventoryData(), "org.allbinary.business.user.commerce.inventory.InventoryData")
    initInventoryData(result)

