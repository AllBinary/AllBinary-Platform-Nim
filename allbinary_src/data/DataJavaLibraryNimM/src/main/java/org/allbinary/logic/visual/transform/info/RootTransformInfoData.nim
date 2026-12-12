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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java

type
    RootTransformInfoData* = ref object of JObject

proc newRootTransformInfoData*(): RootTransformInfoData
proc initRootTransformInfoData*(this: RootTransformInfoData)

var RootTransformInfoData_NAMEValue: string
var RootTransformInfoData_NAMESet = false
var RootTransformInfoData_NAMEFailed = false
proc NAME*(t: typedesc[RootTransformInfoData]): string =
    if not RootTransformInfoData_NAMESet:
        RootTransformInfoData_NAMESet = true
        try:
            RootTransformInfoData_NAMEValue = "ROOT_TRANSFORM_INFO_NAME"
        except JException:
            RootTransformInfoData_NAMEFailed = true
            raise
    elif RootTransformInfoData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RootTransformInfoData")
    RootTransformInfoData_NAMEValue



proc initRootTransformInfoData*(this: RootTransformInfoData) =
        discard
        discard

proc newRootTransformInfoData*(): RootTransformInfoData =
    result = jnewNamed(RootTransformInfoData(), "org.allbinary.logic.visual.transform.info.RootTransformInfoData")
    initRootTransformInfoData(result)

