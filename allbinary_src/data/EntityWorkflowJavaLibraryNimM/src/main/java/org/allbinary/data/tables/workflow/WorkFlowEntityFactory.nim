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
# package org.allbinary.data.tables.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/workflow/WorkFlowEntity as WorkFlowEntityModule
export WorkFlowEntityModule

type
    WorkFlowEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newWorkFlowEntityFactory*(): WorkFlowEntityFactory
proc initWorkFlowEntityFactory*(this: WorkFlowEntityFactory)
proc getInstance*(t: typedesc[WorkFlowEntityFactory]): WorkFlowEntityFactory {.discardable.}
method create2*(this: WorkFlowEntityFactory): WorkFlowEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var WorkFlowEntityFactory_instanceValue: WorkFlowEntityFactory
var WorkFlowEntityFactory_instanceSet = false
var WorkFlowEntityFactory_instanceFailed = false
proc instance*(t: typedesc[WorkFlowEntityFactory]): WorkFlowEntityFactory =
    if not WorkFlowEntityFactory_instanceSet:
        WorkFlowEntityFactory_instanceSet = true
        try:
            WorkFlowEntityFactory_instanceValue = newWorkFlowEntityFactory()
        except JException:
            WorkFlowEntityFactory_instanceFailed = true
            raise
    elif WorkFlowEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowEntityFactory")
    WorkFlowEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsWorkFlowEntityFactory(this: WorkFlowEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[WorkFlowEntityFactory]): WorkFlowEntityFactory {.discardable.} =
        return WorkFlowEntityFactory.instance

proc initWorkFlowEntityFactory*(this: WorkFlowEntityFactory) =
        this.initFieldsWorkFlowEntityFactory()
        discard

proc newWorkFlowEntityFactory*(): WorkFlowEntityFactory =
    result = jnewNamed(WorkFlowEntityFactory(), "org.allbinary.data.tables.workflow.WorkFlowEntityFactory")
    initWorkFlowEntityFactory(result)

method create2*(this: WorkFlowEntityFactory): WorkFlowEntity {.base, discardable.} =
        try:
            return newWorkFlowEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckWorkFlowEntityFactory() {.used.} =
        discard WorkFlowEntityFactory.getInstance()
        discard WorkFlowEntityFactory.instance


when defined(jClinits):
    proc jclinitWorkFlowEntityFactory*() =
        discard WorkFlowEntityFactory.instance


