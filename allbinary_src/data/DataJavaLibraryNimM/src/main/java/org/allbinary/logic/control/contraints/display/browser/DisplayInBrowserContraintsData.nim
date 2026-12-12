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
var DisplayInBrowserContraintsData_NAMEFailed = false
proc NAME*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_NAMESet:
        DisplayInBrowserContraintsData_NAMESet = true
        try:
            DisplayInBrowserContraintsData_NAMEValue = "DISPLAYBROWSERCONSTRAINTS_NAME"
        except JException:
            DisplayInBrowserContraintsData_NAMEFailed = true
            raise
    elif DisplayInBrowserContraintsData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayInBrowserContraintsData")
    DisplayInBrowserContraintsData_NAMEValue

var DisplayInBrowserContraintsData_FRAMEABLEValue: string
var DisplayInBrowserContraintsData_FRAMEABLESet = false
var DisplayInBrowserContraintsData_FRAMEABLEFailed = false
proc FRAMEABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_FRAMEABLESet:
        DisplayInBrowserContraintsData_FRAMEABLESet = true
        try:
            DisplayInBrowserContraintsData_FRAMEABLEValue = "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"
        except JException:
            DisplayInBrowserContraintsData_FRAMEABLEFailed = true
            raise
    elif DisplayInBrowserContraintsData_FRAMEABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayInBrowserContraintsData")
    DisplayInBrowserContraintsData_FRAMEABLEValue

var DisplayInBrowserContraintsData_MOUNTABLEValue: string
var DisplayInBrowserContraintsData_MOUNTABLESet = false
var DisplayInBrowserContraintsData_MOUNTABLEFailed = false
proc MOUNTABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_MOUNTABLESet:
        DisplayInBrowserContraintsData_MOUNTABLESet = true
        try:
            DisplayInBrowserContraintsData_MOUNTABLEValue = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"
        except JException:
            DisplayInBrowserContraintsData_MOUNTABLEFailed = true
            raise
    elif DisplayInBrowserContraintsData_MOUNTABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayInBrowserContraintsData")
    DisplayInBrowserContraintsData_MOUNTABLEValue

var DisplayInBrowserContraintsData_QUICKFRAMEABLEValue: string
var DisplayInBrowserContraintsData_QUICKFRAMEABLESet = false
var DisplayInBrowserContraintsData_QUICKFRAMEABLEFailed = false
proc QUICKFRAMEABLE*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_QUICKFRAMEABLESet:
        DisplayInBrowserContraintsData_QUICKFRAMEABLESet = true
        try:
            DisplayInBrowserContraintsData_QUICKFRAMEABLEValue = "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"
        except JException:
            DisplayInBrowserContraintsData_QUICKFRAMEABLEFailed = true
            raise
    elif DisplayInBrowserContraintsData_QUICKFRAMEABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayInBrowserContraintsData")
    DisplayInBrowserContraintsData_QUICKFRAMEABLEValue

var DisplayInBrowserContraintsData_MOUNTABLELINKValue: string
var DisplayInBrowserContraintsData_MOUNTABLELINKSet = false
var DisplayInBrowserContraintsData_MOUNTABLELINKFailed = false
proc MOUNTABLELINK*(t: typedesc[DisplayInBrowserContraintsData]): string =
    if not DisplayInBrowserContraintsData_MOUNTABLELINKSet:
        DisplayInBrowserContraintsData_MOUNTABLELINKSet = true
        try:
            DisplayInBrowserContraintsData_MOUNTABLELINKValue = "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK"
        except JException:
            DisplayInBrowserContraintsData_MOUNTABLELINKFailed = true
            raise
    elif DisplayInBrowserContraintsData_MOUNTABLELINKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayInBrowserContraintsData")
    DisplayInBrowserContraintsData_MOUNTABLELINKValue



proc initDisplayInBrowserContraintsData*(this: DisplayInBrowserContraintsData) =
        discard
        discard

proc newDisplayInBrowserContraintsData*(): DisplayInBrowserContraintsData =
    result = jnewNamed(DisplayInBrowserContraintsData(), "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsData")
    initDisplayInBrowserContraintsData(result)

