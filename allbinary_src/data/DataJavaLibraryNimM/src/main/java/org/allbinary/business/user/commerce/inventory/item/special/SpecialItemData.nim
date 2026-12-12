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
var SpecialItemData_START_TIMEFailed = false
proc START_TIME*(t: typedesc[SpecialItemData]): string =
    if not SpecialItemData_START_TIMESet:
        SpecialItemData_START_TIMESet = true
        try:
            SpecialItemData_START_TIMEValue = "SPECIALITEM_START_TIME"
        except JException:
            SpecialItemData_START_TIMEFailed = true
            raise
    elif SpecialItemData_START_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialItemData")
    SpecialItemData_START_TIMEValue

var SpecialItemData_END_TIMEValue: string
var SpecialItemData_END_TIMESet = false
var SpecialItemData_END_TIMEFailed = false
proc END_TIME*(t: typedesc[SpecialItemData]): string =
    if not SpecialItemData_END_TIMESet:
        SpecialItemData_END_TIMESet = true
        try:
            SpecialItemData_END_TIMEValue = "SPECIALITEM_END_TIME"
        except JException:
            SpecialItemData_END_TIMEFailed = true
            raise
    elif SpecialItemData_END_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpecialItemData")
    SpecialItemData_END_TIMEValue



proc initSpecialItemData*(this: SpecialItemData) =
    discard

proc newSpecialItemData*(): SpecialItemData =
    result = jnewNamed(SpecialItemData(), "org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData")
    initSpecialItemData(result)

