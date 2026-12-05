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
proc CLASSNAME*(t: typedesc[CustomItemsHelperFactory]): string =
    if not CustomItemsHelperFactory_CLASSNAMESet:
        CustomItemsHelperFactory_CLASSNAMESet = true
        CustomItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.CustomItemsHelper"
    CustomItemsHelperFactory_CLASSNAMEValue

var CustomItemsHelperFactory_FACTORYNAMEValue: string
var CustomItemsHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[CustomItemsHelperFactory]): string =
    if not CustomItemsHelperFactory_FACTORYNAMESet:
        CustomItemsHelperFactory_FACTORYNAMESet = true
        CustomItemsHelperFactory_FACTORYNAMEValue = "CustomItemselperFactory"
    CustomItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCustomItemsHelperFactory*(this: CustomItemsHelperFactory) =
        discard
        discard

proc newCustomItemsHelperFactory*(): CustomItemsHelperFactory =
    result = CustomItemsHelperFactory()
    initCustomItemsHelperFactory(result)

method getInstance*(this: CustomItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(CustomItemsHelperFactory.FACTORYNAME, CustomItemsHelperFactory.CLASSNAME, hashMap, pageContext)

