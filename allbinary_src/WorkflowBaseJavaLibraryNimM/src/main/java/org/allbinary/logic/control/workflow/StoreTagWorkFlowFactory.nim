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
import org/allbinary/logic/control/workflow/StoreWorkFlowInterface as StoreWorkFlowInterfaceModule
export StoreWorkFlowInterfaceModule

type
    StoreTagWorkFlowFactory* = ref object of JObject
        logUtil*: LogUtil

proc newStoreTagWorkFlowFactory*(): StoreTagWorkFlowFactory
proc initStoreTagWorkFlowFactory*(this: StoreTagWorkFlowFactory)
proc getInstance*(t: typedesc[StoreTagWorkFlowFactory]): StoreTagWorkFlowFactory {.discardable.}
method getInstance*(this: StoreTagWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): StoreWorkFlowInterface {.base, discardable.}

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

var StoreTagWorkFlowFactory_instanceValue: StoreTagWorkFlowFactory
var StoreTagWorkFlowFactory_instanceSet = false
var StoreTagWorkFlowFactory_instanceFailed = false
proc instance*(t: typedesc[StoreTagWorkFlowFactory]): StoreTagWorkFlowFactory =
    if not StoreTagWorkFlowFactory_instanceSet:
        StoreTagWorkFlowFactory_instanceSet = true
        try:
            StoreTagWorkFlowFactory_instanceValue = newStoreTagWorkFlowFactory()
        except JException:
            StoreTagWorkFlowFactory_instanceFailed = true
            raise
    elif StoreTagWorkFlowFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreTagWorkFlowFactory")
    StoreTagWorkFlowFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsStoreTagWorkFlowFactory(this: StoreTagWorkFlowFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[StoreTagWorkFlowFactory]): StoreTagWorkFlowFactory {.discardable.} =
        return StoreTagWorkFlowFactory.instance

proc initStoreTagWorkFlowFactory*(this: StoreTagWorkFlowFactory) =
        this.initFieldsStoreTagWorkFlowFactory()
        discard

proc newStoreTagWorkFlowFactory*(): StoreTagWorkFlowFactory =
    result = jnewNamed(StoreTagWorkFlowFactory(), "org.allbinary.logic.control.workflow.StoreTagWorkFlowFactory")
    initStoreTagWorkFlowFactory(result)

method getInstance*(this: StoreTagWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, propertiesHashMap: HashMap, pageContext: PageContext): StoreWorkFlowInterface {.base, discardable.} =
        try:
            var workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Creating WorkFlow: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(jClassName(StoreTagWorkFlowFactory.instance))
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.putF(stringBuffer.toString(), this, commonStrings.GET_INSTANCE)
            var params: JArray[JObject] = newJArray[JObject](2, default(JObject))
            var classes: JArray[string] = newJArray[system.string](2, "")
            classes[0] = jClassName(propertiesHashMap)
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = JObject(JObject(propertiesHashMap))
            params[1] = JObject(JObject(pageContext))
            return StoreWorkFlowInterface(JObject(AbeFactory.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params)))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    var workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Error Creating WorkFlow: ")
                    stringBuffer.append(workFlowClassName)
                    stringBuffer.append("->")
                    stringBuffer.append(jClassName(StoreTagWorkFlowFactory.instance))
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    var workFlowClassName: string = jCastString(propertiesHashMap.get(DynamicObjectData.NAME))
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Error Creating WorkFlow: ")
                    stringBuffer.append(workFlowClassName)
                    stringBuffer.append("->")
                    stringBuffer.append(jClassName(StoreTagWorkFlowFactory.instance))
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(stringBuffer.toString(), this, commonStrings.GET_INSTANCE, e)
                raise e

when defined(jStaticCheck):
    proc jStaticCheckStoreTagWorkFlowFactory() {.used.} =
        discard StoreTagWorkFlowFactory.getInstance()
        discard StoreTagWorkFlowFactory.instance


when defined(jClinits):
    proc jclinitStoreTagWorkFlowFactory*() =
        discard StoreTagWorkFlowFactory.instance


