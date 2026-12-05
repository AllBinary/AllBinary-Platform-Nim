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
# package org.allbinary.business.user.commerce.shipping

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ShippingMethodsData* = ref object of JObject

proc newShippingMethodsData*(): ShippingMethodsData

var ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESValue: string
var ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESSet = false
proc SHIPPINGMETHODSORDERSUMMARIES*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESSet:
        ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESSet = true
        ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESValue = "SHIPPINGMETHODS_ORDERSUMMARIES"
    ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESValue

var ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue: string
var ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet = false
proc SHIPPINGMETHODORDERSUMMARY*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet:
        ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet = true
        ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue = "SHIPPINGMETHOD_ORDERSUMMARY"
    ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue

var ShippingMethodsData_SHIPPINGMETHODSValue: string
var ShippingMethodsData_SHIPPINGMETHODSSet = false
proc SHIPPINGMETHODS*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODSSet:
        ShippingMethodsData_SHIPPINGMETHODSSet = true
        ShippingMethodsData_SHIPPINGMETHODSValue = "SHIPPINGMETHODS"
    ShippingMethodsData_SHIPPINGMETHODSValue

var ShippingMethodsData_NAMEValue: string
var ShippingMethodsData_NAMESet = false
proc NAME*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_NAMESet:
        ShippingMethodsData_NAMESet = true
        ShippingMethodsData_NAMEValue = "SHIPPINGMETHODS_NAME"
    ShippingMethodsData_NAMEValue

var ShippingMethodsData_SHIPPINGCOSTValue: string
var ShippingMethodsData_SHIPPINGCOSTSet = false
proc SHIPPINGCOST*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGCOSTSet:
        ShippingMethodsData_SHIPPINGCOSTSet = true
        ShippingMethodsData_SHIPPINGCOSTValue = "SHIPPINGMETHOD_SHIPPINGCOST"
    ShippingMethodsData_SHIPPINGCOSTValue

var ShippingMethodsData_TAXRATEValue: string
var ShippingMethodsData_TAXRATESet = false
proc TAXRATE*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TAXRATESet:
        ShippingMethodsData_TAXRATESet = true
        ShippingMethodsData_TAXRATEValue = "SHIPPINGMETHOD_TAXRATE"
    ShippingMethodsData_TAXRATEValue

var ShippingMethodsData_SUBTOTALValue: string
var ShippingMethodsData_SUBTOTALSet = false
proc SUBTOTAL*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SUBTOTALSet:
        ShippingMethodsData_SUBTOTALSet = true
        ShippingMethodsData_SUBTOTALValue = "SHIPPINGMETHOD_SUBTOTAL"
    ShippingMethodsData_SUBTOTALValue

var ShippingMethodsData_TAXValue: string
var ShippingMethodsData_TAXSet = false
proc TAX*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TAXSet:
        ShippingMethodsData_TAXSet = true
        ShippingMethodsData_TAXValue = "SHIPPINGMETHOD_TAX"
    ShippingMethodsData_TAXValue

var ShippingMethodsData_TOTALValue: string
var ShippingMethodsData_TOTALSet = false
proc TOTAL*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TOTALSet:
        ShippingMethodsData_TOTALSet = true
        ShippingMethodsData_TOTALValue = "SHIPPINGMETHOD_TOTAL"
    ShippingMethodsData_TOTALValue



proc initShippingMethodsData*(this: ShippingMethodsData) =
    discard

proc newShippingMethodsData*(): ShippingMethodsData =
    result = ShippingMethodsData()
    initShippingMethodsData(result)

