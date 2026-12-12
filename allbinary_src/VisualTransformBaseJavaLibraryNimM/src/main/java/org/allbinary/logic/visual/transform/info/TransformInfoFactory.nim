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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoFactory* = ref object of JObject

proc newTransformInfoFactory*(): TransformInfoFactory
proc initTransformInfoFactory*(this: TransformInfoFactory)
method getInstance*(this: TransformInfoFactory): TransformInfoInterface {.base, discardable.}



proc initTransformInfoFactory*(this: TransformInfoFactory) =
        discard
        discard

proc newTransformInfoFactory*(): TransformInfoFactory =
    result = jnewNamed(TransformInfoFactory(), "org.allbinary.logic.visual.transform.info.TransformInfoFactory")
    initTransformInfoFactory(result)

method getInstance*(this: TransformInfoFactory): TransformInfoInterface {.base, discardable.} =
        return nil

