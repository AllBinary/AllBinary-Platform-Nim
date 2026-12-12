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
    BillingAddressData* = ref object of JObject

proc newBillingAddressData*(): BillingAddressData
proc initBillingAddressData*(this: BillingAddressData)

var BillingAddressData_MAXValue: int32
var BillingAddressData_MAXSet = false
var BillingAddressData_MAXFailed = false
proc MAX*(t: typedesc[BillingAddressData]): int32 =
    if not BillingAddressData_MAXSet:
        BillingAddressData_MAXSet = true
        try:
            BillingAddressData_MAXValue = 255
        except JException:
            BillingAddressData_MAXFailed = true
            raise
    elif BillingAddressData_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_MAXValue

var BillingAddressData_MINValue: int32
var BillingAddressData_MINSet = false
var BillingAddressData_MINFailed = false
proc MIN*(t: typedesc[BillingAddressData]): int32 =
    if not BillingAddressData_MINSet:
        BillingAddressData_MINSet = true
        try:
            BillingAddressData_MINValue = 0
        except JException:
            BillingAddressData_MINFailed = true
            raise
    elif BillingAddressData_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_MINValue

var BillingAddressData_MULTIPLEValue: string
var BillingAddressData_MULTIPLESet = false
var BillingAddressData_MULTIPLEFailed = false
proc MULTIPLE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_MULTIPLESet:
        BillingAddressData_MULTIPLESet = true
        try:
            BillingAddressData_MULTIPLEValue = "BILLINGADDRESSES"
        except JException:
            BillingAddressData_MULTIPLEFailed = true
            raise
    elif BillingAddressData_MULTIPLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_MULTIPLEValue

var BillingAddressData_STATESValue: string
var BillingAddressData_STATESSet = false
var BillingAddressData_STATESFailed = false
proc STATES*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STATESSet:
        BillingAddressData_STATESSet = true
        try:
            BillingAddressData_STATESValue = "BILLINGADDRESS_STATES"
        except JException:
            BillingAddressData_STATESFailed = true
            raise
    elif BillingAddressData_STATESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_STATESValue

var BillingAddressData_SETTOSHIPPINGADDRESSValue: string
var BillingAddressData_SETTOSHIPPINGADDRESSSet = false
var BillingAddressData_SETTOSHIPPINGADDRESSFailed = false
proc SETTOSHIPPINGADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SETTOSHIPPINGADDRESSSet:
        BillingAddressData_SETTOSHIPPINGADDRESSSet = true
        try:
            BillingAddressData_SETTOSHIPPINGADDRESSValue = "Set To Shipping Address"
        except JException:
            BillingAddressData_SETTOSHIPPINGADDRESSFailed = true
            raise
    elif BillingAddressData_SETTOSHIPPINGADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_SETTOSHIPPINGADDRESSValue

var BillingAddressData_SELECTValue: string
var BillingAddressData_SELECTSet = false
var BillingAddressData_SELECTFailed = false
proc SELECT*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SELECTSet:
        BillingAddressData_SELECTSet = true
        try:
            BillingAddressData_SELECTValue = "Select Billing Address"
        except JException:
            BillingAddressData_SELECTFailed = true
            raise
    elif BillingAddressData_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_SELECTValue

var BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue: string
var BillingAddressData_SETTOSHIPPINGADDRESSNAMESet = false
var BillingAddressData_SETTOSHIPPINGADDRESSNAMEFailed = false
proc SETTOSHIPPINGADDRESSNAME*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SETTOSHIPPINGADDRESSNAMESet:
        BillingAddressData_SETTOSHIPPINGADDRESSNAMESet = true
        try:
            BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue = "SETTOSHIPPINGADDRESS"
        except JException:
            BillingAddressData_SETTOSHIPPINGADDRESSNAMEFailed = true
            raise
    elif BillingAddressData_SETTOSHIPPINGADDRESSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue

var BillingAddressData_BILLINGADDRESSESValue: string
var BillingAddressData_BILLINGADDRESSESSet = false
var BillingAddressData_BILLINGADDRESSESFailed = false
proc BILLINGADDRESSES*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_BILLINGADDRESSESSet:
        BillingAddressData_BILLINGADDRESSESSet = true
        try:
            BillingAddressData_BILLINGADDRESSESValue = "BILLINGADDRESSES"
        except JException:
            BillingAddressData_BILLINGADDRESSESFailed = true
            raise
    elif BillingAddressData_BILLINGADDRESSESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_BILLINGADDRESSESValue

