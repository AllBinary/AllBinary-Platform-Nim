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
# package org.allbinary.business.user.commerce.inventory.item.download

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DownloadItemData* = ref object of JObject

proc newDownloadItemData*(): DownloadItemData

var DownloadItemData_NAMEValue: string
var DownloadItemData_NAMESet = false
proc NAME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_NAMESet:
        DownloadItemData_NAMESet = true
        DownloadItemData_NAMEValue = "DOWNLOADITEM_NAME"
    DownloadItemData_NAMEValue

var DownloadItemData_IDValue: string
var DownloadItemData_IDSet = false
proc ID*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_IDSet:
        DownloadItemData_IDSet = true
        DownloadItemData_IDValue = "DOWNLOADITEM_ID"
    DownloadItemData_IDValue

var DownloadItemData_SYSTEMValue: string
var DownloadItemData_SYSTEMSet = false
proc SYSTEM*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SYSTEMSet:
        DownloadItemData_SYSTEMSet = true
        DownloadItemData_SYSTEMValue = "DOWNLOADITEM_SYSTEM"
    DownloadItemData_SYSTEMValue

var DownloadItemData_PLATFORMValue: string
var DownloadItemData_PLATFORMSet = false
proc PLATFORM*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_PLATFORMSet:
        DownloadItemData_PLATFORMSet = true
        DownloadItemData_PLATFORMValue = "DOWNLOADITEM_PLATFORM"
    DownloadItemData_PLATFORMValue

var DownloadItemData_SPECIAL_NAMEValue: string
var DownloadItemData_SPECIAL_NAMESet = false
proc SPECIAL_NAME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SPECIAL_NAMESet:
        DownloadItemData_SPECIAL_NAMESet = true
        DownloadItemData_SPECIAL_NAMEValue = "DOWNLOADITEM_SPECIAL_NAME"
    DownloadItemData_SPECIAL_NAMEValue

var DownloadItemData_VERSIONValue: string
var DownloadItemData_VERSIONSet = false
proc VERSION*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VERSIONSet:
        DownloadItemData_VERSIONSet = true
        DownloadItemData_VERSIONValue = "DOWNLOADITEM_VERSION"
    DownloadItemData_VERSIONValue

var DownloadItemData_CHANGESValue: string
var DownloadItemData_CHANGESSet = false
proc CHANGES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_CHANGESSet:
        DownloadItemData_CHANGESSet = true
        DownloadItemData_CHANGESValue = "DOWNLOADITEM_CHANGES"
    DownloadItemData_CHANGESValue

var DownloadItemData_LICENSE_FILEValue: string
var DownloadItemData_LICENSE_FILESet = false
proc LICENSE_FILE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_LICENSE_FILESet:
        DownloadItemData_LICENSE_FILESet = true
        DownloadItemData_LICENSE_FILEValue = "DOWNLOADITEM_LICENSE_FILE"
    DownloadItemData_LICENSE_FILEValue

var DownloadItemData_FILEValue: string
var DownloadItemData_FILESet = false
proc FILE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_FILESet:
        DownloadItemData_FILESet = true
        DownloadItemData_FILEValue = "DOWNLOADITEM_FILE"
    DownloadItemData_FILEValue

var DownloadItemData_EXTRA_FILESValue: string
var DownloadItemData_EXTRA_FILESSet = false
proc EXTRA_FILES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_EXTRA_FILESSet:
        DownloadItemData_EXTRA_FILESSet = true
        DownloadItemData_EXTRA_FILESValue = "DOWNLOADITEM_EXTRA_FILES"
    DownloadItemData_EXTRA_FILESValue

var DownloadItemData_SIZEValue: string
var DownloadItemData_SIZESet = false
proc SIZE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SIZESet:
        DownloadItemData_SIZESet = true
        DownloadItemData_SIZEValue = "DOWNLOADITEM_SIZE"
    DownloadItemData_SIZEValue

var DownloadItemData_VALID_TIMEValue: string
var DownloadItemData_VALID_TIMESet = false
proc VALID_TIME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIMESet:
        DownloadItemData_VALID_TIMESet = true
        DownloadItemData_VALID_TIMEValue = "DOWNLOADITEM_VALID_TIME"
    DownloadItemData_VALID_TIMEValue

var DownloadItemData_VALID_TIME_YEARSValue: string
var DownloadItemData_VALID_TIME_YEARSSet = false
proc VALID_TIME_YEARS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_YEARSSet:
        DownloadItemData_VALID_TIME_YEARSSet = true
        DownloadItemData_VALID_TIME_YEARSValue = "DOWNLOADITEM_VALID_TIME_YEAR"
    DownloadItemData_VALID_TIME_YEARSValue

var DownloadItemData_VALID_TIME_MONTHSValue: string
var DownloadItemData_VALID_TIME_MONTHSSet = false
proc VALID_TIME_MONTHS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_MONTHSSet:
        DownloadItemData_VALID_TIME_MONTHSSet = true
        DownloadItemData_VALID_TIME_MONTHSValue = "DOWNLOADITEM_VALID_TIME_MONTH"
    DownloadItemData_VALID_TIME_MONTHSValue

var DownloadItemData_VALID_TIME_DAYSValue: string
var DownloadItemData_VALID_TIME_DAYSSet = false
proc VALID_TIME_DAYS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_DAYSSet:
        DownloadItemData_VALID_TIME_DAYSSet = true
        DownloadItemData_VALID_TIME_DAYSValue = "DOWNLOADITEM_VALID_TIME_DAY"
    DownloadItemData_VALID_TIME_DAYSValue

var DownloadItemData_VALID_TIME_HOURSValue: string
var DownloadItemData_VALID_TIME_HOURSSet = false
proc VALID_TIME_HOURS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_HOURSSet:
        DownloadItemData_VALID_TIME_HOURSSet = true
        DownloadItemData_VALID_TIME_HOURSValue = "DOWNLOADITEM_VALID_TIME_HOUR"
    DownloadItemData_VALID_TIME_HOURSValue

var DownloadItemData_VALID_TIME_MINUTESValue: string
var DownloadItemData_VALID_TIME_MINUTESSet = false
proc VALID_TIME_MINUTES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_MINUTESSet:
        DownloadItemData_VALID_TIME_MINUTESSet = true
        DownloadItemData_VALID_TIME_MINUTESValue = "DOWNLOADITEM_VALID_TIME_MINUTES"
    DownloadItemData_VALID_TIME_MINUTESValue

var DownloadItemData_VALID_TIME_SECONDSValue: string
var DownloadItemData_VALID_TIME_SECONDSSet = false
proc VALID_TIME_SECONDS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_SECONDSSet:
        DownloadItemData_VALID_TIME_SECONDSSet = true
        DownloadItemData_VALID_TIME_SECONDSValue = "DOWNLOADITEM_VALID_TIME_SECONDS"
    DownloadItemData_VALID_TIME_SECONDSValue

var DownloadItemData_RETRIESValue: string
var DownloadItemData_RETRIESSet = false
proc RETRIES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_RETRIESSet:
        DownloadItemData_RETRIESSet = true
        DownloadItemData_RETRIESValue = "DOWNLOADITEM_RETRIES"
    DownloadItemData_RETRIESValue



proc initDownloadItemData*(this: DownloadItemData) =
    discard

proc newDownloadItemData*(): DownloadItemData =
    result = DownloadItemData()
    initDownloadItemData(result)

