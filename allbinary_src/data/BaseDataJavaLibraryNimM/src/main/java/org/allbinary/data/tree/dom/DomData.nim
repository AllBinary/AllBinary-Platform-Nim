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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DomData* = ref object of JObject

proc newDomData*(): DomData
proc initDomData*(this: DomData)

var DomData_IDValue: string
var DomData_IDSet = false
var DomData_IDFailed = false
proc ID*(t: typedesc[DomData]): string =
    if not DomData_IDSet:
        DomData_IDSet = true
        try:
            DomData_IDValue = "id"
        except JException:
            DomData_IDFailed = true
            raise
    elif DomData_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomData")
    DomData_IDValue

var DomData_CHILDValue: string
var DomData_CHILDSet = false
var DomData_CHILDFailed = false
proc CHILD*(t: typedesc[DomData]): string =
    if not DomData_CHILDSet:
        DomData_CHILDSet = true
        try:
            DomData_CHILDValue = "child"
        except JException:
            DomData_CHILDFailed = true
            raise
    elif DomData_CHILDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomData")
    DomData_CHILDValue

var DomData_NAMEValue: string
var DomData_NAMESet = false
var DomData_NAMEFailed = false
proc NAME*(t: typedesc[DomData]): string =
    if not DomData_NAMESet:
        DomData_NAMESet = true
        try:
            DomData_NAMEValue = "name"
        except JException:
            DomData_NAMEFailed = true
            raise
    elif DomData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomData")
    DomData_NAMEValue

var DomData_VALUEValue: string
var DomData_VALUESet = false
var DomData_VALUEFailed = false
proc VALUE*(t: typedesc[DomData]): string =
    if not DomData_VALUESet:
        DomData_VALUESet = true
        try:
            DomData_VALUEValue = "value"
        except JException:
            DomData_VALUEFailed = true
            raise
    elif DomData_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomData")
    DomData_VALUEValue

var DomData_INDEXValue: string
var DomData_INDEXSet = false
var DomData_INDEXFailed = false
proc INDEX*(t: typedesc[DomData]): string =
    if not DomData_INDEXSet:
        DomData_INDEXSet = true
        try:
            DomData_INDEXValue = "index"
        except JException:
            DomData_INDEXFailed = true
            raise
    elif DomData_INDEXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DomData")
    DomData_INDEXValue



proc initDomData*(this: DomData) =
        discard
        discard

proc newDomData*(): DomData =
    result = jnewNamed(DomData(), "org.allbinary.data.tree.dom.DomData")
    initDomData(result)

