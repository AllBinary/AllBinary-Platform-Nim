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
var BasicGroupItemData_ITEM_ONEFailed = false
proc ITEM_ONE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_ONESet:
        BasicGroupItemData_ITEM_ONESet = true
        try:
            BasicGroupItemData_ITEM_ONEValue = "BASICGROUPITEM_ONE"
        except JException:
            BasicGroupItemData_ITEM_ONEFailed = true
            raise
    elif BasicGroupItemData_ITEM_ONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_ONEValue

var BasicGroupItemData_ITEM_TWOValue: string
var BasicGroupItemData_ITEM_TWOSet = false
var BasicGroupItemData_ITEM_TWOFailed = false
proc ITEM_TWO*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_TWOSet:
        BasicGroupItemData_ITEM_TWOSet = true
        try:
            BasicGroupItemData_ITEM_TWOValue = "BASICGROUPITEM_TWO"
        except JException:
            BasicGroupItemData_ITEM_TWOFailed = true
            raise
    elif BasicGroupItemData_ITEM_TWOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_TWOValue

var BasicGroupItemData_ITEM_THREEValue: string
var BasicGroupItemData_ITEM_THREESet = false
var BasicGroupItemData_ITEM_THREEFailed = false
proc ITEM_THREE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_THREESet:
        BasicGroupItemData_ITEM_THREESet = true
        try:
            BasicGroupItemData_ITEM_THREEValue = "BASICGROUPITEM_THREE"
        except JException:
            BasicGroupItemData_ITEM_THREEFailed = true
            raise
    elif BasicGroupItemData_ITEM_THREEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_THREEValue

var BasicGroupItemData_ITEM_FOURValue: string
var BasicGroupItemData_ITEM_FOURSet = false
var BasicGroupItemData_ITEM_FOURFailed = false
proc ITEM_FOUR*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_FOURSet:
        BasicGroupItemData_ITEM_FOURSet = true
        try:
            BasicGroupItemData_ITEM_FOURValue = "BASICGROUPITEM_FOUR"
        except JException:
            BasicGroupItemData_ITEM_FOURFailed = true
            raise
    elif BasicGroupItemData_ITEM_FOURFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_FOURValue

var BasicGroupItemData_ITEM_FIVEValue: string
var BasicGroupItemData_ITEM_FIVESet = false
var BasicGroupItemData_ITEM_FIVEFailed = false
proc ITEM_FIVE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_FIVESet:
        BasicGroupItemData_ITEM_FIVESet = true
        try:
            BasicGroupItemData_ITEM_FIVEValue = "BASICGROUPITEM_FIVE"
        except JException:
            BasicGroupItemData_ITEM_FIVEFailed = true
            raise
    elif BasicGroupItemData_ITEM_FIVEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_FIVEValue

var BasicGroupItemData_ITEM_SIXValue: string
var BasicGroupItemData_ITEM_SIXSet = false
var BasicGroupItemData_ITEM_SIXFailed = false
proc ITEM_SIX*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_SIXSet:
        BasicGroupItemData_ITEM_SIXSet = true
        try:
            BasicGroupItemData_ITEM_SIXValue = "BASICGROUPITEM_SIX"
        except JException:
            BasicGroupItemData_ITEM_SIXFailed = true
            raise
    elif BasicGroupItemData_ITEM_SIXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_SIXValue

var BasicGroupItemData_ITEM_SEVENValue: string
var BasicGroupItemData_ITEM_SEVENSet = false
var BasicGroupItemData_ITEM_SEVENFailed = false
proc ITEM_SEVEN*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_SEVENSet:
        BasicGroupItemData_ITEM_SEVENSet = true
        try:
            BasicGroupItemData_ITEM_SEVENValue = "BASICGROUPITEM_SEVEN"
        except JException:
            BasicGroupItemData_ITEM_SEVENFailed = true
            raise
    elif BasicGroupItemData_ITEM_SEVENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_SEVENValue

var BasicGroupItemData_ITEM_EIGHTValue: string
var BasicGroupItemData_ITEM_EIGHTSet = false
var BasicGroupItemData_ITEM_EIGHTFailed = false
proc ITEM_EIGHT*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_EIGHTSet:
        BasicGroupItemData_ITEM_EIGHTSet = true
        try:
            BasicGroupItemData_ITEM_EIGHTValue = "BASICGROUPITEM_EIGHT"
        except JException:
            BasicGroupItemData_ITEM_EIGHTFailed = true
            raise
    elif BasicGroupItemData_ITEM_EIGHTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_EIGHTValue

var BasicGroupItemData_ITEM_NINEValue: string
var BasicGroupItemData_ITEM_NINESet = false
var BasicGroupItemData_ITEM_NINEFailed = false
proc ITEM_NINE*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_NINESet:
        BasicGroupItemData_ITEM_NINESet = true
        try:
            BasicGroupItemData_ITEM_NINEValue = "BASICGROUPITEM_NINE"
        except JException:
            BasicGroupItemData_ITEM_NINEFailed = true
            raise
    elif BasicGroupItemData_ITEM_NINEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_NINEValue

var BasicGroupItemData_ITEM_TENValue: string
var BasicGroupItemData_ITEM_TENSet = false
var BasicGroupItemData_ITEM_TENFailed = false
proc ITEM_TEN*(t: typedesc[BasicGroupItemData]): string =
    if not BasicGroupItemData_ITEM_TENSet:
        BasicGroupItemData_ITEM_TENSet = true
        try:
            BasicGroupItemData_ITEM_TENValue = "BASICGROUPITEM_TEN"
        except JException:
            BasicGroupItemData_ITEM_TENFailed = true
            raise
    elif BasicGroupItemData_ITEM_TENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemData")
    BasicGroupItemData_ITEM_TENValue



proc initBasicGroupItemData*(this: BasicGroupItemData) =
    discard

proc newBasicGroupItemData*(): BasicGroupItemData =
    result = jnewNamed(BasicGroupItemData(), "org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData")
    initBasicGroupItemData(result)

