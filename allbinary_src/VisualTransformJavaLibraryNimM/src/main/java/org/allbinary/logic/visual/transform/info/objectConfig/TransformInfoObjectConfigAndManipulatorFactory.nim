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
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactoryBase as TransformInfoObjectConfigAndManipulatorFactoryBaseModule
export TransformInfoObjectConfigAndManipulatorFactoryBaseModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule

type
    TransformInfoObjectConfigAndManipulatorFactory* = ref object of TransformInfoObjectConfigAndManipulatorFactoryBase
        logUtil*: LogUtil

proc newTransformInfoObjectConfigAndManipulatorFactory*(): TransformInfoObjectConfigAndManipulatorFactory
proc initTransformInfoObjectConfigAndManipulatorFactory*(this: TransformInfoObjectConfigAndManipulatorFactory)
proc getInstance*(t: typedesc[TransformInfoObjectConfigAndManipulatorFactory]): TransformInfoObjectConfigAndManipulatorFactory {.discardable.}
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.discardable.}
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigInterface {.discardable.}
method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfigInterface {.discardable.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigData as TransformInfoObjectConfigDataModule
export TransformInfoObjectConfigDataModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule
import org/allbinary/logic/visual/transform/info/objectConfig/GenericStoreTransformInfoObjectConfig as GenericStoreTransformInfoObjectConfigModule
export GenericStoreTransformInfoObjectConfigModule

var TransformInfoObjectConfigAndManipulatorFactory_instanceValue: TransformInfoObjectConfigAndManipulatorFactory
var TransformInfoObjectConfigAndManipulatorFactory_instanceSet = false
var TransformInfoObjectConfigAndManipulatorFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectConfigAndManipulatorFactory]): TransformInfoObjectConfigAndManipulatorFactory =
    if not TransformInfoObjectConfigAndManipulatorFactory_instanceSet:
        TransformInfoObjectConfigAndManipulatorFactory_instanceSet = true
        try:
            TransformInfoObjectConfigAndManipulatorFactory_instanceValue = newTransformInfoObjectConfigAndManipulatorFactory()
        except JException:
            TransformInfoObjectConfigAndManipulatorFactory_instanceFailed = true
            raise
    elif TransformInfoObjectConfigAndManipulatorFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectConfigAndManipulatorFactory")
    TransformInfoObjectConfigAndManipulatorFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectConfigAndManipulatorFactory(this: TransformInfoObjectConfigAndManipulatorFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformInfoObjectConfigAndManipulatorFactory]): TransformInfoObjectConfigAndManipulatorFactory {.discardable.} =
        return TransformInfoObjectConfigAndManipulatorFactory.instance

proc initTransformInfoObjectConfigAndManipulatorFactory*(this: TransformInfoObjectConfigAndManipulatorFactory) =
        initTransformInfoObjectConfigAndManipulatorFactoryBase(this)
        this.initFieldsTransformInfoObjectConfigAndManipulatorFactory()
        discard

proc newTransformInfoObjectConfigAndManipulatorFactory*(): TransformInfoObjectConfigAndManipulatorFactory =
    result = jnewNamed(TransformInfoObjectConfigAndManipulatorFactory(), "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory")
    initTransformInfoObjectConfigAndManipulatorFactory(result)

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, objectConfigFileAbPath: AbPath): TransformInfoObjectConfigInterface {.discardable.} =
        try:
            var data: string = newCryptFileReader(TransformInfoObjectConfigData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectConfigData.getInstance().ENCRYPTED_EXTENSION).get(objectConfigFileAbPath)
            return this.getInstance(abeClientInformation, transformInfoInterface, DomDocumentHelper.create(data))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put("Could Not Load Object Config", TransformInfoObjectConfigAndManipulatorFactory.getInstance(), this.commonStrings.GET_INSTANCE, e)
            raise e

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigInterface {.discardable.} =
        try:
            var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if (not jIsNil(transformInfoInterface)) and (not stringValidationUtil.isEmpty(transformInfoInterface.getStoreName())):
                return TransformInfoObjectConfigInterface(JObject(newGenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface)))
            else:
                return TransformInfoObjectConfigInterface(JObject(newTransformInfoObjectConfig(transformInfoInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed To Get Instance: "
            if (not jIsNil(transformInfoInterface)):
                error = jstr(error) & jstr(transformInfoInterface.getName())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), this.commonStrings.GET_INSTANCE, e)
            raise e

method getInstance*(this: TransformInfoObjectConfigAndManipulatorFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface, document: Document): TransformInfoObjectConfigInterface {.discardable.} =
        try:
            var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if (not jIsNil(transformInfoInterface)) and (not stringValidationUtil.isEmpty(transformInfoInterface.getStoreName())):
                return TransformInfoObjectConfigInterface(JObject(newGenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface, document)))
            else:
                return TransformInfoObjectConfigInterface(JObject(newTransformInfoObjectConfig(transformInfoInterface, document)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed To Get Instance: "
            if (not jIsNil(transformInfoInterface)):
                error = jstr(error) & jstr(transformInfoInterface.getName())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, TransformInfoObjectConfigAndManipulatorFactory.getInstance(), "getInstance(document)", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectConfigAndManipulatorFactory() {.used.} =
        discard TransformInfoObjectConfigAndManipulatorFactory.getInstance()
        discard TransformInfoObjectConfigAndManipulatorFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectConfigAndManipulatorFactory*() =
        discard TransformInfoObjectConfigAndManipulatorFactory.instance


when declared(newTransformInfoObjectConfigAndManipulatorFactoryHook0):
    newTransformInfoObjectConfigAndManipulatorFactoryHook0 = proc (): TransformInfoObjectConfigAndManipulatorFactoryBase = newTransformInfoObjectConfigAndManipulatorFactory()

