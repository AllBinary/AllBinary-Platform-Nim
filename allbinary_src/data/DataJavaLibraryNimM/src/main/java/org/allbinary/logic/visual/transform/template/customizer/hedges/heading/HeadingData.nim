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
# package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

{.warning[UnusedImport]: off.}
import allbinary_java

type
    HeadingData* = ref object of JObject

proc newHeadingData*(): HeadingData
proc initHeadingData*(this: HeadingData)

var HeadingData_NAMEValue: string
var HeadingData_NAMESet = false
var HeadingData_NAMEFailed = false
proc NAME*(t: typedesc[HeadingData]): string =
    if not HeadingData_NAMESet:
        HeadingData_NAMESet = true
        try:
            HeadingData_NAMEValue = "HEADER_NAME"
        except JException:
            HeadingData_NAMEFailed = true
            raise
    elif HeadingData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class HeadingData")
    HeadingData_NAMEValue



proc initHeadingData*(this: HeadingData) =
        discard
        discard

proc newHeadingData*(): HeadingData =
    result = jnewNamed(HeadingData(), "org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingData")
    initHeadingData(result)

