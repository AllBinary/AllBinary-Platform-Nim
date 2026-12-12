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
var DownloadItemData_NAMEFailed = false
proc NAME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_NAMESet:
        DownloadItemData_NAMESet = true
        try:
            DownloadItemData_NAMEValue = "DOWNLOADITEM_NAME"
        except JException:
            DownloadItemData_NAMEFailed = true
            raise
    elif DownloadItemData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_NAMEValue

var DownloadItemData_IDValue: string
var DownloadItemData_IDSet = false
var DownloadItemData_IDFailed = false
proc ID*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_IDSet:
        DownloadItemData_IDSet = true
        try:
            DownloadItemData_IDValue = "DOWNLOADITEM_ID"
        except JException:
            DownloadItemData_IDFailed = true
            raise
    elif DownloadItemData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_IDValue

var DownloadItemData_SYSTEMValue: string
var DownloadItemData_SYSTEMSet = false
var DownloadItemData_SYSTEMFailed = false
proc SYSTEM*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SYSTEMSet:
        DownloadItemData_SYSTEMSet = true
        try:
            DownloadItemData_SYSTEMValue = "DOWNLOADITEM_SYSTEM"
        except JException:
            DownloadItemData_SYSTEMFailed = true
            raise
    elif DownloadItemData_SYSTEMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_SYSTEMValue

var DownloadItemData_PLATFORMValue: string
var DownloadItemData_PLATFORMSet = false
var DownloadItemData_PLATFORMFailed = false
proc PLATFORM*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_PLATFORMSet:
        DownloadItemData_PLATFORMSet = true
        try:
            DownloadItemData_PLATFORMValue = "DOWNLOADITEM_PLATFORM"
        except JException:
            DownloadItemData_PLATFORMFailed = true
            raise
    elif DownloadItemData_PLATFORMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_PLATFORMValue

var DownloadItemData_SPECIAL_NAMEValue: string
var DownloadItemData_SPECIAL_NAMESet = false
var DownloadItemData_SPECIAL_NAMEFailed = false
proc SPECIAL_NAME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SPECIAL_NAMESet:
        DownloadItemData_SPECIAL_NAMESet = true
        try:
            DownloadItemData_SPECIAL_NAMEValue = "DOWNLOADITEM_SPECIAL_NAME"
        except JException:
            DownloadItemData_SPECIAL_NAMEFailed = true
            raise
    elif DownloadItemData_SPECIAL_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_SPECIAL_NAMEValue

var DownloadItemData_VERSIONValue: string
var DownloadItemData_VERSIONSet = false
var DownloadItemData_VERSIONFailed = false
proc VERSION*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VERSIONSet:
        DownloadItemData_VERSIONSet = true
        try:
            DownloadItemData_VERSIONValue = "DOWNLOADITEM_VERSION"
        except JException:
            DownloadItemData_VERSIONFailed = true
            raise
    elif DownloadItemData_VERSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VERSIONValue

var DownloadItemData_CHANGESValue: string
var DownloadItemData_CHANGESSet = false
var DownloadItemData_CHANGESFailed = false
proc CHANGES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_CHANGESSet:
        DownloadItemData_CHANGESSet = true
        try:
            DownloadItemData_CHANGESValue = "DOWNLOADITEM_CHANGES"
        except JException:
            DownloadItemData_CHANGESFailed = true
            raise
    elif DownloadItemData_CHANGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_CHANGESValue

var DownloadItemData_LICENSE_FILEValue: string
var DownloadItemData_LICENSE_FILESet = false
var DownloadItemData_LICENSE_FILEFailed = false
proc LICENSE_FILE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_LICENSE_FILESet:
        DownloadItemData_LICENSE_FILESet = true
        try:
            DownloadItemData_LICENSE_FILEValue = "DOWNLOADITEM_LICENSE_FILE"
        except JException:
            DownloadItemData_LICENSE_FILEFailed = true
            raise
    elif DownloadItemData_LICENSE_FILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_LICENSE_FILEValue

var DownloadItemData_FILEValue: string
var DownloadItemData_FILESet = false
var DownloadItemData_FILEFailed = false
proc FILE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_FILESet:
        DownloadItemData_FILESet = true
        try:
            DownloadItemData_FILEValue = "DOWNLOADITEM_FILE"
        except JException:
            DownloadItemData_FILEFailed = true
            raise
    elif DownloadItemData_FILEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_FILEValue

var DownloadItemData_EXTRA_FILESValue: string
var DownloadItemData_EXTRA_FILESSet = false
var DownloadItemData_EXTRA_FILESFailed = false
proc EXTRA_FILES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_EXTRA_FILESSet:
        DownloadItemData_EXTRA_FILESSet = true
        try:
            DownloadItemData_EXTRA_FILESValue = "DOWNLOADITEM_EXTRA_FILES"
        except JException:
            DownloadItemData_EXTRA_FILESFailed = true
            raise
    elif DownloadItemData_EXTRA_FILESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_EXTRA_FILESValue

var DownloadItemData_SIZEValue: string
var DownloadItemData_SIZESet = false
var DownloadItemData_SIZEFailed = false
proc SIZE*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_SIZESet:
        DownloadItemData_SIZESet = true
        try:
            DownloadItemData_SIZEValue = "DOWNLOADITEM_SIZE"
        except JException:
            DownloadItemData_SIZEFailed = true
            raise
    elif DownloadItemData_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_SIZEValue

