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
var ShippingAddressData_SETTOBILLINGADDRESSFailed = false
proc SETTOBILLINGADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SETTOBILLINGADDRESSSet:
        ShippingAddressData_SETTOBILLINGADDRESSSet = true
        try:
            ShippingAddressData_SETTOBILLINGADDRESSValue = "Set To Billing Address"
        except JException:
            ShippingAddressData_SETTOBILLINGADDRESSFailed = true
            raise
    elif ShippingAddressData_SETTOBILLINGADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_SETTOBILLINGADDRESSValue

var ShippingAddressData_SELECTValue: string
var ShippingAddressData_SELECTSet = false
var ShippingAddressData_SELECTFailed = false
proc SELECT*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SELECTSet:
        ShippingAddressData_SELECTSet = true
        try:
            ShippingAddressData_SELECTValue = "Select Shipping Address"
        except JException:
            ShippingAddressData_SELECTFailed = true
            raise
    elif ShippingAddressData_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_SELECTValue

var ShippingAddressData_SELECTNAMEValue: string
var ShippingAddressData_SELECTNAMESet = false
var ShippingAddressData_SELECTNAMEFailed = false
proc SELECTNAME*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SELECTNAMESet:
        ShippingAddressData_SELECTNAMESet = true
        try:
            ShippingAddressData_SELECTNAMEValue = "SELECTSHIPPINGADDRESS"
        except JException:
            ShippingAddressData_SELECTNAMEFailed = true
            raise
    elif ShippingAddressData_SELECTNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_SELECTNAMEValue

var ShippingAddressData_MULTIPLEValue: string
var ShippingAddressData_MULTIPLESet = false
var ShippingAddressData_MULTIPLEFailed = false
proc MULTIPLE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_MULTIPLESet:
        ShippingAddressData_MULTIPLESet = true
        try:
            ShippingAddressData_MULTIPLEValue = "SHIPPINGADDRESSES"
        except JException:
            ShippingAddressData_MULTIPLEFailed = true
            raise
    elif ShippingAddressData_MULTIPLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_MULTIPLEValue

var ShippingAddressData_SHIPPINGADDRESSESValue: string
var ShippingAddressData_SHIPPINGADDRESSESSet = false
var ShippingAddressData_SHIPPINGADDRESSESFailed = false
proc SHIPPINGADDRESSES*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SHIPPINGADDRESSESSet:
        ShippingAddressData_SHIPPINGADDRESSESSet = true
        try:
            ShippingAddressData_SHIPPINGADDRESSESValue = "SHIPPINGADDRESSES"
        except JException:
            ShippingAddressData_SHIPPINGADDRESSESFailed = true
            raise
    elif ShippingAddressData_SHIPPINGADDRESSESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_SHIPPINGADDRESSESValue

var ShippingAddressData_SHIPPINGADDRESSValue: string
var ShippingAddressData_SHIPPINGADDRESSSet = false
var ShippingAddressData_SHIPPINGADDRESSFailed = false
proc SHIPPINGADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_SHIPPINGADDRESSSet:
        ShippingAddressData_SHIPPINGADDRESSSet = true
        try:
            ShippingAddressData_SHIPPINGADDRESSValue = "SHIPPINGADDRESS"
        except JException:
            ShippingAddressData_SHIPPINGADDRESSFailed = true
            raise
    elif ShippingAddressData_SHIPPINGADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_SHIPPINGADDRESSValue

var ShippingAddressData_IDValue: string
var ShippingAddressData_IDSet = false
var ShippingAddressData_IDFailed = false
proc ID*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_IDSet:
        ShippingAddressData_IDSet = true
        try:
            ShippingAddressData_IDValue = "SHIPPINGADDRESS_ID"
        except JException:
            ShippingAddressData_IDFailed = true
            raise
    elif ShippingAddressData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_IDValue

