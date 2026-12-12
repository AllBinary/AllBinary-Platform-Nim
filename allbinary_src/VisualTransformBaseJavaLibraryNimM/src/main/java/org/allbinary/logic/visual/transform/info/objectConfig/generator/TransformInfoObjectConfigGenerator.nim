#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorInterface as TransformInfoObjectConfigGeneratorInterfaceModule
export TransformInfoObjectConfigGeneratorInterfaceModule

type
    TransformInfoObjectConfigGenerator* = ref object of TransformInfoObjectConfigGeneratorInterface
        commonStrings*: CommonStrings

proc newTransformInfoObjectConfigGenerator*(): TransformInfoObjectConfigGenerator
method process*(this: TransformInfoObjectConfigGenerator, input: string): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigGenerator(this: TransformInfoObjectConfigGenerator) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initTransformInfoObjectConfigGenerator*(this: TransformInfoObjectConfigGenerator) =
    this.initFieldsTransformInfoObjectConfigGenerator()

proc newTransformInfoObjectConfigGenerator*(): TransformInfoObjectConfigGenerator =
    result = jnewNamed(TransformInfoObjectConfigGenerator(), "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator")
    initTransformInfoObjectConfigGenerator(result)

method process*(this: TransformInfoObjectConfigGenerator, input: string): string {.discardable.} =
        raise newJException("RuntimeException", "")

