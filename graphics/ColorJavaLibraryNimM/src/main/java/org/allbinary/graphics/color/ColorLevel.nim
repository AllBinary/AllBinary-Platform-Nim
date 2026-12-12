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
# package org.allbinary.graphics.color

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ColorLevel* = ref object of JObject

proc newColorLevel*(): ColorLevel
proc initColorLevel*(this: ColorLevel)

var ColorLevel_COLOR_MASKValue: int32
var ColorLevel_COLOR_MASKSet = false
var ColorLevel_COLOR_MASKFailed = false
proc COLOR_MASK*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_COLOR_MASKSet:
        ColorLevel_COLOR_MASKSet = true
        try:
            ColorLevel_COLOR_MASKValue = 0x00FFFFFF
        except JException:
            ColorLevel_COLOR_MASKFailed = true
            raise
    elif ColorLevel_COLOR_MASKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorLevel")
    ColorLevel_COLOR_MASKValue

var ColorLevel_MINValue: int32
var ColorLevel_MINSet = false
var ColorLevel_MINFailed = false
proc MIN*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_MINSet:
        ColorLevel_MINSet = true
        try:
            ColorLevel_MINValue = 0x44
        except JException:
            ColorLevel_MINFailed = true
            raise
    elif ColorLevel_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorLevel")
    ColorLevel_MINValue

var ColorLevel_AVGValue: int32
var ColorLevel_AVGSet = false
var ColorLevel_AVGFailed = false
proc AVG*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_AVGSet:
        ColorLevel_AVGSet = true
        try:
            ColorLevel_AVGValue = 0x77
        except JException:
            ColorLevel_AVGFailed = true
            raise
    elif ColorLevel_AVGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorLevel")
    ColorLevel_AVGValue

var ColorLevel_LIGHTValue: int32
var ColorLevel_LIGHTSet = false
var ColorLevel_LIGHTFailed = false
proc LIGHT*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_LIGHTSet:
        ColorLevel_LIGHTSet = true
        try:
            ColorLevel_LIGHTValue = 0xAA
        except JException:
            ColorLevel_LIGHTFailed = true
            raise
    elif ColorLevel_LIGHTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorLevel")
    ColorLevel_LIGHTValue

var ColorLevel_HIGHValue: int32
var ColorLevel_HIGHSet = false
var ColorLevel_HIGHFailed = false
proc HIGH*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_HIGHSet:
        ColorLevel_HIGHSet = true
        try:
            ColorLevel_HIGHValue = 0xEE
        except JException:
            ColorLevel_HIGHFailed = true
            raise
    elif ColorLevel_HIGHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ColorLevel")
    ColorLevel_HIGHValue



proc initColorLevel*(this: ColorLevel) =
        discard
        discard

proc newColorLevel*(): ColorLevel =
    result = jnewNamed(ColorLevel(), "org.allbinary.graphics.color.ColorLevel")
    initColorLevel(result)

