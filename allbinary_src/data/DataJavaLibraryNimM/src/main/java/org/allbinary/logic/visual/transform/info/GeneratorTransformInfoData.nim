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
    GeneratorTransformInfoData* = ref object of JObject

proc newGeneratorTransformInfoData*(): GeneratorTransformInfoData
proc initGeneratorTransformInfoData*(this: GeneratorTransformInfoData)

var GeneratorTransformInfoData_NAMEValue: string
var GeneratorTransformInfoData_NAMESet = false
var GeneratorTransformInfoData_NAMEFailed = false
proc NAME*(t: typedesc[GeneratorTransformInfoData]): string =
    if not GeneratorTransformInfoData_NAMESet:
        GeneratorTransformInfoData_NAMESet = true
        try:
            GeneratorTransformInfoData_NAMEValue = "GENERATOR_TRANSFORM_INFO_NAME"
        except JException:
            GeneratorTransformInfoData_NAMEFailed = true
            raise
    elif GeneratorTransformInfoData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeneratorTransformInfoData")
    GeneratorTransformInfoData_NAMEValue



proc initGeneratorTransformInfoData*(this: GeneratorTransformInfoData) =
        discard
        discard

proc newGeneratorTransformInfoData*(): GeneratorTransformInfoData =
    result = jnewNamed(GeneratorTransformInfoData(), "org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData")
    initGeneratorTransformInfoData(result)

