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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    WorkFlowRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newWorkFlowRequestHelperFactory*(): WorkFlowRequestHelperFactory
proc initWorkFlowRequestHelperFactory*(this: WorkFlowRequestHelperFactory)
method getInstance*(this: WorkFlowRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var WorkFlowRequestHelperFactory_CLASSNAMEValue: string
var WorkFlowRequestHelperFactory_CLASSNAMESet = false
var WorkFlowRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[WorkFlowRequestHelperFactory]): string =
    if not WorkFlowRequestHelperFactory_CLASSNAMESet:
        WorkFlowRequestHelperFactory_CLASSNAMESet = true
        try:
            WorkFlowRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.WorkFlowHelper"
        except JException:
            WorkFlowRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif WorkFlowRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowRequestHelperFactory")
    WorkFlowRequestHelperFactory_CLASSNAMEValue

var WorkFlowRequestHelperFactory_FACTORYNAMEValue: string
var WorkFlowRequestHelperFactory_FACTORYNAMESet = false
var WorkFlowRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[WorkFlowRequestHelperFactory]): string =
    if not WorkFlowRequestHelperFactory_FACTORYNAMESet:
        WorkFlowRequestHelperFactory_FACTORYNAMESet = true
        try:
            WorkFlowRequestHelperFactory_FACTORYNAMEValue = "WorkFlowHelperFactory"
        except JException:
            WorkFlowRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif WorkFlowRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowRequestHelperFactory")
    WorkFlowRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initWorkFlowRequestHelperFactory*(this: WorkFlowRequestHelperFactory) =
        discard
        discard

proc newWorkFlowRequestHelperFactory*(): WorkFlowRequestHelperFactory =
    result = jnewNamed(WorkFlowRequestHelperFactory(), "admin.taghelpers.WorkFlowRequestHelperFactory")
    initWorkFlowRequestHelperFactory(result)

method getInstance*(this: WorkFlowRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(WorkFlowRequestHelperFactory.FACTORYNAME, WorkFlowRequestHelperFactory.CLASSNAME, hashMap, pageContext)

