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
# package org.allbinary.business.user.commerce.inventory.item.option

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasicOptionItemData* = ref object of JObject

proc newBasicOptionItemData*(): BasicOptionItemData

var BasicOptionItemData_OPTION_ONE_TITLEValue: string
var BasicOptionItemData_OPTION_ONE_TITLESet = false
var BasicOptionItemData_OPTION_ONE_TITLEFailed = false
proc OPTION_ONE_TITLE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_TITLESet:
        BasicOptionItemData_OPTION_ONE_TITLESet = true
        try:
            BasicOptionItemData_OPTION_ONE_TITLEValue = "BASICOPTIONITEM_OPTION_ONE_TITLE"
        except JException:
            BasicOptionItemData_OPTION_ONE_TITLEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_TITLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_TITLEValue

var BasicOptionItemData_DEFAULT_OPTION_ITEMValue: string
var BasicOptionItemData_DEFAULT_OPTION_ITEMSet = false
var BasicOptionItemData_DEFAULT_OPTION_ITEMFailed = false
proc DEFAULT_OPTION_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_DEFAULT_OPTION_ITEMSet:
        BasicOptionItemData_DEFAULT_OPTION_ITEMSet = true
        try:
            BasicOptionItemData_DEFAULT_OPTION_ITEMValue = "BASICOPTIONITEM_DEFAULT_OPTION_ITEM"
        except JException:
            BasicOptionItemData_DEFAULT_OPTION_ITEMFailed = true
            raise
    elif BasicOptionItemData_DEFAULT_OPTION_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_DEFAULT_OPTION_ITEMValue

var BasicOptionItemData_DEFAULT_OPTION_VALUEValue: string
var BasicOptionItemData_DEFAULT_OPTION_VALUESet = false
var BasicOptionItemData_DEFAULT_OPTION_VALUEFailed = false
proc DEFAULT_OPTION_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_DEFAULT_OPTION_VALUESet:
        BasicOptionItemData_DEFAULT_OPTION_VALUESet = true
        try:
            BasicOptionItemData_DEFAULT_OPTION_VALUEValue = "BASICOPTIONITEM_DEFAULT_OPTION_VALUE"
        except JException:
            BasicOptionItemData_DEFAULT_OPTION_VALUEFailed = true
            raise
    elif BasicOptionItemData_DEFAULT_OPTION_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_DEFAULT_OPTION_VALUEValue

var BasicOptionItemData_OPTION_ONE_ONE_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_ONE_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_ONE_ITEMFailed = false
proc OPTION_ONE_ONE_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_ONE_ITEMSet:
        BasicOptionItemData_OPTION_ONE_ONE_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_ONE_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_ONE_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_ONE_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_ONE_ITEMValue

var BasicOptionItemData_OPTION_ONE_ONE_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_ONE_VALUESet = false
var BasicOptionItemData_OPTION_ONE_ONE_VALUEFailed = false
proc OPTION_ONE_ONE_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_ONE_VALUESet:
        BasicOptionItemData_OPTION_ONE_ONE_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_ONE_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_ONE_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_ONE_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_ONE_VALUEValue

var BasicOptionItemData_OPTION_ONE_TWO_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_TWO_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_TWO_ITEMFailed = false
proc OPTION_ONE_TWO_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_TWO_ITEMSet:
        BasicOptionItemData_OPTION_ONE_TWO_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_TWO_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_TWO_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_TWO_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_TWO_ITEMValue

var BasicOptionItemData_OPTION_ONE_TWO_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_TWO_VALUESet = false
var BasicOptionItemData_OPTION_ONE_TWO_VALUEFailed = false
proc OPTION_ONE_TWO_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_TWO_VALUESet:
        BasicOptionItemData_OPTION_ONE_TWO_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_TWO_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_TWO_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_TWO_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_TWO_VALUEValue

var BasicOptionItemData_OPTION_ONE_THREE_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_THREE_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_THREE_ITEMFailed = false
proc OPTION_ONE_THREE_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_THREE_ITEMSet:
        BasicOptionItemData_OPTION_ONE_THREE_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_THREE_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_THREE_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_THREE_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_THREE_ITEMValue

var BasicOptionItemData_OPTION_ONE_THREE_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_THREE_VALUESet = false
var BasicOptionItemData_OPTION_ONE_THREE_VALUEFailed = false
proc OPTION_ONE_THREE_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_THREE_VALUESet:
        BasicOptionItemData_OPTION_ONE_THREE_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_THREE_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_THREE_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_THREE_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_THREE_VALUEValue

var BasicOptionItemData_OPTION_ONE_FOUR_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_FOUR_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_FOUR_ITEMFailed = false
proc OPTION_ONE_FOUR_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_FOUR_ITEMSet:
        BasicOptionItemData_OPTION_ONE_FOUR_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_FOUR_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_FOUR_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_FOUR_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_FOUR_ITEMValue

var BasicOptionItemData_OPTION_ONE_FOUR_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_FOUR_VALUESet = false
var BasicOptionItemData_OPTION_ONE_FOUR_VALUEFailed = false
proc OPTION_ONE_FOUR_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_FOUR_VALUESet:
        BasicOptionItemData_OPTION_ONE_FOUR_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_FOUR_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_FOUR_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_FOUR_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_FOUR_VALUEValue

