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
    StoreFrontHelperFactory* = ref object of TagHelperFactoryInterface

proc newStoreFrontHelperFactory*(): StoreFrontHelperFactory
proc initStoreFrontHelperFactory*(this: StoreFrontHelperFactory)
method getInstance*(this: StoreFrontHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StoreFrontHelperFactory_CLASSNAMEValue: string
var StoreFrontHelperFactory_CLASSNAMESet = false
var StoreFrontHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[StoreFrontHelperFactory]): string =
    if not StoreFrontHelperFactory_CLASSNAMESet:
        StoreFrontHelperFactory_CLASSNAMESet = true
        try:
            StoreFrontHelperFactory_CLASSNAMEValue = "admin.taghelpers.StoreFrontHelper"
        except JException:
            StoreFrontHelperFactory_CLASSNAMEFailed = true
            raise
    elif StoreFrontHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontHelperFactory")
    StoreFrontHelperFactory_CLASSNAMEValue

var StoreFrontHelperFactory_FACTORYNAMEValue: string
var StoreFrontHelperFactory_FACTORYNAMESet = false
var StoreFrontHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[StoreFrontHelperFactory]): string =
    if not StoreFrontHelperFactory_FACTORYNAMESet:
        StoreFrontHelperFactory_FACTORYNAMESet = true
        try:
            StoreFrontHelperFactory_FACTORYNAMEValue = "StoreFrontHelperFactory"
        except JException:
            StoreFrontHelperFactory_FACTORYNAMEFailed = true
            raise
    elif StoreFrontHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontHelperFactory")
    StoreFrontHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStoreFrontHelperFactory*(this: StoreFrontHelperFactory) =
        discard
        discard

proc newStoreFrontHelperFactory*(): StoreFrontHelperFactory =
    result = jnewNamed(StoreFrontHelperFactory(), "admin.taghelpers.StoreFrontHelperFactory")
    initStoreFrontHelperFactory(result)

method getInstance*(this: StoreFrontHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StoreFrontHelperFactory.FACTORYNAME, StoreFrontHelperFactory.CLASSNAME, hashMap, pageContext)

