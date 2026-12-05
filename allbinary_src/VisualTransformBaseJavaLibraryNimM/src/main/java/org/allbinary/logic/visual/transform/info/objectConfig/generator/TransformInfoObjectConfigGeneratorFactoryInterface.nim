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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGenerator as TransformInfoObjectConfigGeneratorModule
export TransformInfoObjectConfigGeneratorModule

type
    TransformInfoObjectConfigGeneratorFactoryInterface* = ref object of JObject

proc newTransformInfoObjectConfigGeneratorFactoryInterface*(): TransformInfoObjectConfigGeneratorFactoryInterface = TransformInfoObjectConfigGeneratorFactoryInterface()



method getInstance*(this: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigGenerator {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