var ShippingAddressData_ADDRESSValue: string
var ShippingAddressData_ADDRESSSet = false
var ShippingAddressData_ADDRESSFailed = false
proc ADDRESS*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_ADDRESSSet:
        ShippingAddressData_ADDRESSSet = true
        try:
            ShippingAddressData_ADDRESSValue = "SHIPPINGADDRESS_ADDRESS"
        except JException:
            ShippingAddressData_ADDRESSFailed = true
            raise
    elif ShippingAddressData_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_ADDRESSValue

var ShippingAddressData_NAMEValue: string
var ShippingAddressData_NAMESet = false
var ShippingAddressData_NAMEFailed = false
proc NAME*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_NAMESet:
        ShippingAddressData_NAMESet = true
        try:
            ShippingAddressData_NAMEValue = "SHIPPINGADDRESS_NAME"
        except JException:
            ShippingAddressData_NAMEFailed = true
            raise
    elif ShippingAddressData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_NAMEValue

var ShippingAddressData_STREETValue: string
var ShippingAddressData_STREETSet = false
var ShippingAddressData_STREETFailed = false
proc STREET*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_STREETSet:
        ShippingAddressData_STREETSet = true
        try:
            ShippingAddressData_STREETValue = "SHIPPINGADDRESS_STREET"
        except JException:
            ShippingAddressData_STREETFailed = true
            raise
    elif ShippingAddressData_STREETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_STREETValue

var ShippingAddressData_CITYValue: string
var ShippingAddressData_CITYSet = false
var ShippingAddressData_CITYFailed = false
proc CITY*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_CITYSet:
        ShippingAddressData_CITYSet = true
        try:
            ShippingAddressData_CITYValue = "SHIPPINGADDRESS_CITY"
        except JException:
            ShippingAddressData_CITYFailed = true
            raise
    elif ShippingAddressData_CITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_CITYValue

var ShippingAddressData_STATEValue: string
var ShippingAddressData_STATESet = false
var ShippingAddressData_STATEFailed = false
proc STATE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_STATESet:
        ShippingAddressData_STATESet = true
        try:
            ShippingAddressData_STATEValue = "SHIPPINGADDRESS_STATE"
        except JException:
            ShippingAddressData_STATEFailed = true
            raise
    elif ShippingAddressData_STATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_STATEValue

var ShippingAddressData_CODEValue: string
var ShippingAddressData_CODESet = false
var ShippingAddressData_CODEFailed = false
proc CODE*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_CODESet:
        ShippingAddressData_CODESet = true
        try:
            ShippingAddressData_CODEValue = "SHIPPINGADDRESS_CODE"
        except JException:
            ShippingAddressData_CODEFailed = true
            raise
    elif ShippingAddressData_CODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_CODEValue

var ShippingAddressData_COUNTRYValue: string
var ShippingAddressData_COUNTRYSet = false
var ShippingAddressData_COUNTRYFailed = false
proc COUNTRY*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_COUNTRYSet:
        ShippingAddressData_COUNTRYSet = true
        try:
            ShippingAddressData_COUNTRYValue = "SHIPPINGADDRESS_COUNTRY"
        except JException:
            ShippingAddressData_COUNTRYFailed = true
            raise
    elif ShippingAddressData_COUNTRYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_COUNTRYValue

var ShippingAddressData_TAXValue: string
var ShippingAddressData_TAXSet = false
var ShippingAddressData_TAXFailed = false
proc TAX*(t: typedesc[ShippingAddressData]): string =
    if not ShippingAddressData_TAXSet:
        ShippingAddressData_TAXSet = true
        try:
            ShippingAddressData_TAXValue = "SHIPPINGADDRESS_TAX"
        except JException:
            ShippingAddressData_TAXFailed = true
            raise
    elif ShippingAddressData_TAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressData")
    ShippingAddressData_TAXValue



proc initShippingAddressData*(this: ShippingAddressData) =
        discard
        discard

proc newShippingAddressData*(): ShippingAddressData =
    result = jnewNamed(ShippingAddressData(), "org.allbinary.business.user.address.ShippingAddressData")
    initShippingAddressData(result)

