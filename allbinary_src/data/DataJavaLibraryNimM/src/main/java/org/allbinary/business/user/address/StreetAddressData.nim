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
# package org.allbinary.business.user.address

{.warning[UnusedImport]: off.}
import allbinary_java

type
    StreetAddressData* = ref object of JObject

proc newStreetAddressData*(): StreetAddressData
proc initStreetAddressData*(this: StreetAddressData)

var StreetAddressData_MAXValue: int32
var StreetAddressData_MAXSet = false
var StreetAddressData_MAXFailed = false
proc MAX*(t: typedesc[StreetAddressData]): int32 =
    if not StreetAddressData_MAXSet:
        StreetAddressData_MAXSet = true
        try:
            StreetAddressData_MAXValue = 255
        except JException:
            StreetAddressData_MAXFailed = true
            raise
    elif StreetAddressData_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_MAXValue

var StreetAddressData_MINValue: int32
var StreetAddressData_MINSet = false
var StreetAddressData_MINFailed = false
proc MIN*(t: typedesc[StreetAddressData]): int32 =
    if not StreetAddressData_MINSet:
        StreetAddressData_MINSet = true
        try:
            StreetAddressData_MINValue = 0
        except JException:
            StreetAddressData_MINFailed = true
            raise
    elif StreetAddressData_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_MINValue

var StreetAddressData_FORMValue: string
var StreetAddressData_FORMSet = false
var StreetAddressData_FORMFailed = false
proc FORM*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_FORMSet:
        StreetAddressData_FORMSet = true
        try:
            StreetAddressData_FORMValue = "FORM"
        except JException:
            StreetAddressData_FORMFailed = true
            raise
    elif StreetAddressData_FORMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_FORMValue

var StreetAddressData_STATESValue: string
var StreetAddressData_STATESSet = false
var StreetAddressData_STATESFailed = false
proc STATES*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STATESSet:
        StreetAddressData_STATESSet = true
        try:
            StreetAddressData_STATESValue = "STATES"
        except JException:
            StreetAddressData_STATESFailed = true
            raise
    elif StreetAddressData_STATESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_STATESValue

var StreetAddressData_NUMBEROFADDRESSESValue: string
var StreetAddressData_NUMBEROFADDRESSESSet = false
var StreetAddressData_NUMBEROFADDRESSESFailed = false
proc NUMBEROFADDRESSES*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_NUMBEROFADDRESSESSet:
        StreetAddressData_NUMBEROFADDRESSESSet = true
        try:
            StreetAddressData_NUMBEROFADDRESSESValue = "STREETADDRESS_NUMBEROFADDRESSES"
        except JException:
            StreetAddressData_NUMBEROFADDRESSESFailed = true
            raise
    elif StreetAddressData_NUMBEROFADDRESSESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_NUMBEROFADDRESSESValue

var StreetAddressData_IDValue: string
var StreetAddressData_IDSet = false
var StreetAddressData_IDFailed = false
proc ID*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_IDSet:
        StreetAddressData_IDSet = true
        try:
            StreetAddressData_IDValue = "STREETADDRESS_ID"
        except JException:
            StreetAddressData_IDFailed = true
            raise
    elif StreetAddressData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_IDValue

var StreetAddressData_DEFAULTValue: string
var StreetAddressData_DEFAULTSet = false
var StreetAddressData_DEFAULTFailed = false
proc DEFAULT*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_DEFAULTSet:
        StreetAddressData_DEFAULTSet = true
        try:
            StreetAddressData_DEFAULTValue = "STREETADDRESS_DEFAULT_ADDRESS"
        except JException:
            StreetAddressData_DEFAULTFailed = true
            raise
    elif StreetAddressData_DEFAULTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_DEFAULTValue

var StreetAddressData_ADDRESSValue: string
var StreetAddressData_ADDRESSSet = false
var StreetAddressData_ADDRESSFailed = false
proc ADDRESS*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_ADDRESSSet:
        StreetAddressData_ADDRESSSet = true
        try:
            StreetAddressData_ADDRESSValue = "STREETADDRESS_ADDRESS"
        except JException:
            StreetAddressData_ADDRESSFailed = true
            raise
    elif StreetAddressData_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_ADDRESSValue

var StreetAddressData_NAMEValue: string
var StreetAddressData_NAMESet = false
var StreetAddressData_NAMEFailed = false
proc NAME*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_NAMESet:
        StreetAddressData_NAMESet = true
        try:
            StreetAddressData_NAMEValue = "STREETADDRESS_NAME"
        except JException:
            StreetAddressData_NAMEFailed = true
            raise
    elif StreetAddressData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_NAMEValue

var StreetAddressData_STREETValue: string
var StreetAddressData_STREETSet = false
var StreetAddressData_STREETFailed = false
proc STREET*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STREETSet:
        StreetAddressData_STREETSet = true
        try:
            StreetAddressData_STREETValue = "STREETADDRESS_STREET"
        except JException:
            StreetAddressData_STREETFailed = true
            raise
    elif StreetAddressData_STREETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_STREETValue

var StreetAddressData_CITYValue: string
var StreetAddressData_CITYSet = false
var StreetAddressData_CITYFailed = false
proc CITY*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_CITYSet:
        StreetAddressData_CITYSet = true
        try:
            StreetAddressData_CITYValue = "STREETADDRESS_CITY"
        except JException:
            StreetAddressData_CITYFailed = true
            raise
    elif StreetAddressData_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_CITYValue

var StreetAddressData_STATEValue: string
var StreetAddressData_STATESet = false
var StreetAddressData_STATEFailed = false
proc STATE*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STATESet:
        StreetAddressData_STATESet = true
        try:
            StreetAddressData_STATEValue = "STREETADDRESS_STATE"
        except JException:
            StreetAddressData_STATEFailed = true
            raise
    elif StreetAddressData_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_STATEValue

var StreetAddressData_CODEValue: string
var StreetAddressData_CODESet = false
var StreetAddressData_CODEFailed = false
proc CODE*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_CODESet:
        StreetAddressData_CODESet = true
        try:
            StreetAddressData_CODEValue = "STREETADDRESS_CODE"
        except JException:
            StreetAddressData_CODEFailed = true
            raise
    elif StreetAddressData_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_CODEValue

var StreetAddressData_COUNTRYValue: string
var StreetAddressData_COUNTRYSet = false
var StreetAddressData_COUNTRYFailed = false
proc COUNTRY*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_COUNTRYSet:
        StreetAddressData_COUNTRYSet = true
        try:
            StreetAddressData_COUNTRYValue = "STREETADDRESS_COUNTRY"
        except JException:
            StreetAddressData_COUNTRYFailed = true
            raise
    elif StreetAddressData_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StreetAddressData")
    StreetAddressData_COUNTRYValue



proc initStreetAddressData*(this: StreetAddressData) =
        discard
        discard

proc newStreetAddressData*(): StreetAddressData =
    result = jnewNamed(StreetAddressData(), "org.allbinary.business.user.address.StreetAddressData")
    initStreetAddressData(result)

