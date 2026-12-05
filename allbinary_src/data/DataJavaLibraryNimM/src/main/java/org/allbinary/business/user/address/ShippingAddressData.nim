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
    ShippingAddressData* = ref object of JObject

proc newShippingAddressData*(): ShippingAddressData
proc initShippingAddressData*(this: ShippingAddressData)

var ShippingAddressData_SETTOBILLINGADDRESSValue: string
var ShippingAddressData_SETTOBILLINGADDRESSSet = false
proc SETTOBILLINGADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SETTOBILLINGADDRESSSet:
        ShippingAddressData_SETTOBILLINGADDRESSSet = true
        ShippingAddressData_SETTOBILLINGADDRESSValue = "Set To Billing Address"
    ShippingAddressData_SETTOBILLINGADDRESSValue

var ShippingAddressData_SELECTValue: string
var ShippingAddressData_SELECTSet = false
proc SELECT*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SELECTSet:
        ShippingAddressData_SELECTSet = true
        ShippingAddressData_SELECTValue = "Select Shipping Address"
    ShippingAddressData_SELECTValue

var ShippingAddressData_SELECTNAMEValue: string
var ShippingAddressData_SELECTNAMESet = false
proc SELECTNAME*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SELECTNAMESet:
        ShippingAddressData_SELECTNAMESet = true
        ShippingAddressData_SELECTNAMEValue = "SELECTSHIPPINGADDRESS"
    ShippingAddressData_SELECTNAMEValue

var ShippingAddressData_MULTIPLEValue: string
var ShippingAddressData_MULTIPLESet = false
proc MULTIPLE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_MULTIPLESet:
        ShippingAddressData_MULTIPLESet = true
        ShippingAddressData_MULTIPLEValue = "SHIPPINGADDRESSES"
    ShippingAddressData_MULTIPLEValue

var ShippingAddressData_SHIPPINGADDRESSESValue: string
var ShippingAddressData_SHIPPINGADDRESSESSet = false
proc SHIPPINGADDRESSES*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SHIPPINGADDRESSESSet:
        ShippingAddressData_SHIPPINGADDRESSESSet = true
        ShippingAddressData_SHIPPINGADDRESSESValue = "SHIPPINGADDRESSES"
    ShippingAddressData_SHIPPINGADDRESSESValue

var ShippingAddressData_SHIPPINGADDRESSValue: string
var ShippingAddressData_SHIPPINGADDRESSSet = false
proc SHIPPINGADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SHIPPINGADDRESSSet:
        ShippingAddressData_SHIPPINGADDRESSSet = true
        ShippingAddressData_SHIPPINGADDRESSValue = "SHIPPINGADDRESS"
    ShippingAddressData_SHIPPINGADDRESSValue

var ShippingAddressData_IDValue: string
var ShippingAddressData_IDSet = false
proc ID*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_IDSet:
        ShippingAddressData_IDSet = true
        ShippingAddressData_IDValue = "SHIPPINGADDRESS_ID"
    ShippingAddressData_IDValue

var ShippingAddressData_ADDRESSValue: string
var ShippingAddressData_ADDRESSSet = false
proc ADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_ADDRESSSet:
        ShippingAddressData_ADDRESSSet = true
        ShippingAddressData_ADDRESSValue = "SHIPPINGADDRESS_ADDRESS"
    ShippingAddressData_ADDRESSValue

var ShippingAddressData_NAMEValue: string
var ShippingAddressData_NAMESet = false
proc NAME*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_NAMESet:
        ShippingAddressData_NAMESet = true
        ShippingAddressData_NAMEValue = "SHIPPINGADDRESS_NAME"
    ShippingAddressData_NAMEValue

var ShippingAddressData_STREETValue: string
var ShippingAddressData_STREETSet = false
proc STREET*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_STREETSet:
        ShippingAddressData_STREETSet = true
        ShippingAddressData_STREETValue = "SHIPPINGADDRESS_STREET"
    ShippingAddressData_STREETValue

var ShippingAddressData_CITYValue: string
var ShippingAddressData_CITYSet = false
proc CITY*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_CITYSet:
        ShippingAddressData_CITYSet = true
        ShippingAddressData_CITYValue = "SHIPPINGADDRESS_CITY"
    ShippingAddressData_CITYValue

var ShippingAddressData_STATEValue: string
var ShippingAddressData_STATESet = false
proc STATE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_STATESet:
        ShippingAddressData_STATESet = true
        ShippingAddressData_STATEValue = "SHIPPINGADDRESS_STATE"
    ShippingAddressData_STATEValue

var ShippingAddressData_CODEValue: string
var ShippingAddressData_CODESet = false
proc CODE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_CODESet:
        ShippingAddressData_CODESet = true
        ShippingAddressData_CODEValue = "SHIPPINGADDRESS_CODE"
    ShippingAddressData_CODEValue

var ShippingAddressData_COUNTRYValue: string
var ShippingAddressData_COUNTRYSet = false
proc COUNTRY*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_COUNTRYSet:
        ShippingAddressData_COUNTRYSet = true
        ShippingAddressData_COUNTRYValue = "SHIPPINGADDRESS_COUNTRY"
    ShippingAddressData_COUNTRYValue

var ShippingAddressData_TAXValue: string
var ShippingAddressData_TAXSet = false
proc TAX*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_TAXSet:
        ShippingAddressData_TAXSet = true
        ShippingAddressData_TAXValue = "SHIPPINGADDRESS_TAX"
    ShippingAddressData_TAXValue



proc initShippingAddressData*(this: ShippingAddressData) =
        discard
        discard

proc newShippingAddressData*(): ShippingAddressData =
    result = ShippingAddressData()
    initShippingAddressData(result)

