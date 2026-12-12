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
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGeneratorFactoryInterface as TransformInfoObjectConfigGeneratorFactoryInterfaceModule
export TransformInfoObjectConfigGeneratorFactoryInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGenerator as TransformInfoObjectConfigGeneratorModule
export TransformInfoObjectConfigGeneratorModule

type
    TransformInfoObjectConfigGeneratorFactory* = ref object of TransformInfoObjectConfigGeneratorFactoryInterface
        logUtil*: LogUtil

proc newTransformInfoObjectConfigGeneratorFactory*(): TransformInfoObjectConfigGeneratorFactory
proc initTransformInfoObjectConfigGeneratorFactory*(this: TransformInfoObjectConfigGeneratorFactory)
proc getInstance*(t: typedesc[TransformInfoObjectConfigGeneratorFactory]): TransformInfoObjectConfigGeneratorFactory {.discardable.}
method getInstance*(this: TransformInfoObjectConfigGeneratorFactory, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigGenerator {.discardable.}

import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/StoreFileGenerator as StoreFileGeneratorModule
export StoreFileGeneratorModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/BasicGenerator as BasicGeneratorModule
export BasicGeneratorModule

var TransformInfoObjectConfigGeneratorFactory_instanceValue: TransformInfoObjectConfigGeneratorFactory
var TransformInfoObjectConfigGeneratorFactory_instanceSet = false
var TransformInfoObjectConfigGeneratorFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectConfigGeneratorFactory]): TransformInfoObjectConfigGeneratorFactory =
    if not TransformInfoObjectConfigGeneratorFactory_instanceSet:
        TransformInfoObjectConfigGeneratorFactory_instanceSet = true
        try:
            TransformInfoObjectConfigGeneratorFactory_instanceValue = newTransformInfoObjectConfigGeneratorFactory()
        except JException:
            TransformInfoObjectConfigGeneratorFactory_instanceFailed = true
            raise
    elif TransformInfoObjectConfigGeneratorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectConfigGeneratorFactory")
    TransformInfoObjectConfigGeneratorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigGeneratorFactory(this: TransformInfoObjectConfigGeneratorFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformInfoObjectConfigGeneratorFactory]): TransformInfoObjectConfigGeneratorFactory {.discardable.} =
        return TransformInfoObjectConfigGeneratorFactory.instance

proc initTransformInfoObjectConfigGeneratorFactory*(this: TransformInfoObjectConfigGeneratorFactory) =
        this.initFieldsTransformInfoObjectConfigGeneratorFactory()
        discard

proc newTransformInfoObjectConfigGeneratorFactory*(): TransformInfoObjectConfigGeneratorFactory =
    result = jnewNamed(TransformInfoObjectConfigGeneratorFactory(), "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory")
    initTransformInfoObjectConfigGeneratorFactory(result)

method getInstance*(this: TransformInfoObjectConfigGeneratorFactory, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigGenerator {.discardable.} =
        var `type`: string = jCastString(transformInfoInterface.getObjectConfigInterface().getOutputTypeName())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(jstr("Generating Instance for type: ") & jstr(`type`), this, commonStrings.GET_INSTANCE)
        if (jIsNil(`type`)) or jCompareTo(`type`, InputOutputTypeData.getInstance().RESPONSE) == 0 or transformInfoInterface.isChild():
            return newBasicGenerator()
        elif jCompareTo(`type`, InputOutputTypeData.getInstance().FILE) == 0:
            return newStoreFileGenerator(transformInfoInterface)
        else:
            raise newJException("Exception", "No Such TransformInfoObjectConfigGenerator Type")

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectConfigGeneratorFactory() {.used.} =
        discard TransformInfoObjectConfigGeneratorFactory.getInstance()
        discard TransformInfoObjectConfigGeneratorFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectConfigGeneratorFactory*() =
        discard TransformInfoObjectConfigGeneratorFactory.instance


