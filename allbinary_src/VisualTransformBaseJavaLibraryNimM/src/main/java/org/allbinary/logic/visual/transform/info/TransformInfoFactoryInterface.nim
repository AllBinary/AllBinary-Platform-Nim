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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoFactoryInterface* = ref object of JObject

proc newTransformInfoFactoryInterface*(): TransformInfoFactoryInterface = TransformInfoFactoryInterface()



method getInstance*(this: TransformInfoFactoryInterface, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