var BasicOptionItemData_OPTION_ONE_FIVE_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_FIVE_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_FIVE_ITEMFailed = false
proc OPTION_ONE_FIVE_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_FIVE_ITEMSet:
        BasicOptionItemData_OPTION_ONE_FIVE_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_FIVE_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_FIVE_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_FIVE_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_FIVE_ITEMValue

var BasicOptionItemData_OPTION_ONE_FIVE_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_FIVE_VALUESet = false
var BasicOptionItemData_OPTION_ONE_FIVE_VALUEFailed = false
proc OPTION_ONE_FIVE_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_FIVE_VALUESet:
        BasicOptionItemData_OPTION_ONE_FIVE_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_FIVE_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_FIVE_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_FIVE_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_FIVE_VALUEValue

var BasicOptionItemData_OPTION_ONE_SIX_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_SIX_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_SIX_ITEMFailed = false
proc OPTION_ONE_SIX_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_SIX_ITEMSet:
        BasicOptionItemData_OPTION_ONE_SIX_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_SIX_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_SIX_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_SIX_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_SIX_ITEMValue

var BasicOptionItemData_OPTION_ONE_SIX_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_SIX_VALUESet = false
var BasicOptionItemData_OPTION_ONE_SIX_VALUEFailed = false
proc OPTION_ONE_SIX_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_SIX_VALUESet:
        BasicOptionItemData_OPTION_ONE_SIX_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_SIX_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_SIX_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_SIX_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_SIX_VALUEValue

var BasicOptionItemData_OPTION_ONE_SEVEN_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_SEVEN_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_SEVEN_ITEMFailed = false
proc OPTION_ONE_SEVEN_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_SEVEN_ITEMSet:
        BasicOptionItemData_OPTION_ONE_SEVEN_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_SEVEN_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_SEVEN_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_SEVEN_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_SEVEN_ITEMValue

var BasicOptionItemData_OPTION_ONE_SEVEN_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_SEVEN_VALUESet = false
var BasicOptionItemData_OPTION_ONE_SEVEN_VALUEFailed = false
proc OPTION_ONE_SEVEN_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_SEVEN_VALUESet:
        BasicOptionItemData_OPTION_ONE_SEVEN_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_SEVEN_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_SEVEN_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_SEVEN_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_SEVEN_VALUEValue

var BasicOptionItemData_OPTION_ONE_EIGHT_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_EIGHT_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_EIGHT_ITEMFailed = false
proc OPTION_ONE_EIGHT_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_EIGHT_ITEMSet:
        BasicOptionItemData_OPTION_ONE_EIGHT_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_EIGHT_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_EIGHT_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_EIGHT_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_EIGHT_ITEMValue

var BasicOptionItemData_OPTION_ONE_EIGHT_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_EIGHT_VALUESet = false
var BasicOptionItemData_OPTION_ONE_EIGHT_VALUEFailed = false
proc OPTION_ONE_EIGHT_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_EIGHT_VALUESet:
        BasicOptionItemData_OPTION_ONE_EIGHT_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_EIGHT_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_EIGHT_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_EIGHT_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_EIGHT_VALUEValue

var BasicOptionItemData_OPTION_ONE_NINE_ITEMValue: string
var BasicOptionItemData_OPTION_ONE_NINE_ITEMSet = false
var BasicOptionItemData_OPTION_ONE_NINE_ITEMFailed = false
proc OPTION_ONE_NINE_ITEM*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_NINE_ITEMSet:
        BasicOptionItemData_OPTION_ONE_NINE_ITEMSet = true
        try:
            BasicOptionItemData_OPTION_ONE_NINE_ITEMValue = "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM"
        except JException:
            BasicOptionItemData_OPTION_ONE_NINE_ITEMFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_NINE_ITEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_NINE_ITEMValue

var BasicOptionItemData_OPTION_ONE_NINE_VALUEValue: string
var BasicOptionItemData_OPTION_ONE_NINE_VALUESet = false
var BasicOptionItemData_OPTION_ONE_NINE_VALUEFailed = false
proc OPTION_ONE_NINE_VALUE*(t: typedesc[BasicOptionItemData]): string =
    if not BasicOptionItemData_OPTION_ONE_NINE_VALUESet:
        BasicOptionItemData_OPTION_ONE_NINE_VALUESet = true
        try:
            BasicOptionItemData_OPTION_ONE_NINE_VALUEValue = "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE"
        except JException:
            BasicOptionItemData_OPTION_ONE_NINE_VALUEFailed = true
            raise
    elif BasicOptionItemData_OPTION_ONE_NINE_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemData")
    BasicOptionItemData_OPTION_ONE_NINE_VALUEValue



proc initBasicOptionItemData*(this: BasicOptionItemData) =
    discard

proc newBasicOptionItemData*(): BasicOptionItemData =
    result = jnewNamed(BasicOptionItemData(), "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData")
    initBasicOptionItemData(result)

