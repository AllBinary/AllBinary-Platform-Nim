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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ColorAtActionScriptConditionData* = ref object of JObject

proc newColorAtActionScriptConditionData*(): ColorAtActionScriptConditionData
proc initColorAtActionScriptConditionData*(this: ColorAtActionScriptConditionData)

var ColorAtActionScriptConditionData_NAMEValue: string
var ColorAtActionScriptConditionData_NAMESet = false
var ColorAtActionScriptConditionData_NAMEFailed = false
proc NAME*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_NAMESet:
        ColorAtActionScriptConditionData_NAMESet = true
        try:
            ColorAtActionScriptConditionData_NAMEValue = "COLOR_AT_ACTION_CONDITION_NAME"
        except JException:
            ColorAtActionScriptConditionData_NAMEFailed = true
            raise
    elif ColorAtActionScriptConditionData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_NAMEValue
proc `NAME=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_NAMESet = true
    ColorAtActionScriptConditionData_NAMEValue = value

var ColorAtActionScriptConditionData_LOCATION_XValue: string
var ColorAtActionScriptConditionData_LOCATION_XSet = false
var ColorAtActionScriptConditionData_LOCATION_XFailed = false
proc LOCATION_X*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_LOCATION_XSet:
        ColorAtActionScriptConditionData_LOCATION_XSet = true
        try:
            ColorAtActionScriptConditionData_LOCATION_XValue = "COLOR_AT_ACTION_CONDITION_LOCATION_X"
        except JException:
            ColorAtActionScriptConditionData_LOCATION_XFailed = true
            raise
    elif ColorAtActionScriptConditionData_LOCATION_XFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_LOCATION_XValue
proc `LOCATION_X=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_LOCATION_XSet = true
    ColorAtActionScriptConditionData_LOCATION_XValue = value

var ColorAtActionScriptConditionData_LOCATION_YValue: string
var ColorAtActionScriptConditionData_LOCATION_YSet = false
var ColorAtActionScriptConditionData_LOCATION_YFailed = false
proc LOCATION_Y*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_LOCATION_YSet:
        ColorAtActionScriptConditionData_LOCATION_YSet = true
        try:
            ColorAtActionScriptConditionData_LOCATION_YValue = "COLOR_AT_ACTION_CONDITION_LOCATION_Y"
        except JException:
            ColorAtActionScriptConditionData_LOCATION_YFailed = true
            raise
    elif ColorAtActionScriptConditionData_LOCATION_YFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_LOCATION_YValue
proc `LOCATION_Y=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_LOCATION_YSet = true
    ColorAtActionScriptConditionData_LOCATION_YValue = value

var ColorAtActionScriptConditionData_MIN_REDValue: string
var ColorAtActionScriptConditionData_MIN_REDSet = false
var ColorAtActionScriptConditionData_MIN_REDFailed = false
proc MIN_RED*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MIN_REDSet:
        ColorAtActionScriptConditionData_MIN_REDSet = true
        try:
            ColorAtActionScriptConditionData_MIN_REDValue = "COLOR_AT_ACTION_CONDITION_MIN_RED"
        except JException:
            ColorAtActionScriptConditionData_MIN_REDFailed = true
            raise
    elif ColorAtActionScriptConditionData_MIN_REDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MIN_REDValue
proc `MIN_RED=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MIN_REDSet = true
    ColorAtActionScriptConditionData_MIN_REDValue = value

var ColorAtActionScriptConditionData_MAX_REDValue: string
var ColorAtActionScriptConditionData_MAX_REDSet = false
var ColorAtActionScriptConditionData_MAX_REDFailed = false
proc MAX_RED*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MAX_REDSet:
        ColorAtActionScriptConditionData_MAX_REDSet = true
        try:
            ColorAtActionScriptConditionData_MAX_REDValue = "COLOR_AT_ACTION_CONDITION_MAX_RED"
        except JException:
            ColorAtActionScriptConditionData_MAX_REDFailed = true
            raise
    elif ColorAtActionScriptConditionData_MAX_REDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MAX_REDValue
