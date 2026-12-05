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
proc MAX*(t: typedesc[BillingAddressData]): int32 =
    if not BillingAddressData_MAXSet:
        BillingAddressData_MAXSet = true
        BillingAddressData_MAXValue = 255
    BillingAddressData_MAXValue

var BillingAddressData_MINValue: int32
var BillingAddressData_MINSet = false
proc MIN*(t: typedesc[BillingAddressData]): int32 =
    if not BillingAddressData_MINSet:
        BillingAddressData_MINSet = true
        BillingAddressData_MINValue = 0
    BillingAddressData_MINValue

var BillingAddressData_MULTIPLEValue: string
var BillingAddressData_MULTIPLESet = false
proc MULTIPLE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_MULTIPLESet:
        BillingAddressData_MULTIPLESet = true
        BillingAddressData_MULTIPLEValue = "BILLINGADDRESSES"
    BillingAddressData_MULTIPLEValue

var BillingAddressData_STATESValue: string
var BillingAddressData_STATESSet = false
proc STATES*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STATESSet:
        BillingAddressData_STATESSet = true
        BillingAddressData_STATESValue = "BILLINGADDRESS_STATES"
    BillingAddressData_STATESValue

var BillingAddressData_SETTOSHIPPINGADDRESSValue: string
var BillingAddressData_SETTOSHIPPINGADDRESSSet = false
proc SETTOSHIPPINGADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SETTOSHIPPINGADDRESSSet:
        BillingAddressData_SETTOSHIPPINGADDRESSSet = true
        BillingAddressData_SETTOSHIPPINGADDRESSValue = "Set To Shipping Address"
    BillingAddressData_SETTOSHIPPINGADDRESSValue

var BillingAddressData_SELECTValue: string
var BillingAddressData_SELECTSet = false
proc SELECT*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SELECTSet:
        BillingAddressData_SELECTSet = true
        BillingAddressData_SELECTValue = "Select Billing Address"
    BillingAddressData_SELECTValue

var BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue: string
var BillingAddressData_SETTOSHIPPINGADDRESSNAMESet = false
proc SETTOSHIPPINGADDRESSNAME*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_SETTOSHIPPINGADDRESSNAMESet:
        BillingAddressData_SETTOSHIPPINGADDRESSNAMESet = true
        BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue = "SETTOSHIPPINGADDRESS"
    BillingAddressData_SETTOSHIPPINGADDRESSNAMEValue

var BillingAddressData_BILLINGADDRESSESValue: string
var BillingAddressData_BILLINGADDRESSESSet = false
proc BILLINGADDRESSES*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_BILLINGADDRESSESSet:
        BillingAddressData_BILLINGADDRESSESSet = true
        BillingAddressData_BILLINGADDRESSESValue = "BILLINGADDRESSES"
    BillingAddressData_BILLINGADDRESSESValue

var BillingAddressData_BILLINGADDRESSValue: string
var BillingAddressData_BILLINGADDRESSSet = false
proc BILLINGADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_BILLINGADDRESSSet:
        BillingAddressData_BILLINGADDRESSSet = true
        BillingAddressData_BILLINGADDRESSValue = "BILLINGADDRESS"
    BillingAddressData_BILLINGADDRESSValue

var BillingAddressData_IDValue: string
var BillingAddressData_IDSet = false
proc ID*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_IDSet:
        BillingAddressData_IDSet = true
        BillingAddressData_IDValue = "BILLINGADDRESS_ID"
    BillingAddressData_IDValue

var BillingAddressData_ADDRESSValue: string
var BillingAddressData_ADDRESSSet = false
proc ADDRESS*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_ADDRESSSet:
        BillingAddressData_ADDRESSSet = true
        BillingAddressData_ADDRESSValue = "BILLINGADDRESS_ADDRESS"
    BillingAddressData_ADDRESSValue

var BillingAddressData_NAMEValue: string
var BillingAddressData_NAMESet = false
proc NAME*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_NAMESet:
        BillingAddressData_NAMESet = true
        BillingAddressData_NAMEValue = "BILLINGADDRESS_NAME"
    BillingAddressData_NAMEValue

var BillingAddressData_STREETValue: string
var BillingAddressData_STREETSet = false
proc STREET*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STREETSet:
        BillingAddressData_STREETSet = true
        BillingAddressData_STREETValue = "BILLINGADDRESS_STREET"
    BillingAddressData_STREETValue

var BillingAddressData_CITYValue: string
var BillingAddressData_CITYSet = false
proc CITY*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_CITYSet:
        BillingAddressData_CITYSet = true
        BillingAddressData_CITYValue = "BILLINGADDRESS_CITY"
    BillingAddressData_CITYValue

var BillingAddressData_STATEValue: string
var BillingAddressData_STATESet = false
proc STATE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_STATESet:
        BillingAddressData_STATESet = true
        BillingAddressData_STATEValue = "BILLINGADDRESS_STATE"
    BillingAddressData_STATEValue

var BillingAddressData_CODEValue: string
var BillingAddressData_CODESet = false
proc CODE*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_CODESet:
        BillingAddressData_CODESet = true
        BillingAddressData_CODEValue = "BILLINGADDRESS_CODE"
    BillingAddressData_CODEValue

var BillingAddressData_COUNTRYValue: string
var BillingAddressData_COUNTRYSet = false
proc COUNTRY*(t: typedesc[BillingAddressData]): string =
    if not BillingAddressData_COUNTRYSet:
        BillingAddressData_COUNTRYSet = true
        BillingAddressData_COUNTRYValue = "BILLINGADDRESS_COUNTRY"
    BillingAddressData_COUNTRYValue



proc initBillingAddressData*(this: BillingAddressData) =
        discard
        discard

proc newBillingAddressData*(): BillingAddressData =
    result = BillingAddressData()
    initBillingAddressData(result)

