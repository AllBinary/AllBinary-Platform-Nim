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
# package org.allbinary.logic.control.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule

type
    TagWorkFlowFactory* = ref object of JObject
        logUtil*: LogUtil

proc newTagWorkFlowFactory*(): TagWorkFlowFactory
proc initTagWorkFlowFactory*(this: TagWorkFlowFactory)
proc getInstance*(t: typedesc[TagWorkFlowFactory]): TagWorkFlowFactory {.discardable.}
method getInstance*(this: TagWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.base, discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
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

var TagWorkFlowFactory_instanceValue: TagWorkFlowFactory
var TagWorkFlowFactory_instanceSet = false
var TagWorkFlowFactory_instanceFailed = false
proc instance*(t: typedesc[TagWorkFlowFactory]): TagWorkFlowFactory =
    if not TagWorkFlowFactory_instanceSet:
        TagWorkFlowFactory_instanceSet = true
        try:
            TagWorkFlowFactory_instanceValue = newTagWorkFlowFactory()
        except JException:
            TagWorkFlowFactory_instanceFailed = true
            raise
    elif TagWorkFlowFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TagWorkFlowFactory")
    TagWorkFlowFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTagWorkFlowFactory(this: TagWorkFlowFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[TagWorkFlowFactory]): TagWorkFlowFactory {.discardable.} =
        return TagWorkFlowFactory.instance

proc initTagWorkFlowFactory*(this: TagWorkFlowFactory) =
        this.initFieldsTagWorkFlowFactory()
        discard

proc newTagWorkFlowFactory*(): TagWorkFlowFactory =
    result = jnewNamed(TagWorkFlowFactory(), "org.allbinary.logic.control.workflow.TagWorkFlowFactory")
    initTagWorkFlowFactory(result)

method getInstance*(this: TagWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.base, discardable.} =
        try:
            let workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
            let params: JArray[JObject] = newJArray[JObject](2, default(JObject))
            let classes: JArray[string] = newJArray[system.string](2, "")
            classes[0] = jClassName(propertiesHashMap)
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = JObject(JObject(propertiesHashMap))
            params[1] = JObject(JObject(pageContext))
            return WorkFlowInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params)))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
                    let stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Failed To Get Instance: ")
                    stringBuffer.append(workFlowClassName)
                    stringBuffer.append("->")
                    stringBuffer.append(jClassName(TagWorkFlowFactory.instance))
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
                    let stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Failed To Get Instance: ")
                    stringBuffer.append(workFlowClassName)
                    stringBuffer.append("->")
                    stringBuffer.append(jClassName(TagWorkFlowFactory.instance))
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e)
                raise e

when defined(jStaticCheck):
    proc jStaticCheckTagWorkFlowFactory() {.used.} =
        discard TagWorkFlowFactory.getInstance()
        discard TagWorkFlowFactory.instance


when defined(jClinits):
    proc jclinitTagWorkFlowFactory*() =
        discard TagWorkFlowFactory.instance


