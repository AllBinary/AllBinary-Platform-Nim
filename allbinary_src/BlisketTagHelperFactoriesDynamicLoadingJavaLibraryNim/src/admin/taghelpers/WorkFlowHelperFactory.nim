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
    WorkFlowHelperFactory* = ref object of TagHelperFactoryInterface

proc newWorkFlowHelperFactory*(): WorkFlowHelperFactory
proc initWorkFlowHelperFactory*(this: WorkFlowHelperFactory)
method getInstance*(this: WorkFlowHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var WorkFlowHelperFactory_CLASSNAMEValue: string
var WorkFlowHelperFactory_CLASSNAMESet = false
var WorkFlowHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[WorkFlowHelperFactory]): string =
    if not WorkFlowHelperFactory_CLASSNAMESet:
        WorkFlowHelperFactory_CLASSNAMESet = true
        try:
            WorkFlowHelperFactory_CLASSNAMEValue = "admin.taghelpers.WorkFlowHelper"
        except JException:
            WorkFlowHelperFactory_CLASSNAMEFailed = true
            raise
    elif WorkFlowHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowHelperFactory")
    WorkFlowHelperFactory_CLASSNAMEValue

var WorkFlowHelperFactory_FACTORYNAMEValue: string
var WorkFlowHelperFactory_FACTORYNAMESet = false
var WorkFlowHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[WorkFlowHelperFactory]): string =
    if not WorkFlowHelperFactory_FACTORYNAMESet:
        WorkFlowHelperFactory_FACTORYNAMESet = true
        try:
            WorkFlowHelperFactory_FACTORYNAMEValue = "WorkFlowHelperFactory"
        except JException:
            WorkFlowHelperFactory_FACTORYNAMEFailed = true
            raise
    elif WorkFlowHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class WorkFlowHelperFactory")
    WorkFlowHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initWorkFlowHelperFactory*(this: WorkFlowHelperFactory) =
        discard
        discard

proc newWorkFlowHelperFactory*(): WorkFlowHelperFactory =
    result = jnewNamed(WorkFlowHelperFactory(), "admin.taghelpers.WorkFlowHelperFactory")
    initWorkFlowHelperFactory(result)

method getInstance*(this: WorkFlowHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(WorkFlowHelperFactory.FACTORYNAME, WorkFlowHelperFactory.CLASSNAME, hashMap, pageContext)

