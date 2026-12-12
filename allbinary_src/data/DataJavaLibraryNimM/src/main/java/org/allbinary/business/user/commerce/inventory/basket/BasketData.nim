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
# package org.allbinary.business.user.commerce.inventory.basket

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasketData* = ref object of JObject

proc newBasketData*(): BasketData
proc initBasketData*(this: BasketData)

var BasketData_BASKETValue: string
var BasketData_BASKETSet = false
var BasketData_BASKETFailed = false
proc BASKET*(t: typedesc[BasketData]): string =
    if not BasketData_BASKETSet:
        BasketData_BASKETSet = true
        try:
            BasketData_BASKETValue = "BASKET"
        except JException:
            BasketData_BASKETFailed = true
            raise
    elif BasketData_BASKETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_BASKETValue

var BasketData_NAMEValue: string
var BasketData_NAMESet = false
var BasketData_NAMEFailed = false
proc NAME*(t: typedesc[BasketData]): string =
    if not BasketData_NAMESet:
        BasketData_NAMESet = true
        try:
            BasketData_NAMEValue = "NAME"
        except JException:
            BasketData_NAMEFailed = true
            raise
    elif BasketData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_NAMEValue

var BasketData_BASKETREVIEWValue: string
var BasketData_BASKETREVIEWSet = false
var BasketData_BASKETREVIEWFailed = false
proc BASKETREVIEW*(t: typedesc[BasketData]): string =
    if not BasketData_BASKETREVIEWSet:
        BasketData_BASKETREVIEWSet = true
        try:
            BasketData_BASKETREVIEWValue = "BASKET_REVIEW"
        except JException:
            BasketData_BASKETREVIEWFailed = true
            raise
    elif BasketData_BASKETREVIEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_BASKETREVIEWValue

var BasketData_TOTALWEIGHTValue: string
var BasketData_TOTALWEIGHTSet = false
var BasketData_TOTALWEIGHTFailed = false
proc TOTALWEIGHT*(t: typedesc[BasketData]): string =
    if not BasketData_TOTALWEIGHTSet:
        BasketData_TOTALWEIGHTSet = true
        try:
            BasketData_TOTALWEIGHTValue = "BASKET_TOTALWEIGTH"
        except JException:
            BasketData_TOTALWEIGHTFailed = true
            raise
    elif BasketData_TOTALWEIGHTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_TOTALWEIGHTValue

var BasketData_ITEMTOTALValue: string
var BasketData_ITEMTOTALSet = false
var BasketData_ITEMTOTALFailed = false
proc ITEMTOTAL*(t: typedesc[BasketData]): string =
    if not BasketData_ITEMTOTALSet:
        BasketData_ITEMTOTALSet = true
        try:
            BasketData_ITEMTOTALValue = "BASKET_ITEMTOTAL"
        except JException:
            BasketData_ITEMTOTALFailed = true
            raise
    elif BasketData_ITEMTOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_ITEMTOTALValue

var BasketData_ITEMTOTALINBASKETValue: string
var BasketData_ITEMTOTALINBASKETSet = false
var BasketData_ITEMTOTALINBASKETFailed = false
proc ITEMTOTALINBASKET*(t: typedesc[BasketData]): string =
    if not BasketData_ITEMTOTALINBASKETSet:
        BasketData_ITEMTOTALINBASKETSet = true
        try:
            BasketData_ITEMTOTALINBASKETValue = "BASKET_ITEMTOTALINBASKET"
        except JException:
            BasketData_ITEMTOTALINBASKETFailed = true
            raise
    elif BasketData_ITEMTOTALINBASKETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_ITEMTOTALINBASKETValue

var BasketData_SUBTOTALValue: string
var BasketData_SUBTOTALSet = false
var BasketData_SUBTOTALFailed = false
proc SUBTOTAL*(t: typedesc[BasketData]): string =
    if not BasketData_SUBTOTALSet:
        BasketData_SUBTOTALSet = true
        try:
            BasketData_SUBTOTALValue = "BASKET_SUBTOTAL"
        except JException:
            BasketData_SUBTOTALFailed = true
            raise
    elif BasketData_SUBTOTALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_SUBTOTALValue

var BasketData_ISEMPTYValue: string
var BasketData_ISEMPTYSet = false
var BasketData_ISEMPTYFailed = false
proc ISEMPTY*(t: typedesc[BasketData]): string =
    if not BasketData_ISEMPTYSet:
        BasketData_ISEMPTYSet = true
        try:
            BasketData_ISEMPTYValue = "BASKET_ISEMPTY"
        except JException:
            BasketData_ISEMPTYFailed = true
            raise
    elif BasketData_ISEMPTYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_ISEMPTYValue

var BasketData_INSERTValue: string
var BasketData_INSERTSet = false
var BasketData_INSERTFailed = false
proc INSERT*(t: typedesc[BasketData]): string =
    if not BasketData_INSERTSet:
        BasketData_INSERTSet = true
        try:
            BasketData_INSERTValue = "BASKET_INSERT"
        except JException:
            BasketData_INSERTFailed = true
            raise
    elif BasketData_INSERTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_INSERTValue

var BasketData_DELETEValue: string
var BasketData_DELETESet = false
var BasketData_DELETEFailed = false
proc DELETE*(t: typedesc[BasketData]): string =
    if not BasketData_DELETESet:
        BasketData_DELETESet = true
        try:
            BasketData_DELETEValue = "BASKET_DELETE"
        except JException:
            BasketData_DELETEFailed = true
            raise
    elif BasketData_DELETEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_DELETEValue

var BasketData_ADJUSTValue: string
var BasketData_ADJUSTSet = false
var BasketData_ADJUSTFailed = false
proc ADJUST*(t: typedesc[BasketData]): string =
    if not BasketData_ADJUSTSet:
        BasketData_ADJUSTSet = true
        try:
            BasketData_ADJUSTValue = "BASKET_ADJUST"
        except JException:
            BasketData_ADJUSTFailed = true
            raise
    elif BasketData_ADJUSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketData")
    BasketData_ADJUSTValue



proc initBasketData*(this: BasketData) =
        discard
        discard

proc newBasketData*(): BasketData =
    result = jnewNamed(BasketData(), "org.allbinary.business.user.commerce.inventory.basket.BasketData")
    initBasketData(result)

