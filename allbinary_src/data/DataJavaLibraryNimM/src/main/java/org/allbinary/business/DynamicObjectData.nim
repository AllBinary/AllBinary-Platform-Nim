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
# package org.allbinary.business

{.warning[UnusedImport]: off.}
import allbinary_java

type
    DynamicObjectData* = ref object of JObject

proc newDynamicObjectData*(): DynamicObjectData
proc initDynamicObjectData*(this: DynamicObjectData)

var DynamicObjectData_NAMEValue: string
var DynamicObjectData_NAMESet = false
var DynamicObjectData_NAMEFailed = false
proc NAME*(t: typedesc[DynamicObjectData]): string =
    if not DynamicObjectData_NAMESet:
        DynamicObjectData_NAMESet = true
        try:
            DynamicObjectData_NAMEValue = "DYNAMICCOMPONENT_NAME"
        except JException:
            DynamicObjectData_NAMEFailed = true
            raise
    elif DynamicObjectData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DynamicObjectData")
    DynamicObjectData_NAMEValue



proc initDynamicObjectData*(this: DynamicObjectData) =
        discard
        discard

proc newDynamicObjectData*(): DynamicObjectData =
    result = jnewNamed(DynamicObjectData(), "org.allbinary.business.DynamicObjectData")
    initDynamicObjectData(result)

