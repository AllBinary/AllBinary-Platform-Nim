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
# package org.allbinary.logic.visual.transform.info.objectConfig

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformInfoObjectConfigNoManipulationFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransformInfoObjectConfigNoManipulationFactory*(): TransformInfoObjectConfigNoManipulationFactory
proc initTransformInfoObjectConfigNoManipulationFactory*(this: TransformInfoObjectConfigNoManipulationFactory)
proc getInstance*(t: typedesc[TransformInfoObjectConfigNoManipulationFactory]): TransformInfoObjectConfigNoManipulationFactory {.discardable.}
method getInstance*(this: TransformInfoObjectConfigNoManipulationFactory, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.base, discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule

var TransformInfoObjectConfigNoManipulationFactory_instanceValue: TransformInfoObjectConfigNoManipulationFactory
var TransformInfoObjectConfigNoManipulationFactory_instanceSet = false
var TransformInfoObjectConfigNoManipulationFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectConfigNoManipulationFactory]): TransformInfoObjectConfigNoManipulationFactory =
    if not TransformInfoObjectConfigNoManipulationFactory_instanceSet:
        TransformInfoObjectConfigNoManipulationFactory_instanceSet = true
        try:
            TransformInfoObjectConfigNoManipulationFactory_instanceValue = newTransformInfoObjectConfigNoManipulationFactory()
        except JException:
            TransformInfoObjectConfigNoManipulationFactory_instanceFailed = true
            raise
    elif TransformInfoObjectConfigNoManipulationFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectConfigNoManipulationFactory")
    TransformInfoObjectConfigNoManipulationFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigNoManipulationFactory(this: TransformInfoObjectConfigNoManipulationFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformInfoObjectConfigNoManipulationFactory]): TransformInfoObjectConfigNoManipulationFactory {.discardable.} =
        return TransformInfoObjectConfigNoManipulationFactory.instance

proc initTransformInfoObjectConfigNoManipulationFactory*(this: TransformInfoObjectConfigNoManipulationFactory) =
        this.initFieldsTransformInfoObjectConfigNoManipulationFactory()
        discard

proc newTransformInfoObjectConfigNoManipulationFactory*(): TransformInfoObjectConfigNoManipulationFactory =
    result = jnewNamed(TransformInfoObjectConfigNoManipulationFactory(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigNoManipulationFactory")
    initTransformInfoObjectConfigNoManipulationFactory(result)

method getInstance*(this: TransformInfoObjectConfigNoManipulationFactory, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.base, discardable.} =
        try:
            let transformInfoObjectConfigData: TransformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance()
            var data: string = newCryptFileReader(transformInfoObjectConfigData.UNCRYPTED_EXTENSION, transformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath)
            return newTransformInfoObjectConfig(transformInfoInterface, DomDocumentHelper.create(data))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Could Not Load Object Config", this, commonStrings.GET_INSTANCE, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectConfigNoManipulationFactory() {.used.} =
        discard TransformInfoObjectConfigNoManipulationFactory.getInstance()
        discard TransformInfoObjectConfigNoManipulationFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectConfigNoManipulationFactory*() =
        discard TransformInfoObjectConfigNoManipulationFactory.instance