var BillingAddressData_BILLINGADDRESSValue: string
var BillingAddressData_BILLINGADDRESSSet = false
var BillingAddressData_BILLINGADDRESSFailed = false
proc BILLINGADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_BILLINGADDRESSSet:
        BillingAddressData_BILLINGADDRESSSet = true
        try:
            BillingAddressData_BILLINGADDRESSValue = "BILLINGADDRESS"
        except JException:
            BillingAddressData_BILLINGADDRESSFailed = true
            raise
    elif BillingAddressData_BILLINGADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_BILLINGADDRESSValue

var BillingAddressData_IDValue: string
var BillingAddressData_IDSet = false
var BillingAddressData_IDFailed = false
proc ID*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_IDSet:
        BillingAddressData_IDSet = true
        try:
            BillingAddressData_IDValue = "BILLINGADDRESS_ID"
        except JException:
            BillingAddressData_IDFailed = true
            raise
    elif BillingAddressData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_IDValue

var BillingAddressData_ADDRESSValue: string
var BillingAddressData_ADDRESSSet = false
var BillingAddressData_ADDRESSFailed = false
proc ADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_ADDRESSSet:
        BillingAddressData_ADDRESSSet = true
        try:
            BillingAddressData_ADDRESSValue = "BILLINGADDRESS_ADDRESS"
        except JException:
            BillingAddressData_ADDRESSFailed = true
            raise
    elif BillingAddressData_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_ADDRESSValue

var BillingAddressData_NAMEValue: string
var BillingAddressData_NAMESet = false
var BillingAddressData_NAMEFailed = false
proc NAME*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_NAMESet:
        BillingAddressData_NAMESet = true
        try:
            BillingAddressData_NAMEValue = "BILLINGADDRESS_NAME"
        except JException:
            BillingAddressData_NAMEFailed = true
            raise
    elif BillingAddressData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_NAMEValue

var BillingAddressData_STREETValue: string
var BillingAddressData_STREETSet = false
var BillingAddressData_STREETFailed = false
proc STREET*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STREETSet:
        BillingAddressData_STREETSet = true
        try:
            BillingAddressData_STREETValue = "BILLINGADDRESS_STREET"
        except JException:
            BillingAddressData_STREETFailed = true
            raise
    elif BillingAddressData_STREETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_STREETValue

var BillingAddressData_CITYValue: string
var BillingAddressData_CITYSet = false
var BillingAddressData_CITYFailed = false
proc CITY*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_CITYSet:
        BillingAddressData_CITYSet = true
        try:
            BillingAddressData_CITYValue = "BILLINGADDRESS_CITY"
        except JException:
            BillingAddressData_CITYFailed = true
            raise
    elif BillingAddressData_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_CITYValue

var BillingAddressData_STATEValue: string
var BillingAddressData_STATESet = false
var BillingAddressData_STATEFailed = false
proc STATE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STATESet:
        BillingAddressData_STATESet = true
        try:
            BillingAddressData_STATEValue = "BILLINGADDRESS_STATE"
        except JException:
            BillingAddressData_STATEFailed = true
            raise
    elif BillingAddressData_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_STATEValue

var BillingAddressData_CODEValue: string
var BillingAddressData_CODESet = false
var BillingAddressData_CODEFailed = false
proc CODE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_CODESet:
        BillingAddressData_CODESet = true
        try:
            BillingAddressData_CODEValue = "BILLINGADDRESS_CODE"
        except JException:
            BillingAddressData_CODEFailed = true
            raise
    elif BillingAddressData_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_CODEValue

var BillingAddressData_COUNTRYValue: string
var BillingAddressData_COUNTRYSet = false
var BillingAddressData_COUNTRYFailed = false
proc COUNTRY*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_COUNTRYSet:
        BillingAddressData_COUNTRYSet = true
        try:
            BillingAddressData_COUNTRYValue = "BILLINGADDRESS_COUNTRY"
        except JException:
            BillingAddressData_COUNTRYFailed = true
            raise
    elif BillingAddressData_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressData")
    BillingAddressData_COUNTRYValue



proc initBillingAddressData*(this: BillingAddressData) =
        discard
        discard

proc newBillingAddressData*(): BillingAddressData =
    result = jnewNamed(BillingAddressData(), "org.allbinary.business.user.address.BillingAddressData")
    initBillingAddressData(result)

