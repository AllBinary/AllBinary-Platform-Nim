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
proc MAX*(t: typedesc[StreetAddressData]): int32 =
    if not StreetAddressData_MAXSet:
        StreetAddressData_MAXSet = true
        StreetAddressData_MAXValue = 255
    StreetAddressData_MAXValue

var StreetAddressData_MINValue: int32
var StreetAddressData_MINSet = false
proc MIN*(t: typedesc[StreetAddressData]): int32 =
    if not StreetAddressData_MINSet:
        StreetAddressData_MINSet = true
        StreetAddressData_MINValue = 0
    StreetAddressData_MINValue

var StreetAddressData_FORMValue: string
var StreetAddressData_FORMSet = false
proc FORM*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_FORMSet:
        StreetAddressData_FORMSet = true
        StreetAddressData_FORMValue = "FORM"
    StreetAddressData_FORMValue

var StreetAddressData_STATESValue: string
var StreetAddressData_STATESSet = false
proc STATES*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STATESSet:
        StreetAddressData_STATESSet = true
        StreetAddressData_STATESValue = "STATES"
    StreetAddressData_STATESValue

var StreetAddressData_NUMBEROFADDRESSESValue: string
var StreetAddressData_NUMBEROFADDRESSESSet = false
proc NUMBEROFADDRESSES*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_NUMBEROFADDRESSESSet:
        StreetAddressData_NUMBEROFADDRESSESSet = true
        StreetAddressData_NUMBEROFADDRESSESValue = "STREETADDRESS_NUMBEROFADDRESSES"
    StreetAddressData_NUMBEROFADDRESSESValue

var StreetAddressData_IDValue: string
var StreetAddressData_IDSet = false
proc ID*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_IDSet:
        StreetAddressData_IDSet = true
        StreetAddressData_IDValue = "STREETADDRESS_ID"
    StreetAddressData_IDValue

var StreetAddressData_DEFAULTValue: string
var StreetAddressData_DEFAULTSet = false
proc DEFAULT*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_DEFAULTSet:
        StreetAddressData_DEFAULTSet = true
        StreetAddressData_DEFAULTValue = "STREETADDRESS_DEFAULT_ADDRESS"
    StreetAddressData_DEFAULTValue

var StreetAddressData_ADDRESSValue: string
var StreetAddressData_ADDRESSSet = false
proc ADDRESS*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_ADDRESSSet:
        StreetAddressData_ADDRESSSet = true
        StreetAddressData_ADDRESSValue = "STREETADDRESS_ADDRESS"
    StreetAddressData_ADDRESSValue

var StreetAddressData_NAMEValue: string
var StreetAddressData_NAMESet = false
proc NAME*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_NAMESet:
        StreetAddressData_NAMESet = true
        StreetAddressData_NAMEValue = "STREETADDRESS_NAME"
    StreetAddressData_NAMEValue

var StreetAddressData_STREETValue: string
var StreetAddressData_STREETSet = false
proc STREET*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STREETSet:
        StreetAddressData_STREETSet = true
        StreetAddressData_STREETValue = "STREETADDRESS_STREET"
    StreetAddressData_STREETValue

var StreetAddressData_CITYValue: string
var StreetAddressData_CITYSet = false
proc CITY*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_CITYSet:
        StreetAddressData_CITYSet = true
        StreetAddressData_CITYValue = "STREETADDRESS_CITY"
    StreetAddressData_CITYValue

var StreetAddressData_STATEValue: string
var StreetAddressData_STATESet = false
proc STATE*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_STATESet:
        StreetAddressData_STATESet = true
        StreetAddressData_STATEValue = "STREETADDRESS_STATE"
    StreetAddressData_STATEValue

var StreetAddressData_CODEValue: string
var StreetAddressData_CODESet = false
proc CODE*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_CODESet:
        StreetAddressData_CODESet = true
        StreetAddressData_CODEValue = "STREETADDRESS_CODE"
    StreetAddressData_CODEValue

var StreetAddressData_COUNTRYValue: string
var StreetAddressData_COUNTRYSet = false
proc COUNTRY*(t: typedesc[StreetAddressData]): string =
    if not StreetAddressData_COUNTRYSet:
        StreetAddressData_COUNTRYSet = true
        StreetAddressData_COUNTRYValue = "STREETADDRESS_COUNTRY"
    StreetAddressData_COUNTRYValue



proc initStreetAddressData*(this: StreetAddressData) =
        discard
        discard

proc newStreetAddressData*(): StreetAddressData =
    result = StreetAddressData()
    initStreetAddressData(result)

