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
var ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESFailed = false
proc SHIPPINGMETHODSORDERSUMMARIES*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESSet:
        ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESSet = true
        try:
            ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESValue = "SHIPPINGMETHODS_ORDERSUMMARIES"
        except JException:
            ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESFailed = true
            raise
    elif ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_SHIPPINGMETHODSORDERSUMMARIESValue

var ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue: string
var ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet = false
var ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYFailed = false
proc SHIPPINGMETHODORDERSUMMARY*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet:
        ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYSet = true
        try:
            ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue = "SHIPPINGMETHOD_ORDERSUMMARY"
        except JException:
            ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYFailed = true
            raise
    elif ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_SHIPPINGMETHODORDERSUMMARYValue

var ShippingMethodsData_SHIPPINGMETHODSValue: string
var ShippingMethodsData_SHIPPINGMETHODSSet = false
var ShippingMethodsData_SHIPPINGMETHODSFailed = false
proc SHIPPINGMETHODS*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGMETHODSSet:
        ShippingMethodsData_SHIPPINGMETHODSSet = true
        try:
            ShippingMethodsData_SHIPPINGMETHODSValue = "SHIPPINGMETHODS"
        except JException:
            ShippingMethodsData_SHIPPINGMETHODSFailed = true
            raise
    elif ShippingMethodsData_SHIPPINGMETHODSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_SHIPPINGMETHODSValue

var ShippingMethodsData_NAMEValue: string
var ShippingMethodsData_NAMESet = false
var ShippingMethodsData_NAMEFailed = false
proc NAME*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_NAMESet:
        ShippingMethodsData_NAMESet = true
        try:
            ShippingMethodsData_NAMEValue = "SHIPPINGMETHODS_NAME"
        except JException:
            ShippingMethodsData_NAMEFailed = true
            raise
    elif ShippingMethodsData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_NAMEValue

var ShippingMethodsData_SHIPPINGCOSTValue: string
var ShippingMethodsData_SHIPPINGCOSTSet = false
var ShippingMethodsData_SHIPPINGCOSTFailed = false
proc SHIPPINGCOST*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SHIPPINGCOSTSet:
        ShippingMethodsData_SHIPPINGCOSTSet = true
        try:
            ShippingMethodsData_SHIPPINGCOSTValue = "SHIPPINGMETHOD_SHIPPINGCOST"
        except JException:
            ShippingMethodsData_SHIPPINGCOSTFailed = true
            raise
    elif ShippingMethodsData_SHIPPINGCOSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_SHIPPINGCOSTValue

var ShippingMethodsData_TAXRATEValue: string
var ShippingMethodsData_TAXRATESet = false
var ShippingMethodsData_TAXRATEFailed = false
proc TAXRATE*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TAXRATESet:
        ShippingMethodsData_TAXRATESet = true
        try:
            ShippingMethodsData_TAXRATEValue = "SHIPPINGMETHOD_TAXRATE"
        except JException:
            ShippingMethodsData_TAXRATEFailed = true
            raise
    elif ShippingMethodsData_TAXRATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_TAXRATEValue

var ShippingMethodsData_SUBTOTALValue: string
var ShippingMethodsData_SUBTOTALSet = false
var ShippingMethodsData_SUBTOTALFailed = false
proc SUBTOTAL*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_SUBTOTALSet:
        ShippingMethodsData_SUBTOTALSet = true
        try:
            ShippingMethodsData_SUBTOTALValue = "SHIPPINGMETHOD_SUBTOTAL"
        except JException:
            ShippingMethodsData_SUBTOTALFailed = true
            raise
    elif ShippingMethodsData_SUBTOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_SUBTOTALValue

var ShippingMethodsData_TAXValue: string
var ShippingMethodsData_TAXSet = false
var ShippingMethodsData_TAXFailed = false
proc TAX*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TAXSet:
        ShippingMethodsData_TAXSet = true
        try:
            ShippingMethodsData_TAXValue = "SHIPPINGMETHOD_TAX"
        except JException:
            ShippingMethodsData_TAXFailed = true
            raise
    elif ShippingMethodsData_TAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_TAXValue

var ShippingMethodsData_TOTALValue: string
var ShippingMethodsData_TOTALSet = false
var ShippingMethodsData_TOTALFailed = false
proc TOTAL*(t: typedesc[ShippingMethodsData]): string =
    if not ShippingMethodsData_TOTALSet:
        ShippingMethodsData_TOTALSet = true
        try:
            ShippingMethodsData_TOTALValue = "SHIPPINGMETHOD_TOTAL"
        except JException:
            ShippingMethodsData_TOTALFailed = true
            raise
    elif ShippingMethodsData_TOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodsData")
    ShippingMethodsData_TOTALValue



proc initShippingMethodsData*(this: ShippingMethodsData) =
    discard

proc newShippingMethodsData*(): ShippingMethodsData =
    result = jnewNamed(ShippingMethodsData(), "org.allbinary.business.user.commerce.shipping.ShippingMethodsData")
    initShippingMethodsData(result)

