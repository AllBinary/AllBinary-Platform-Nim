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
    TransformTemplateCustomizersData* = ref object of JObject

proc newTransformTemplateCustomizersData*(): TransformTemplateCustomizersData
proc initTransformTemplateCustomizersData*(this: TransformTemplateCustomizersData)

var TransformTemplateCustomizersData_NAMEValue: string
var TransformTemplateCustomizersData_NAMESet = false
var TransformTemplateCustomizersData_NAMEFailed = false
proc NAME*(t: typedesc[TransformTemplateCustomizersData]): string =
    if not TransformTemplateCustomizersData_NAMESet:
        TransformTemplateCustomizersData_NAMESet = true
        try:
            TransformTemplateCustomizersData_NAMEValue = "TEMPLATE_CUSTOMIZERS_NAME"
        except JException:
            TransformTemplateCustomizersData_NAMEFailed = true
            raise
    elif TransformTemplateCustomizersData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformTemplateCustomizersData")
    TransformTemplateCustomizersData_NAMEValue
proc `NAME=`*(t: typedesc[TransformTemplateCustomizersData], value: string) =
    TransformTemplateCustomizersData_NAMESet = true
    TransformTemplateCustomizersData_NAMEValue = value



proc initTransformTemplateCustomizersData*(this: TransformTemplateCustomizersData) =
        discard
        discard

proc newTransformTemplateCustomizersData*(): TransformTemplateCustomizersData =
    result = jnewNamed(TransformTemplateCustomizersData(), "org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData")
    initTransformTemplateCustomizersData(result)

