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
# package org.allbinary.business.user.commerce.inventory.item.special

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SpecialItemData* = ref object of JObject

proc newSpecialItemData*(): SpecialItemData

var SpecialItemData_START_TIMEValue: string
var SpecialItemData_START_TIMESet = false
proc START_TIME*(t: typedesc[SpecialItemData]): string =
    if not SpecialItemData_START_TIMESet:
        SpecialItemData_START_TIMESet = true
        SpecialItemData_START_TIMEValue = "SPECIALITEM_START_TIME"
    SpecialItemData_START_TIMEValue

var SpecialItemData_END_TIMEValue: string
var SpecialItemData_END_TIMESet = false
proc END_TIME*(t: typedesc[SpecialItemData]): string =
    if not SpecialItemData_END_TIMESet:
        SpecialItemData_END_TIMESet = true
        SpecialItemData_END_TIMEValue = "SPECIALITEM_END_TIME"
    SpecialItemData_END_TIMEValue



proc initSpecialItemData*(this: SpecialItemData) =
    discard

proc newSpecialItemData*(): SpecialItemData =
    result = SpecialItemData()
    initSpecialItemData(result)

