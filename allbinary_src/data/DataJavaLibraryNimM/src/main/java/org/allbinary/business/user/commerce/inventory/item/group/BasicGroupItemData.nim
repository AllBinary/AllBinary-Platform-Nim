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
# package org.allbinary.business.user.commerce.inventory.item.group

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasicGroupItemData* = ref object of JObject

proc newBasicGroupItemData*(): BasicGroupItemData

var BasicGroupItemData_ITEM_ONEValue: string
var BasicGroupItemData_ITEM_ONESet = false
proc ITEM_ONE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_ONESet:
        BasicGroupItemData_ITEM_ONESet = true
        BasicGroupItemData_ITEM_ONEValue = "BASICGROUPITEM_ONE"
    BasicGroupItemData_ITEM_ONEValue

var BasicGroupItemData_ITEM_TWOValue: string
var BasicGroupItemData_ITEM_TWOSet = false
proc ITEM_TWO*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_TWOSet:
        BasicGroupItemData_ITEM_TWOSet = true
        BasicGroupItemData_ITEM_TWOValue = "BASICGROUPITEM_TWO"
    BasicGroupItemData_ITEM_TWOValue

var BasicGroupItemData_ITEM_THREEValue: string
var BasicGroupItemData_ITEM_THREESet = false
proc ITEM_THREE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_THREESet:
        BasicGroupItemData_ITEM_THREESet = true
        BasicGroupItemData_ITEM_THREEValue = "BASICGROUPITEM_THREE"
    BasicGroupItemData_ITEM_THREEValue

var BasicGroupItemData_ITEM_FOURValue: string
var BasicGroupItemData_ITEM_FOURSet = false
proc ITEM_FOUR*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_FOURSet:
        BasicGroupItemData_ITEM_FOURSet = true
        BasicGroupItemData_ITEM_FOURValue = "BASICGROUPITEM_FOUR"
    BasicGroupItemData_ITEM_FOURValue

var BasicGroupItemData_ITEM_FIVEValue: string
var BasicGroupItemData_ITEM_FIVESet = false
proc ITEM_FIVE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_FIVESet:
        BasicGroupItemData_ITEM_FIVESet = true
        BasicGroupItemData_ITEM_FIVEValue = "BASICGROUPITEM_FIVE"
    BasicGroupItemData_ITEM_FIVEValue

var BasicGroupItemData_ITEM_SIXValue: string
var BasicGroupItemData_ITEM_SIXSet = false
proc ITEM_SIX*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_SIXSet:
        BasicGroupItemData_ITEM_SIXSet = true
        BasicGroupItemData_ITEM_SIXValue = "BASICGROUPITEM_SIX"
    BasicGroupItemData_ITEM_SIXValue

var BasicGroupItemData_ITEM_SEVENValue: string
var BasicGroupItemData_ITEM_SEVENSet = false
proc ITEM_SEVEN*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_SEVENSet:
        BasicGroupItemData_ITEM_SEVENSet = true
        BasicGroupItemData_ITEM_SEVENValue = "BASICGROUPITEM_SEVEN"
    BasicGroupItemData_ITEM_SEVENValue

var BasicGroupItemData_ITEM_EIGHTValue: string
var BasicGroupItemData_ITEM_EIGHTSet = false
proc ITEM_EIGHT*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_EIGHTSet:
        BasicGroupItemData_ITEM_EIGHTSet = true
        BasicGroupItemData_ITEM_EIGHTValue = "BASICGROUPITEM_EIGHT"
    BasicGroupItemData_ITEM_EIGHTValue

var BasicGroupItemData_ITEM_NINEValue: string
var BasicGroupItemData_ITEM_NINESet = false
proc ITEM_NINE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_NINESet:
        BasicGroupItemData_ITEM_NINESet = true
        BasicGroupItemData_ITEM_NINEValue = "BASICGROUPITEM_NINE"
    BasicGroupItemData_ITEM_NINEValue

var BasicGroupItemData_ITEM_TENValue: string
var BasicGroupItemData_ITEM_TENSet = false
proc ITEM_TEN*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_TENSet:
        BasicGroupItemData_ITEM_TENSet = true
        BasicGroupItemData_ITEM_TENValue = "BASICGROUPITEM_TEN"
    BasicGroupItemData_ITEM_TENValue



proc initBasicGroupItemData*(this: BasicGroupItemData) =
    discard

proc newBasicGroupItemData*(): BasicGroupItemData =
    result = BasicGroupItemData()
    initBasicGroupItemData(result)

