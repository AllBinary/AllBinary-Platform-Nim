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
    CustomItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newCustomItemsRequestHelperFactory*(): CustomItemsRequestHelperFactory
proc initCustomItemsRequestHelperFactory*(this: CustomItemsRequestHelperFactory)
method getInstance*(this: CustomItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var CustomItemsRequestHelperFactory_CLASSNAMEValue: string
var CustomItemsRequestHelperFactory_CLASSNAMESet = false
var CustomItemsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[CustomItemsRequestHelperFactory]): string =
    if not CustomItemsRequestHelperFactory_CLASSNAMESet:
        CustomItemsRequestHelperFactory_CLASSNAMESet = true
        try:
            CustomItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.CustomItemsRequestHelper"
        except JException:
            CustomItemsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif CustomItemsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemsRequestHelperFactory")
    CustomItemsRequestHelperFactory_CLASSNAMEValue

var CustomItemsRequestHelperFactory_FACTORYNAMEValue: string
var CustomItemsRequestHelperFactory_FACTORYNAMESet = false
var CustomItemsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[CustomItemsRequestHelperFactory]): string =
    if not CustomItemsRequestHelperFactory_FACTORYNAMESet:
        CustomItemsRequestHelperFactory_FACTORYNAMESet = true
        try:
            CustomItemsRequestHelperFactory_FACTORYNAMEValue = "CustomItemsRequestHelperFactory"
        except JException:
            CustomItemsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif CustomItemsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemsRequestHelperFactory")
    CustomItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCustomItemsRequestHelperFactory*(this: CustomItemsRequestHelperFactory) =
        discard
        discard

proc newCustomItemsRequestHelperFactory*(): CustomItemsRequestHelperFactory =
    result = jnewNamed(CustomItemsRequestHelperFactory(), "admin.taghelpers.CustomItemsRequestHelperFactory")
    initCustomItemsRequestHelperFactory(result)

method getInstance*(this: CustomItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(CustomItemsRequestHelperFactory.FACTORYNAME, CustomItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

