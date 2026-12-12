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
import org/allbinary/logic/visual/transform/info/TransformInfoFactoryInterface as TransformInfoFactoryInterfaceModule
export TransformInfoFactoryInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactoryBase as TransformInfoObjectConfigAndManipulatorFactoryBaseModule
export TransformInfoObjectConfigAndManipulatorFactoryBaseModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactoryInterface as TransformInfoObjectConfigGeneratorFactoryInterfaceModule
export TransformInfoObjectConfigGeneratorFactoryInterfaceModule
import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule

type
    TransformInfoEntityFactory* = ref object of JObject

proc newTransformInfoEntityFactory*(): TransformInfoEntityFactory
proc initTransformInfoEntityFactory*(this: TransformInfoEntityFactory)
proc getInstance*(t: typedesc[TransformInfoEntityFactory], transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface): TransformInfoEntity {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initTransformInfoEntityFactory*(this: TransformInfoEntityFactory) =
        discard
        discard

proc newTransformInfoEntityFactory*(): TransformInfoEntityFactory =
    result = jnewNamed(TransformInfoEntityFactory(), "org.allbinary.data.tables.transform.info.TransformInfoEntityFactory")
    initTransformInfoEntityFactory(result)

proc getInstance*(t: typedesc[TransformInfoEntityFactory], transformInfoObjectConfigGeneratorFactoryInterface: TransformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface: TransformInfoObjectConfigAndManipulatorFactoryBase, transformInfoFactoryInterface: TransformInfoFactoryInterface): TransformInfoEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newTransformInfoEntity(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "TransformInfoEntityFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoEntityFactory() {.used.} =
        discard TransformInfoEntityFactory.getInstance(default(TransformInfoObjectConfigGeneratorFactoryInterface), default(TransformInfoObjectConfigAndManipulatorFactoryBase), default(TransformInfoFactoryInterface))


