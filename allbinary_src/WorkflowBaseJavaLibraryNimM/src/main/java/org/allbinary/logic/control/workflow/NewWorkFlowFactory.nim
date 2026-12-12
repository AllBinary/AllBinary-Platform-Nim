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
    NewWorkFlowFactory* = ref object of JObject
        logUtil*: LogUtil

proc newNewWorkFlowFactory*(): NewWorkFlowFactory
proc initNewWorkFlowFactory*(this: NewWorkFlowFactory)
proc getInstance*(t: typedesc[NewWorkFlowFactory]): NewWorkFlowFactory {.discardable.}
method getInstance*(this: NewWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.base, discardable.}
method getInstance*(this: NewWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, className: string): WorkFlowInterface {.base, discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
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
import org/allbinary/logic/control/workflow/WorkFlowWrapper as WorkFlowWrapperModule
export WorkFlowWrapperModule

var NewWorkFlowFactory_instanceValue: NewWorkFlowFactory
var NewWorkFlowFactory_instanceSet = false
var NewWorkFlowFactory_instanceFailed = false
proc instance*(t: typedesc[NewWorkFlowFactory]): NewWorkFlowFactory =
    if not NewWorkFlowFactory_instanceSet:
        NewWorkFlowFactory_instanceSet = true
        try:
            NewWorkFlowFactory_instanceValue = newNewWorkFlowFactory()
        except JException:
            NewWorkFlowFactory_instanceFailed = true
            raise
    elif NewWorkFlowFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NewWorkFlowFactory")
    NewWorkFlowFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsNewWorkFlowFactory(this: NewWorkFlowFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[NewWorkFlowFactory]): NewWorkFlowFactory {.discardable.} =
        return NewWorkFlowFactory.instance

proc initNewWorkFlowFactory*(this: NewWorkFlowFactory) =
        this.initFieldsNewWorkFlowFactory()
        discard

proc newNewWorkFlowFactory*(): NewWorkFlowFactory =
    result = jnewNamed(NewWorkFlowFactory(), "org.allbinary.logic.control.workflow.NewWorkFlowFactory")
    initNewWorkFlowFactory(result)

method getInstance*(this: NewWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.base, discardable.} =
        try:
            let className: string = jCastString(hashMap.get(DynamicObjectData.NAME))
            let params: JArray[JObject] = newJArray[JObject](2, default(JObject))
            let classes: JArray[string] = newJArray[system.string](2, "")
            classes[0] = jClassName(hashMap)
            classes[1] = AbeFactory.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = JObject(JObject(hashMap))
            params[1] = JObject(JObject(pageContext))
            let anyType: JObject = AbeFactory.getInstance().getInstance(abeClientInformation, className, classes, params)
            return WorkFlowInterface(JObject(newWorkFlowWrapper(anyType)))
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e)
                raise e

method getInstance*(this: NewWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, className: string): WorkFlowInterface {.base, discardable.} =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            if (not jIsNil(className)) and jCompareTo(className, stringUtil.EMPTY_STRING) != 0:
                let anyType: JObject = AbeFactory.getInstance().getInstance(abeClientInformation, className, nil, nil)
                return WorkFlowInterface(JObject(newWorkFlowWrapper(anyType)))
            else:
                raise newJException("Exception", "No WorkFlow ClassName")
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                    let commonStrings: CommonStrings = CommonStrings.getInstance()
                    this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
                raise e

when defined(jStaticCheck):
    proc jStaticCheckNewWorkFlowFactory() {.used.} =
        discard NewWorkFlowFactory.getInstance()
        discard NewWorkFlowFactory.instance


when defined(jClinits):
    proc jclinitNewWorkFlowFactory*() =
        discard NewWorkFlowFactory.instance


