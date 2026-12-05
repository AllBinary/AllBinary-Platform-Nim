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
proc COLOR_MASK*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_COLOR_MASKSet:
        ColorLevel_COLOR_MASKSet = true
        ColorLevel_COLOR_MASKValue = 0x00FFFFFF
    ColorLevel_COLOR_MASKValue

var ColorLevel_MINValue: int32
var ColorLevel_MINSet = false
proc MIN*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_MINSet:
        ColorLevel_MINSet = true
        ColorLevel_MINValue = 0x44
    ColorLevel_MINValue

var ColorLevel_AVGValue: int32
var ColorLevel_AVGSet = false
proc AVG*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_AVGSet:
        ColorLevel_AVGSet = true
        ColorLevel_AVGValue = 0x77
    ColorLevel_AVGValue

var ColorLevel_LIGHTValue: int32
var ColorLevel_LIGHTSet = false
proc LIGHT*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_LIGHTSet:
        ColorLevel_LIGHTSet = true
        ColorLevel_LIGHTValue = 0xAA
    ColorLevel_LIGHTValue

var ColorLevel_HIGHValue: int32
var ColorLevel_HIGHSet = false
proc HIGH*(t: typedesc[ColorLevel]): int32 =
    if not ColorLevel_HIGHSet:
        ColorLevel_HIGHSet = true
        ColorLevel_HIGHValue = 0xEE
    ColorLevel_HIGHValue



proc initColorLevel*(this: ColorLevel) =
        discard
        discard

proc newColorLevel*(): ColorLevel =
    result = ColorLevel()
    initColorLevel(result)

