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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGenerator as TransformInfoObjectConfigGeneratorModule
export TransformInfoObjectConfigGeneratorModule

type
    BasicGenerator* = ref object of TransformInfoObjectConfigGenerator
        logUtil*: LogUtil

proc newBasicGenerator*(): BasicGenerator
proc initBasicGenerator*(this: BasicGenerator)
method process*(this: BasicGenerator, input: string): string {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicGenerator(this: BasicGenerator) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initBasicGenerator*(this: BasicGenerator) =
        initTransformInfoObjectConfigGenerator(this)
        this.initFieldsBasicGenerator()
        discard

proc newBasicGenerator*(): BasicGenerator =
    result = jnewNamed(BasicGenerator(), "org.allbinary.logic.visual.transform.info.objectConfig.generator.BasicGenerator")
    initBasicGenerator(result)

method process*(this: BasicGenerator, input: string): string {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF("Processing", this, this.commonStrings.PROCESS)
        return input

when declared(newBasicGeneratorHook0):
    newBasicGeneratorHook0 = proc (): TransformInfoObjectConfigGenerator = newBasicGenerator()

