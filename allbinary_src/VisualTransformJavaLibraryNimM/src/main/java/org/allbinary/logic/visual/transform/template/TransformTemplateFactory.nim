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
# package org.allbinary.logic.visual.transform.template

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/template/TransformTemplateInterface as TransformTemplateInterfaceModule
export TransformTemplateInterfaceModule

type
    TransformTemplateFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTransformTemplateFactory*(): TransformTemplateFactory
proc initTransformTemplateFactory*(this: TransformTemplateFactory)
proc getInstance*(t: typedesc[TransformTemplateFactory]): TransformTemplateFactory {.discardable.}
method getInstance*(this: TransformTemplateFactory, abeClientInformation: AbeClientInformationInterface, templateName: string, propertiesHashMap: HashMap, pageContext: PageContext): TransformTemplateInterface {.base, discardable.}

import org/allbinary/data/tables/transform/info/TransformInfoEntity as TransformInfoEntityModule
export TransformInfoEntityModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoObjectFactory as TransformInfoObjectFactoryModule
export TransformInfoObjectFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransformTemplateFactory_instanceValue: TransformTemplateFactory
var TransformTemplateFactory_instanceSet = false
var TransformTemplateFactory_instanceFailed = false
proc instance*(t: typedesc[TransformTemplateFactory]): TransformTemplateFactory =
    if not TransformTemplateFactory_instanceSet:
        TransformTemplateFactory_instanceSet = true
        try:
            TransformTemplateFactory_instanceValue = newTransformTemplateFactory()
        except JException:
            TransformTemplateFactory_instanceFailed = true
            raise
    elif TransformTemplateFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformTemplateFactory")
    TransformTemplateFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformTemplateFactory(this: TransformTemplateFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TransformTemplateFactory]): TransformTemplateFactory {.discardable.} =
        return TransformTemplateFactory.instance

proc initTransformTemplateFactory*(this: TransformTemplateFactory) =
        this.initFieldsTransformTemplateFactory()
        discard

proc newTransformTemplateFactory*(): TransformTemplateFactory =
    result = jnewNamed(TransformTemplateFactory(), "org.allbinary.logic.visual.transform.template.TransformTemplateFactory")
    initTransformTemplateFactory(result)

method getInstance*(this: TransformTemplateFactory, abeClientInformation: AbeClientInformationInterface, templateName: string, propertiesHashMap: HashMap, pageContext: PageContext): TransformTemplateInterface {.base, discardable.} =
        try:
            let transformInfoEntity: TransformInfoEntity = TransformInfoEntityBuilder.getInstance()
            let transformInfoInterface: TransformInfoInterface = transformInfoEntity.get(templateName, propertiesHashMap, pageContext)
            return TransformTemplateInterface(JObject(TransformInfoObjectFactory.getInstance().getInstance(abeClientInformation, transformInfoInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed To Get Instance"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(jstr(jstr(error) & jstr(templateName)) & jstr("->TemplateFactory"), this, "getInstance(viewName, HashMap, PageContext)", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckTransformTemplateFactory() {.used.} =
        discard TransformTemplateFactory.getInstance()
        discard TransformTemplateFactory.instance


when defined(jClinits):
    proc jclinitTransformTemplateFactory*() =
        discard TransformTemplateFactory.instance


