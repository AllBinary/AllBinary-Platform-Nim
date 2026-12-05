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
# package org.allbinary.logic.visual.transform.template.customizer.includes.globals

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GlobalsData* = ref object of JObject

proc newGlobalsData*(): GlobalsData
proc initGlobalsData*(this: GlobalsData)

var GlobalsData_NAMEValue: string
var GlobalsData_NAMESet = false
proc NAME*(t: typedesc[GlobalsData]): string =
    if not GlobalsData_NAMESet:
        GlobalsData_NAMESet = true
        GlobalsData_NAMEValue = "GLOBALS_NAME"
    GlobalsData_NAMEValue



proc initGlobalsData*(this: GlobalsData) =
        discard
        discard

proc newGlobalsData*(): GlobalsData =
    result = GlobalsData()
    initGlobalsData(result)

