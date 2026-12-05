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
# package org.allbinary.logic.control.contraints.display.browser

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DisplayInBrowserContraintsData* = ref object of JObject

proc newDisplayInBrowserContraintsData*(): DisplayInBrowserContraintsData
proc initDisplayInBrowserContraintsData*(this: DisplayInBrowserContraintsData)

var DisplayInBrowserContraintsData_NAMEValue: string
var DisplayInBrowserContraintsData_NAMESet = false
proc NAME*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_NAMESet:
        DisplayInBrowserContraintsData_NAMESet = true
        DisplayInBrowserContraintsData_NAMEValue = "DISPLAYBROWSERCONSTRAINTS_NAME"
    DisplayInBrowserContraintsData_NAMEValue

var DisplayInBrowserContraintsData_FRAMEABLEValue: string
var DisplayInBrowserContraintsData_FRAMEABLESet = false
proc FRAMEABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_FRAMEABLESet:
        DisplayInBrowserContraintsData_FRAMEABLESet = true
        DisplayInBrowserContraintsData_FRAMEABLEValue = "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
    DisplayInBrowserContraintsData_FRAMEABLEValue

var DisplayInBrowserContraintsData_MOUNTABLEValue: string
var DisplayInBrowserContraintsData_MOUNTABLESet = false
proc MOUNTABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_MOUNTABLESet:
        DisplayInBrowserContraintsData_MOUNTABLESet = true
        DisplayInBrowserContraintsData_MOUNTABLEValue = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
    DisplayInBrowserContraintsData_MOUNTABLEValue

var DisplayInBrowserContraintsData_QUICKFRAMEABLEValue: string
var DisplayInBrowserContraintsData_QUICKFRAMEABLESet = false
proc QUICKFRAMEABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_QUICKFRAMEABLESet:
        DisplayInBrowserContraintsData_QUICKFRAMEABLESet = true
        DisplayInBrowserContraintsData_QUICKFRAMEABLEValue = "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
    DisplayInBrowserContraintsData_QUICKFRAMEABLEValue

var DisplayInBrowserContraintsData_MOUNTABLELINKValue: string
var DisplayInBrowserContraintsData_MOUNTABLELINKSet = false
proc MOUNTABLELINK*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_MOUNTABLELINKSet:
        DisplayInBrowserContraintsData_MOUNTABLELINKSet = true
        DisplayInBrowserContraintsData_MOUNTABLELINKValue = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
    DisplayInBrowserContraintsData_MOUNTABLELINKValue



proc initDisplayInBrowserContraintsData*(this: DisplayInBrowserContraintsData) =
        discard
        discard

proc newDisplayInBrowserContraintsData*(): DisplayInBrowserContraintsData =
    result = DisplayInBrowserContraintsData()
    initDisplayInBrowserContraintsData(result)

