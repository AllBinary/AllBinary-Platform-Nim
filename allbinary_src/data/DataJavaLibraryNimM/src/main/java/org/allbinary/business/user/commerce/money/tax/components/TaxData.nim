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
# package org.allbinary.business.user.commerce.money.tax.components

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TaxData* = ref object of JObject

proc newTaxData*(): TaxData
proc initTaxData*(this: TaxData)

var TaxData_NAMEValue: string
var TaxData_NAMESet = false
var TaxData_NAMEFailed = false
proc NAME*(t: typedesc[TaxData]): string =
    if not TaxData_NAMESet:
        TaxData_NAMESet = true
        try:
            TaxData_NAMEValue = "TAX_NAME"
        except JException:
            TaxData_NAMEFailed = true
            raise
    elif TaxData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TaxData")
    TaxData_NAMEValue

var TaxData_RATEValue: string
var TaxData_RATESet = false
var TaxData_RATEFailed = false
proc RATE*(t: typedesc[TaxData]): string =
    if not TaxData_RATESet:
        TaxData_RATESet = true
        try:
            TaxData_RATEValue = "TAX_RATE"
        except JException:
            TaxData_RATEFailed = true
            raise
    elif TaxData_RATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TaxData")
    TaxData_RATEValue



proc initTaxData*(this: TaxData) =
        discard
        discard

proc newTaxData*(): TaxData =
    result = jnewNamed(TaxData(), "org.allbinary.business.user.commerce.money.tax.components.TaxData")
    initTaxData(result)

