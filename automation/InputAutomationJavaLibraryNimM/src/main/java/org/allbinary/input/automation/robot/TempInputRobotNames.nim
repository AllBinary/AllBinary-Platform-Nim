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
# package org.allbinary.input.automation.robot

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TempInputRobotNames* = ref object of JObject

proc newTempInputRobotNames*(): TempInputRobotNames
proc initTempInputRobotNames*(this: TempInputRobotNames)

var TempInputRobotNames_LOW_NAMEValue: string
var TempInputRobotNames_LOW_NAMESet = false
proc LOW_NAME*(t: typedesc[TempInputRobotNames]): string =
    if not TempInputRobotNames_LOW_NAMESet:
        TempInputRobotNames_LOW_NAMESet = true
        TempInputRobotNames_LOW_NAMEValue = "Low Level"
    TempInputRobotNames_LOW_NAMEValue

var TempInputRobotNames_SYS_NAMEValue: string
var TempInputRobotNames_SYS_NAMESet = false
proc SYS_NAME*(t: typedesc[TempInputRobotNames]): string =
    if not TempInputRobotNames_SYS_NAMESet:
        TempInputRobotNames_SYS_NAMESet = true
        TempInputRobotNames_SYS_NAMEValue = "System Drivers"
    TempInputRobotNames_SYS_NAMEValue

var TempInputRobotNames_DX_NAMEValue: string
var TempInputRobotNames_DX_NAMESet = false
proc DX_NAME*(t: typedesc[TempInputRobotNames]): string =
    if not TempInputRobotNames_DX_NAMESet:
        TempInputRobotNames_DX_NAMESet = true
        TempInputRobotNames_DX_NAMEValue = "DirectX"
    TempInputRobotNames_DX_NAMEValue



proc initTempInputRobotNames*(this: TempInputRobotNames) =
        discard
        discard

proc newTempInputRobotNames*(): TempInputRobotNames =
    result = TempInputRobotNames()
    initTempInputRobotNames(result)

