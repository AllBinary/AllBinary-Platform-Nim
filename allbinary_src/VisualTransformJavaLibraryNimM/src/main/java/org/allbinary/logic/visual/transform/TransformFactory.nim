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
# package org.allbinary.logic.visual.transform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule

type
    TransformFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newTransformFactory*(): TransformFactory
proc initTransformFactory*(this: TransformFactory)
proc getInstance*(t: typedesc[TransformFactory]): TransformFactory {.discardable.}
method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, viewName: string, ownerTransformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.}
method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInterface {.base, discardable.}
method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.}

import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpFactory as TransformInfoHttpFactoryModule
export TransformInfoHttpFactoryModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoObjectFactory as TransformInfoObjectFactoryModule
export TransformInfoObjectFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransformFactory_instanceValue: TransformFactory
var TransformFactory_instanceSet = false
var TransformFactory_instanceFailed = false
proc instance*(t: typedesc[TransformFactory]): TransformFactory =
    if not TransformFactory_instanceSet:
        TransformFactory_instanceSet = true
        try:
            TransformFactory_instanceValue = newTransformFactory()
        except JException:
            TransformFactory_instanceFailed = true
            raise
    elif TransformFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformFactory")
    TransformFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformFactory(this: TransformFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[TransformFactory]): TransformFactory {.discardable.} =
        return TransformFactory.instance

proc initTransformFactory*(this: TransformFactory) =
        this.initFieldsTransformFactory()
        discard

proc newTransformFactory*(): TransformFactory =
    result = jnewNamed(TransformFactory(), "org.allbinary.logic.visual.transform.TransformFactory")
    initTransformFactory(result)

method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, viewName: string, ownerTransformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Creating Transform: ") & jstr(viewName), this, this.commonStrings.GET_INSTANCE)
            var ownerTransformInfoHttpInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(ownerTransformInfoInterface))
            var transformInfoEntity: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
            var transformInfoInterface: TransformInfoInterface = transformInfoEntity.get(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap(), ownerTransformInfoHttpInterface.getPageContext())
            if (jIsNil(transformInfoInterface)):
                raise newJException("Exception", jstr("No Such View In DB: ") & jstr(viewName))
            transformInfoInterface.setChild()
            let anyType: JObject = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Created Transform: ") & jstr(viewName), this, this.commonStrings.GET_INSTANCE)
            return TransformInterface(JObject(anyType))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            raise e

method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): TransformInterface {.base, discardable.} =
        try:
            let transformInfoData: TransformInfoData = TransformInfoData.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Creating Transform: ") & jstr(propertiesHashMap.get(transformInfoData.NAME)), this, this.commonStrings.GET_INSTANCE)
            let transformInfoEntity: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
            var transformInfoInterface: TransformInfoInterface = transformInfoEntity.get(jCastString(propertiesHashMap.get(transformInfoData.NAME)), propertiesHashMap, pageContext)
            if (not jIsNil(transformInfoInterface)):
                transformInfoInterface.override(propertiesHashMap)
                discard
            else:
                transformInfoInterface = TransformInfoInterface(JObject(TransformInfoHttpFactory.getInstance(propertiesHashMap, pageContext)))
            let anyType: JObject = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Created Transform: ") & jstr(propertiesHashMap.get(transformInfoData.NAME)), this, this.commonStrings.GET_INSTANCE)
            return TransformInterface(JObject(anyType))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Failed To Get Instance: ")
                stringBuffer.append(jCastString(propertiesHashMap.get(TransformInfoData.getInstance().NAME)))
                stringBuffer.append("->TransformFactory")
                this.logUtil.put(stringBuffer.toString(), this, this.commonStrings.GET_INSTANCE, e)
            raise e

method getInstance*(this: TransformFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Creating Transform: ") & jstr(transformInfoInterface.getName()), this, "getInstance(TransformInfoInterface)")
            let anyType: JObject = TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtil.putF(jstr("Created Transform: ") & jstr(transformInfoInterface.getName()), this, "getInstance(TransformInfoInterface)")
            return TransformInterface(JObject(anyType))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(TransformInfoInterface)", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformFactory() {.used.} =
        discard TransformFactory.getInstance()
        discard TransformFactory.instance


when defined(jClinits):
    proc jclinitTransformFactory*() =
        discard TransformFactory.instance


