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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    StoreTagWorkFlowHelperFactory* = ref object of TagHelperFactoryInterface

proc newStoreTagWorkFlowHelperFactory*(): StoreTagWorkFlowHelperFactory
proc initStoreTagWorkFlowHelperFactory*(this: StoreTagWorkFlowHelperFactory)
method getInstance*(this: StoreTagWorkFlowHelperFactory, propertiesHashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StoreTagWorkFlowHelperFactory_CLASSNAMEValue: string
var StoreTagWorkFlowHelperFactory_CLASSNAMESet = false
var StoreTagWorkFlowHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[StoreTagWorkFlowHelperFactory]): string =
    if not StoreTagWorkFlowHelperFactory_CLASSNAMESet:
        StoreTagWorkFlowHelperFactory_CLASSNAMESet = true
        try:
            StoreTagWorkFlowHelperFactory_CLASSNAMEValue = "taghelpers.StoreTagWorkFlowHelper"
        except JException:
            StoreTagWorkFlowHelperFactory_CLASSNAMEFailed = true
            raise
    elif StoreTagWorkFlowHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreTagWorkFlowHelperFactory")
    StoreTagWorkFlowHelperFactory_CLASSNAMEValue

var StoreTagWorkFlowHelperFactory_FACTORYNAMEValue: string
var StoreTagWorkFlowHelperFactory_FACTORYNAMESet = false
var StoreTagWorkFlowHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[StoreTagWorkFlowHelperFactory]): string =
    if not StoreTagWorkFlowHelperFactory_FACTORYNAMESet:
        StoreTagWorkFlowHelperFactory_FACTORYNAMESet = true
        try:
            StoreTagWorkFlowHelperFactory_FACTORYNAMEValue = "taghelpers.StoreTagWorkFlowHelperFactory"
        except JException:
            StoreTagWorkFlowHelperFactory_FACTORYNAMEFailed = true
            raise
    elif StoreTagWorkFlowHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreTagWorkFlowHelperFactory")
    StoreTagWorkFlowHelperFactory_FACTORYNAMEValue

import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initStoreTagWorkFlowHelperFactory*(this: StoreTagWorkFlowHelperFactory) =
        discard
        discard

proc newStoreTagWorkFlowHelperFactory*(): StoreTagWorkFlowHelperFactory =
    result = jnewNamed(StoreTagWorkFlowHelperFactory(), "taghelpers.StoreTagWorkFlowHelperFactory")
    initStoreTagWorkFlowHelperFactory(result)

method getInstance*(this: StoreTagWorkFlowHelperFactory, propertiesHashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StoreTagWorkFlowHelperFactory.FACTORYNAME, StoreTagWorkFlowHelperFactory.CLASSNAME, propertiesHashMap, pageContext)

