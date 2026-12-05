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
proc NAME*(t: typedesc[TaxData]): string =
    if not TaxData_NAMESet:
        TaxData_NAMESet = true
        TaxData_NAMEValue = "TAX_NAME"
    TaxData_NAMEValue

var TaxData_RATEValue: string
var TaxData_RATESet = false
proc RATE*(t: typedesc[TaxData]): string =
    if not TaxData_RATESet:
        TaxData_RATESet = true
        TaxData_RATEValue = "TAX_RATE"
    TaxData_RATEValue



proc initTaxData*(this: TaxData) =
        discard
        discard

proc newTaxData*(): TaxData =
    result = TaxData()
    initTaxData(result)

