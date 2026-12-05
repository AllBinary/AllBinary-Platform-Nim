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
# package org.allbinary.logic.visual.transform.template

{.warning[UnusedImport]: off.}
import allbinary_java

type
    TransformTemplateInterface* = ref object of JObject

proc newTransformTemplateInterface*(): TransformTemplateInterface = TransformTemplateInterface()



method getName*(this: TransformTemplateInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