var DownloadItemData_VALID_TIMEValue: string
var DownloadItemData_VALID_TIMESet = false
var DownloadItemData_VALID_TIMEFailed = false
proc VALID_TIME*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIMESet:
        DownloadItemData_VALID_TIMESet = true
        try:
            DownloadItemData_VALID_TIMEValue = "DOWNLOADITEM_VALID_TIME"
        except JException:
            DownloadItemData_VALID_TIMEFailed = true
            raise
    elif DownloadItemData_VALID_TIMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIMEValue

var DownloadItemData_VALID_TIME_YEARSValue: string
var DownloadItemData_VALID_TIME_YEARSSet = false
var DownloadItemData_VALID_TIME_YEARSFailed = false
proc VALID_TIME_YEARS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_YEARSSet:
        DownloadItemData_VALID_TIME_YEARSSet = true
        try:
            DownloadItemData_VALID_TIME_YEARSValue = "DOWNLOADITEM_VALID_TIME_YEAR"
        except JException:
            DownloadItemData_VALID_TIME_YEARSFailed = true
            raise
    elif DownloadItemData_VALID_TIME_YEARSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_YEARSValue

var DownloadItemData_VALID_TIME_MONTHSValue: string
var DownloadItemData_VALID_TIME_MONTHSSet = false
var DownloadItemData_VALID_TIME_MONTHSFailed = false
proc VALID_TIME_MONTHS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_MONTHSSet:
        DownloadItemData_VALID_TIME_MONTHSSet = true
        try:
            DownloadItemData_VALID_TIME_MONTHSValue = "DOWNLOADITEM_VALID_TIME_MONTH"
        except JException:
            DownloadItemData_VALID_TIME_MONTHSFailed = true
            raise
    elif DownloadItemData_VALID_TIME_MONTHSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_MONTHSValue

var DownloadItemData_VALID_TIME_DAYSValue: string
var DownloadItemData_VALID_TIME_DAYSSet = false
var DownloadItemData_VALID_TIME_DAYSFailed = false
proc VALID_TIME_DAYS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_DAYSSet:
        DownloadItemData_VALID_TIME_DAYSSet = true
        try:
            DownloadItemData_VALID_TIME_DAYSValue = "DOWNLOADITEM_VALID_TIME_DAY"
        except JException:
            DownloadItemData_VALID_TIME_DAYSFailed = true
            raise
    elif DownloadItemData_VALID_TIME_DAYSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_DAYSValue

var DownloadItemData_VALID_TIME_HOURSValue: string
var DownloadItemData_VALID_TIME_HOURSSet = false
var DownloadItemData_VALID_TIME_HOURSFailed = false
proc VALID_TIME_HOURS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_HOURSSet:
        DownloadItemData_VALID_TIME_HOURSSet = true
        try:
            DownloadItemData_VALID_TIME_HOURSValue = "DOWNLOADITEM_VALID_TIME_HOUR"
        except JException:
            DownloadItemData_VALID_TIME_HOURSFailed = true
            raise
    elif DownloadItemData_VALID_TIME_HOURSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_HOURSValue

var DownloadItemData_VALID_TIME_MINUTESValue: string
var DownloadItemData_VALID_TIME_MINUTESSet = false
var DownloadItemData_VALID_TIME_MINUTESFailed = false
proc VALID_TIME_MINUTES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_MINUTESSet:
        DownloadItemData_VALID_TIME_MINUTESSet = true
        try:
            DownloadItemData_VALID_TIME_MINUTESValue = "DOWNLOADITEM_VALID_TIME_MINUTES"
        except JException:
            DownloadItemData_VALID_TIME_MINUTESFailed = true
            raise
    elif DownloadItemData_VALID_TIME_MINUTESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_MINUTESValue

var DownloadItemData_VALID_TIME_SECONDSValue: string
var DownloadItemData_VALID_TIME_SECONDSSet = false
var DownloadItemData_VALID_TIME_SECONDSFailed = false
proc VALID_TIME_SECONDS*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_VALID_TIME_SECONDSSet:
        DownloadItemData_VALID_TIME_SECONDSSet = true
        try:
            DownloadItemData_VALID_TIME_SECONDSValue = "DOWNLOADITEM_VALID_TIME_SECONDS"
        except JException:
            DownloadItemData_VALID_TIME_SECONDSFailed = true
            raise
    elif DownloadItemData_VALID_TIME_SECONDSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_VALID_TIME_SECONDSValue

var DownloadItemData_RETRIESValue: string
var DownloadItemData_RETRIESSet = false
var DownloadItemData_RETRIESFailed = false
proc RETRIES*(t: typedesc[DownloadItemData]): string =
    if not DownloadItemData_RETRIESSet:
        DownloadItemData_RETRIESSet = true
        try:
            DownloadItemData_RETRIESValue = "DOWNLOADITEM_RETRIES"
        except JException:
            DownloadItemData_RETRIESFailed = true
            raise
    elif DownloadItemData_RETRIESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadItemData")
    DownloadItemData_RETRIESValue



proc initDownloadItemData*(this: DownloadItemData) =
    discard

proc newDownloadItemData*(): DownloadItemData =
    result = jnewNamed(DownloadItemData(), "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData")
    initDownloadItemData(result)

