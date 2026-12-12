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
    DbWorkFlowFactory* = ref object of JObject
        logUtil*: LogUtil

proc newDbWorkFlowFactory*(): DbWorkFlowFactory
proc initDbWorkFlowFactory*(this: DbWorkFlowFactory)
proc getInstance*(t: typedesc[DbWorkFlowFactory]): DbWorkFlowFactory {.discardable.}
method getInstance*(this: DbWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap): WorkFlowInterface {.base, discardable.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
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

var DbWorkFlowFactory_instanceValue: DbWorkFlowFactory
var DbWorkFlowFactory_instanceSet = false
var DbWorkFlowFactory_instanceFailed = false
proc instance*(t: typedesc[DbWorkFlowFactory]): DbWorkFlowFactory =
    if not DbWorkFlowFactory_instanceSet:
        DbWorkFlowFactory_instanceSet = true
        try:
            DbWorkFlowFactory_instanceValue = newDbWorkFlowFactory()
        except JException:
            DbWorkFlowFactory_instanceFailed = true
            raise
    elif DbWorkFlowFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DbWorkFlowFactory")
    DbWorkFlowFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsDbWorkFlowFactory(this: DbWorkFlowFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[DbWorkFlowFactory]): DbWorkFlowFactory {.discardable.} =
        return DbWorkFlowFactory.instance

proc initDbWorkFlowFactory*(this: DbWorkFlowFactory) =
        this.initFieldsDbWorkFlowFactory()
        discard

proc newDbWorkFlowFactory*(): DbWorkFlowFactory =
    result = jnewNamed(DbWorkFlowFactory(), "org.allbinary.logic.control.workflow.DbWorkFlowFactory")
    initDbWorkFlowFactory(result)

method getInstance*(this: DbWorkFlowFactory, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap): WorkFlowInterface {.base, discardable.} =
        try:
            let className: string = jCastString(hashMap.get(DynamicObjectData.NAME))
            let params: JArray[JObject] = newJArray[JObject](1, default(JObject))
            let classes: JArray[string] = newJArray[system.string](1, "")
            classes[0] = jClassName(hashMap)
            params[0] = JObject(JObject(hashMap))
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

when defined(jStaticCheck):
    proc jStaticCheckDbWorkFlowFactory() {.used.} =
        discard DbWorkFlowFactory.getInstance()
        discard DbWorkFlowFactory.instance


when defined(jClinits):
    proc jclinitDbWorkFlowFactory*() =
        discard DbWorkFlowFactory.instance


