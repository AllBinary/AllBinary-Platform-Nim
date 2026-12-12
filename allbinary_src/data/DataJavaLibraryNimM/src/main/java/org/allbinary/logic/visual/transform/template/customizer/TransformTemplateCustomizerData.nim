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
# package org.allbinary.logic.visual.transform.template.customizer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformTemplateCustomizerData* = ref object of JObject

proc newTransformTemplateCustomizerData*(): TransformTemplateCustomizerData
proc initTransformTemplateCustomizerData*(this: TransformTemplateCustomizerData)

var TransformTemplateCustomizerData_NAMEValue: string
var TransformTemplateCustomizerData_NAMESet = false
var TransformTemplateCustomizerData_NAMEFailed = false
proc NAME*(t: typedesc[TransformTemplateCustomizerData]): string =
    if not TransformTemplateCustomizerData_NAMESet:
        TransformTemplateCustomizerData_NAMESet = true
        try:
            TransformTemplateCustomizerData_NAMEValue = "TEMPLATE_CUSTOMIZER_NAME"
        except JException:
            TransformTemplateCustomizerData_NAMEFailed = true
            raise
    elif TransformTemplateCustomizerData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformTemplateCustomizerData")
    TransformTemplateCustomizerData_NAMEValue
proc `NAME=`*(t: typedesc[TransformTemplateCustomizerData], value: string) =
    TransformTemplateCustomizerData_NAMESet = true
    TransformTemplateCustomizerData_NAMEValue = value



proc initTransformTemplateCustomizerData*(this: TransformTemplateCustomizerData) =
        discard
        discard

proc newTransformTemplateCustomizerData*(): TransformTemplateCustomizerData =
    result = jnewNamed(TransformTemplateCustomizerData(), "org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData")
    initTransformTemplateCustomizerData(result)

