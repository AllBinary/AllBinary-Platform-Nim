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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/TransformInterface as TransformInterfaceModule
export TransformInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfoObjectFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransformInfoObjectFactory*(): TransformInfoObjectFactory
proc initTransformInfoObjectFactory*(this: TransformInfoObjectFactory)
proc getInstance*(t: typedesc[TransformInfoObjectFactory]): TransformInfoObjectFactory {.discardable.}
method getInstance*(this: TransformInfoObjectFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransformInfoObjectFactory_instanceValue: TransformInfoObjectFactory
var TransformInfoObjectFactory_instanceSet = false
var TransformInfoObjectFactory_instanceFailed = false
proc instance*(t: typedesc[TransformInfoObjectFactory]): TransformInfoObjectFactory =
    if not TransformInfoObjectFactory_instanceSet:
        TransformInfoObjectFactory_instanceSet = true
        try:
            TransformInfoObjectFactory_instanceValue = newTransformInfoObjectFactory()
        except JException:
            TransformInfoObjectFactory_instanceFailed = true
            raise
    elif TransformInfoObjectFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoObjectFactory")
    TransformInfoObjectFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformInfoObjectFactory(this: TransformInfoObjectFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformInfoObjectFactory]): TransformInfoObjectFactory {.discardable.} =
        return TransformInfoObjectFactory.instance

proc initTransformInfoObjectFactory*(this: TransformInfoObjectFactory) =
        this.initFieldsTransformInfoObjectFactory()
        discard

proc newTransformInfoObjectFactory*(): TransformInfoObjectFactory =
    result = jnewNamed(TransformInfoObjectFactory(), "org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory")
    initTransformInfoObjectFactory(result)

method getInstance*(this: TransformInfoObjectFactory, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): TransformInterface {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.putF(jstr("Creating View: ") & jstr(transformInfoInterface.getName()), this, commonStrings.GET_INSTANCE)
            var params: JArray[JObject] = newJArray[JObject](1, default(JObject))
            var classes: JArray[string] = newJArray[system.string](1, "")
            classes[0] = "TransformInfoInterface"
            params[0] = JObject(JObject(transformInfoInterface))
            let anyType: TransformInterface = TransformInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface.getObjectFile(), classes, params)))
            if (jIsNil(anyType)):
                if (not jIsNil(transformInfoInterface)):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("\nNo Such View Name: ")
                    stringBuffer.append(transformInfoInterface.getName())
                    stringBuffer.append("\nNo Such View Object: ")
                    stringBuffer.append(transformInfoInterface.getObjectFile())
                    raise newJException("Exception", stringBuffer.toString())
                else:
                    raise newJException("Exception", "No Such View Object since transformInfo is null")
            return anyType
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                var error: string = "Failed To Get Instance: "
                if (not jIsNil(transformInfoInterface)):
                    error = jstr(error) & jstr(transformInfoInterface.getName())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e)
                raise e
            else:
                let e = jexception
                var error: string = "Failed To Get Instance: "
                if (not jIsNil(transformInfoInterface)):
                    error = jstr(error) & jstr(transformInfoInterface.getName())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e)
                raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformInfoObjectFactory() {.used.} =
        discard TransformInfoObjectFactory.getInstance()
        discard TransformInfoObjectFactory.instance


when defined(jClinits):
    proc jclinitTransformInfoObjectFactory*() =
        discard TransformInfoObjectFactory.instance


