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
proc BASKET*(t: typedesc[BasketData]): string =
    if not BasketData_BASKETSet:
        BasketData_BASKETSet = true
        BasketData_BASKETValue = "BASKET"
    BasketData_BASKETValue

var BasketData_NAMEValue: string
var BasketData_NAMESet = false
proc NAME*(t: typedesc[BasketData]): string =
    if not BasketData_NAMESet:
        BasketData_NAMESet = true
        BasketData_NAMEValue = "NAME"
    BasketData_NAMEValue

var BasketData_BASKETREVIEWValue: string
var BasketData_BASKETREVIEWSet = false
proc BASKETREVIEW*(t: typedesc[BasketData]): string =
    if not BasketData_BASKETREVIEWSet:
        BasketData_BASKETREVIEWSet = true
        BasketData_BASKETREVIEWValue = "BASKET_REVIEW"
    BasketData_BASKETREVIEWValue

var BasketData_TOTALWEIGHTValue: string
var BasketData_TOTALWEIGHTSet = false
proc TOTALWEIGHT*(t: typedesc[BasketData]): string =
    if not BasketData_TOTALWEIGHTSet:
        BasketData_TOTALWEIGHTSet = true
        BasketData_TOTALWEIGHTValue = "BASKET_TOTALWEIGTH"
    BasketData_TOTALWEIGHTValue

var BasketData_ITEMTOTALValue: string
var BasketData_ITEMTOTALSet = false
proc ITEMTOTAL*(t: typedesc[BasketData]): string =
    if not BasketData_ITEMTOTALSet:
        BasketData_ITEMTOTALSet = true
        BasketData_ITEMTOTALValue = "BASKET_ITEMTOTAL"
    BasketData_ITEMTOTALValue

var BasketData_ITEMTOTALINBASKETValue: string
var BasketData_ITEMTOTALINBASKETSet = false
proc ITEMTOTALINBASKET*(t: typedesc[BasketData]): string =
    if not BasketData_ITEMTOTALINBASKETSet:
        BasketData_ITEMTOTALINBASKETSet = true
        BasketData_ITEMTOTALINBASKETValue = "BASKET_ITEMTOTALINBASKET"
    BasketData_ITEMTOTALINBASKETValue

var BasketData_SUBTOTALValue: string
var BasketData_SUBTOTALSet = false
proc SUBTOTAL*(t: typedesc[BasketData]): string =
    if not BasketData_SUBTOTALSet:
        BasketData_SUBTOTALSet = true
        BasketData_SUBTOTALValue = "BASKET_SUBTOTAL"
    BasketData_SUBTOTALValue

var BasketData_ISEMPTYValue: string
var BasketData_ISEMPTYSet = false
proc ISEMPTY*(t: typedesc[BasketData]): string =
    if not BasketData_ISEMPTYSet:
        BasketData_ISEMPTYSet = true
        BasketData_ISEMPTYValue = "BASKET_ISEMPTY"
    BasketData_ISEMPTYValue

var BasketData_INSERTValue: string
var BasketData_INSERTSet = false
proc INSERT*(t: typedesc[BasketData]): string =
    if not BasketData_INSERTSet:
        BasketData_INSERTSet = true
        BasketData_INSERTValue = "BASKET_INSERT"
    BasketData_INSERTValue

var BasketData_DELETEValue: string
var BasketData_DELETESet = false
proc DELETE*(t: typedesc[BasketData]): string =
    if not BasketData_DELETESet:
        BasketData_DELETESet = true
        BasketData_DELETEValue = "BASKET_DELETE"
    BasketData_DELETEValue

var BasketData_ADJUSTValue: string
var BasketData_ADJUSTSet = false
proc ADJUST*(t: typedesc[BasketData]): string =
    if not BasketData_ADJUSTSet:
        BasketData_ADJUSTSet = true
        BasketData_ADJUSTValue = "BASKET_ADJUST"
    BasketData_ADJUSTValue



proc initBasketData*(this: BasketData) =
        discard
        discard

proc newBasketData*(): BasketData =
    result = BasketData()
    initBasketData(result)