proc `MAX_RED=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MAX_REDSet = true
    ColorAtActionScriptConditionData_MAX_REDValue = value

var ColorAtActionScriptConditionData_MIN_GREENValue: string
var ColorAtActionScriptConditionData_MIN_GREENSet = false
var ColorAtActionScriptConditionData_MIN_GREENFailed = false
proc MIN_GREEN*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MIN_GREENSet:
        ColorAtActionScriptConditionData_MIN_GREENSet = true
        try:
            ColorAtActionScriptConditionData_MIN_GREENValue = "COLOR_AT_ACTION_CONDITION_MIN_GREEN"
        except JException:
            ColorAtActionScriptConditionData_MIN_GREENFailed = true
            raise
    elif ColorAtActionScriptConditionData_MIN_GREENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MIN_GREENValue
proc `MIN_GREEN=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MIN_GREENSet = true
    ColorAtActionScriptConditionData_MIN_GREENValue = value

var ColorAtActionScriptConditionData_MAX_GREENValue: string
var ColorAtActionScriptConditionData_MAX_GREENSet = false
var ColorAtActionScriptConditionData_MAX_GREENFailed = false
proc MAX_GREEN*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MAX_GREENSet:
        ColorAtActionScriptConditionData_MAX_GREENSet = true
        try:
            ColorAtActionScriptConditionData_MAX_GREENValue = "COLOR_AT_ACTION_CONDITION_MAX_GREEN"
        except JException:
            ColorAtActionScriptConditionData_MAX_GREENFailed = true
            raise
    elif ColorAtActionScriptConditionData_MAX_GREENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MAX_GREENValue
proc `MAX_GREEN=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MAX_GREENSet = true
    ColorAtActionScriptConditionData_MAX_GREENValue = value

var ColorAtActionScriptConditionData_MIN_BLUEValue: string
var ColorAtActionScriptConditionData_MIN_BLUESet = false
var ColorAtActionScriptConditionData_MIN_BLUEFailed = false
proc MIN_BLUE*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MIN_BLUESet:
        ColorAtActionScriptConditionData_MIN_BLUESet = true
        try:
            ColorAtActionScriptConditionData_MIN_BLUEValue = "COLOR_AT_ACTION_CONDITION_MIN_BLUE"
        except JException:
            ColorAtActionScriptConditionData_MIN_BLUEFailed = true
            raise
    elif ColorAtActionScriptConditionData_MIN_BLUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MIN_BLUEValue
proc `MIN_BLUE=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MIN_BLUESet = true
    ColorAtActionScriptConditionData_MIN_BLUEValue = value

var ColorAtActionScriptConditionData_MAX_BLUEValue: string
var ColorAtActionScriptConditionData_MAX_BLUESet = false
var ColorAtActionScriptConditionData_MAX_BLUEFailed = false
proc MAX_BLUE*(t: typedesc[ColorAtActionScriptConditionData]): string =
    if not ColorAtActionScriptConditionData_MAX_BLUESet:
        ColorAtActionScriptConditionData_MAX_BLUESet = true
        try:
            ColorAtActionScriptConditionData_MAX_BLUEValue = "COLOR_AT_ACTION_CONDITION_MAX_BLUE"
        except JException:
            ColorAtActionScriptConditionData_MAX_BLUEFailed = true
            raise
    elif ColorAtActionScriptConditionData_MAX_BLUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorAtActionScriptConditionData")
    ColorAtActionScriptConditionData_MAX_BLUEValue
proc `MAX_BLUE=`*(t: typedesc[ColorAtActionScriptConditionData], value: string) =
    ColorAtActionScriptConditionData_MAX_BLUESet = true
    ColorAtActionScriptConditionData_MAX_BLUEValue = value



proc initColorAtActionScriptConditionData*(this: ColorAtActionScriptConditionData) =
        discard
        discard

proc newColorAtActionScriptConditionData*(): ColorAtActionScriptConditionData =
    result = jnewNamed(ColorAtActionScriptConditionData(), "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData")
    initColorAtActionScriptConditionData(result)

