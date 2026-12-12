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
    CustomItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newCustomItemsHelperFactory*(): CustomItemsHelperFactory
proc initCustomItemsHelperFactory*(this: CustomItemsHelperFactory)
method getInstance*(this: CustomItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var CustomItemsHelperFactory_CLASSNAMEValue: string
var CustomItemsHelperFactory_CLASSNAMESet = false
var CustomItemsHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[CustomItemsHelperFactory]): string =
    if not CustomItemsHelperFactory_CLASSNAMESet:
        CustomItemsHelperFactory_CLASSNAMESet = true
        try:
            CustomItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.CustomItemsHelper"
        except JException:
            CustomItemsHelperFactory_CLASSNAMEFailed = true
            raise
    elif CustomItemsHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemsHelperFactory")
    CustomItemsHelperFactory_CLASSNAMEValue

var CustomItemsHelperFactory_FACTORYNAMEValue: string
var CustomItemsHelperFactory_FACTORYNAMESet = false
var CustomItemsHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[CustomItemsHelperFactory]): string =
    if not CustomItemsHelperFactory_FACTORYNAMESet:
        CustomItemsHelperFactory_FACTORYNAMESet = true
        try:
            CustomItemsHelperFactory_FACTORYNAMEValue = "CustomItemselperFactory"
        except JException:
            CustomItemsHelperFactory_FACTORYNAMEFailed = true
            raise
    elif CustomItemsHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CustomItemsHelperFactory")
    CustomItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCustomItemsHelperFactory*(this: CustomItemsHelperFactory) =
        discard
        discard

proc newCustomItemsHelperFactory*(): CustomItemsHelperFactory =
    result = jnewNamed(CustomItemsHelperFactory(), "admin.taghelpers.CustomItemsHelperFactory")
    initCustomItemsHelperFactory(result)

method getInstance*(this: CustomItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(CustomItemsHelperFactory.FACTORYNAME, CustomItemsHelperFactory.CLASSNAME, hashMap, pageContext)

