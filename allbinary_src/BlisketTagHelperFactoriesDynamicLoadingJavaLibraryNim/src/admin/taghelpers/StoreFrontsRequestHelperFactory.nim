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
    StoreFrontsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newStoreFrontsRequestHelperFactory*(): StoreFrontsRequestHelperFactory
proc initStoreFrontsRequestHelperFactory*(this: StoreFrontsRequestHelperFactory)
method getInstance*(this: StoreFrontsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var StoreFrontsRequestHelperFactory_CLASSNAMEValue: string
var StoreFrontsRequestHelperFactory_CLASSNAMESet = false
var StoreFrontsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[StoreFrontsRequestHelperFactory]): string =
    if not StoreFrontsRequestHelperFactory_CLASSNAMESet:
        StoreFrontsRequestHelperFactory_CLASSNAMESet = true
        try:
            StoreFrontsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.StoreFrontsRequestHelper"
        except JException:
            StoreFrontsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif StoreFrontsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsRequestHelperFactory")
    StoreFrontsRequestHelperFactory_CLASSNAMEValue

var StoreFrontsRequestHelperFactory_FACTORYNAMEValue: string
var StoreFrontsRequestHelperFactory_FACTORYNAMESet = false
var StoreFrontsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[StoreFrontsRequestHelperFactory]): string =
    if not StoreFrontsRequestHelperFactory_FACTORYNAMESet:
        StoreFrontsRequestHelperFactory_FACTORYNAMESet = true
        try:
            StoreFrontsRequestHelperFactory_FACTORYNAMEValue = "StoreFrontsRequestHelperFactory"
        except JException:
            StoreFrontsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif StoreFrontsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFrontsRequestHelperFactory")
    StoreFrontsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initStoreFrontsRequestHelperFactory*(this: StoreFrontsRequestHelperFactory) =
        discard
        discard

proc newStoreFrontsRequestHelperFactory*(): StoreFrontsRequestHelperFactory =
    result = jnewNamed(StoreFrontsRequestHelperFactory(), "admin.taghelpers.StoreFrontsRequestHelperFactory")
    initStoreFrontsRequestHelperFactory(result)

method getInstance*(this: StoreFrontsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(StoreFrontsRequestHelperFactory.FACTORYNAME, StoreFrontsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

