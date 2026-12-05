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
    ShippingMethodData* = ref object of JObject

proc newShippingMethodData*(): ShippingMethodData
proc initShippingMethodData*(this: ShippingMethodData)

var ShippingMethodData_DESCRIPTIONValue: string
var ShippingMethodData_DESCRIPTIONSet = false
proc DESCRIPTION*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_DESCRIPTIONSet:
        ShippingMethodData_DESCRIPTIONSet = true
        ShippingMethodData_DESCRIPTIONValue = "SHIPPINGMETHOD_DESCRIPTION"
    ShippingMethodData_DESCRIPTIONValue

var ShippingMethodData_DEFAULTValue: string
var ShippingMethodData_DEFAULTSet = false
proc DEFAULT*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_DEFAULTSet:
        ShippingMethodData_DEFAULTSet = true
        ShippingMethodData_DEFAULTValue = "SHIPPINGMETHOD_DEFAULT"
    ShippingMethodData_DEFAULTValue

var ShippingMethodData_NAMEValue: string
var ShippingMethodData_NAMESet = false
proc NAME*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_NAMESet:
        ShippingMethodData_NAMESet = true
        ShippingMethodData_NAMEValue = "SHIPPINGMETHOD_NAME"
    ShippingMethodData_NAMEValue

var ShippingMethodData_GROUPValue: string
var ShippingMethodData_GROUPSet = false
proc GROUP*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_GROUPSet:
        ShippingMethodData_GROUPSet = true
        ShippingMethodData_GROUPValue = "SHIPPINGMETHOD_GROUP"
    ShippingMethodData_GROUPValue

var ShippingMethodData_COSTValue: string
var ShippingMethodData_COSTSet = false
proc COST*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_COSTSet:
        ShippingMethodData_COSTSet = true
        ShippingMethodData_COSTValue = "SHIPPINGMETHOD_COST"
    ShippingMethodData_COSTValue



proc initShippingMethodData*(this: ShippingMethodData) =
        discard
        discard

proc newShippingMethodData*(): ShippingMethodData =
    result = ShippingMethodData()
    initShippingMethodData(result)

