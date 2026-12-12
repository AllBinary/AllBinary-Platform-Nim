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
# package org.allbinary.data.tables.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule

type
    TransformInfoEntityBuilder* = ref object of JObject

proc newTransformInfoEntityBuilder*(): TransformInfoEntityBuilder
proc getInstance*(t: typedesc[TransformInfoEntityBuilder]): TransformInfoEntity {.discardable.}

import org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreFactory as TransformInfoHttpStoreFactoryModule
export TransformInfoHttpStoreFactoryModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory as TransformInfoObjectConfigAndManipulatorFactoryModule
export TransformInfoObjectConfigAndManipulatorFactoryModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactory as TransformInfoObjectConfigGeneratorFactoryModule
export TransformInfoObjectConfigGeneratorFactoryModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityFactory as TransformInfoEntityFactoryModule
export TransformInfoEntityFactoryModule


proc initTransformInfoEntityBuilder*(this: TransformInfoEntityBuilder) =
    discard

proc newTransformInfoEntityBuilder*(): TransformInfoEntityBuilder =
    result = jnewNamed(TransformInfoEntityBuilder(), "org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder")
    initTransformInfoEntityBuilder(result)

proc getInstance*(t: typedesc[TransformInfoEntityBuilder]): TransformInfoEntity {.discardable.} =
        return TransformInfoEntityFactory.getInstance(TransformInfoObjectConfigGeneratorFactory.getInstance(), TransformInfoObjectConfigAndManipulatorFactory.getInstance(), TransformInfoHttpStoreFactory.getInstance())

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoEntityBuilder() {.used.} =
        discard TransformInfoEntityBuilder.getInstance()


