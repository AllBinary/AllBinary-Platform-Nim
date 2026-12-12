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
    CustomizerTransformInfoData* = ref object of JObject

proc newCustomizerTransformInfoData*(): CustomizerTransformInfoData
proc initCustomizerTransformInfoData*(this: CustomizerTransformInfoData)

var CustomizerTransformInfoData_NAMEValue: string
var CustomizerTransformInfoData_NAMESet = false
var CustomizerTransformInfoData_NAMEFailed = false
proc NAME*(t: typedesc[CustomizerTransformInfoData]): string =
    if not CustomizerTransformInfoData_NAMESet:
        CustomizerTransformInfoData_NAMESet = true
        try:
            CustomizerTransformInfoData_NAMEValue = "CUSTOMIZER_TRANSFORM_INFO_NAME"
        except JException:
            CustomizerTransformInfoData_NAMEFailed = true
            raise
    elif CustomizerTransformInfoData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomizerTransformInfoData")
    CustomizerTransformInfoData_NAMEValue



proc initCustomizerTransformInfoData*(this: CustomizerTransformInfoData) =
        discard
        discard

proc newCustomizerTransformInfoData*(): CustomizerTransformInfoData =
    result = jnewNamed(CustomizerTransformInfoData(), "org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData")
    initCustomizerTransformInfoData(result)

