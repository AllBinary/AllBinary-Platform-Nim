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
var ShippingMethodData_DESCRIPTIONFailed = false
proc DESCRIPTION*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_DESCRIPTIONSet:
        ShippingMethodData_DESCRIPTIONSet = true
        try:
            ShippingMethodData_DESCRIPTIONValue = "SHIPPINGMETHOD_DESCRIPTION"
        except JException:
            ShippingMethodData_DESCRIPTIONFailed = true
            raise
    elif ShippingMethodData_DESCRIPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodData")
    ShippingMethodData_DESCRIPTIONValue

var ShippingMethodData_DEFAULTValue: string
var ShippingMethodData_DEFAULTSet = false
var ShippingMethodData_DEFAULTFailed = false
proc DEFAULT*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_DEFAULTSet:
        ShippingMethodData_DEFAULTSet = true
        try:
            ShippingMethodData_DEFAULTValue = "SHIPPINGMETHOD_DEFAULT"
        except JException:
            ShippingMethodData_DEFAULTFailed = true
            raise
    elif ShippingMethodData_DEFAULTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodData")
    ShippingMethodData_DEFAULTValue

var ShippingMethodData_NAMEValue: string
var ShippingMethodData_NAMESet = false
var ShippingMethodData_NAMEFailed = false
proc NAME*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_NAMESet:
        ShippingMethodData_NAMESet = true
        try:
            ShippingMethodData_NAMEValue = "SHIPPINGMETHOD_NAME"
        except JException:
            ShippingMethodData_NAMEFailed = true
            raise
    elif ShippingMethodData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodData")
    ShippingMethodData_NAMEValue

var ShippingMethodData_GROUPValue: string
var ShippingMethodData_GROUPSet = false
var ShippingMethodData_GROUPFailed = false
proc GROUP*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_GROUPSet:
        ShippingMethodData_GROUPSet = true
        try:
            ShippingMethodData_GROUPValue = "SHIPPINGMETHOD_GROUP"
        except JException:
            ShippingMethodData_GROUPFailed = true
            raise
    elif ShippingMethodData_GROUPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodData")
    ShippingMethodData_GROUPValue

var ShippingMethodData_COSTValue: string
var ShippingMethodData_COSTSet = false
var ShippingMethodData_COSTFailed = false
proc COST*(t: typedesc[ShippingMethodData]): string =
    if not ShippingMethodData_COSTSet:
        ShippingMethodData_COSTSet = true
        try:
            ShippingMethodData_COSTValue = "SHIPPINGMETHOD_COST"
        except JException:
            ShippingMethodData_COSTFailed = true
            raise
    elif ShippingMethodData_COSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingMethodData")
    ShippingMethodData_COSTValue



proc initShippingMethodData*(this: ShippingMethodData) =
        discard
        discard

proc newShippingMethodData*(): ShippingMethodData =
    result = jnewNamed(ShippingMethodData(), "org.allbinary.business.user.commerce.shipping.ShippingMethodData")
    initShippingMethodData(result)

