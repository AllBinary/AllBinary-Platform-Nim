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
    BasicGroupItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasicGroupItemsHelperFactory*(): BasicGroupItemsHelperFactory
proc initBasicGroupItemsHelperFactory*(this: BasicGroupItemsHelperFactory)
method getInstance*(this: BasicGroupItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasicGroupItemsHelperFactory_CLASSNAMEValue: string
var BasicGroupItemsHelperFactory_CLASSNAMESet = false
var BasicGroupItemsHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasicGroupItemsHelperFactory]): string =
    if not BasicGroupItemsHelperFactory_CLASSNAMESet:
        BasicGroupItemsHelperFactory_CLASSNAMESet = true
        try:
            BasicGroupItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasicGroupItemsHelper"
        except JException:
            BasicGroupItemsHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasicGroupItemsHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemsHelperFactory")
    BasicGroupItemsHelperFactory_CLASSNAMEValue

var BasicGroupItemsHelperFactory_FACTORYNAMEValue: string
var BasicGroupItemsHelperFactory_FACTORYNAMESet = false
var BasicGroupItemsHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasicGroupItemsHelperFactory]): string =
    if not BasicGroupItemsHelperFactory_FACTORYNAMESet:
        BasicGroupItemsHelperFactory_FACTORYNAMESet = true
        try:
            BasicGroupItemsHelperFactory_FACTORYNAMEValue = "BasicGroupItemsHelperFactory"
        except JException:
            BasicGroupItemsHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasicGroupItemsHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemsHelperFactory")
    BasicGroupItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasicGroupItemsHelperFactory*(this: BasicGroupItemsHelperFactory) =
        discard
        discard

proc newBasicGroupItemsHelperFactory*(): BasicGroupItemsHelperFactory =
    result = jnewNamed(BasicGroupItemsHelperFactory(), "admin.taghelpers.BasicGroupItemsHelperFactory")
    initBasicGroupItemsHelperFactory(result)

method getInstance*(this: BasicGroupItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasicGroupItemsHelperFactory.FACTORYNAME, BasicGroupItemsHelperFactory.CLASSNAME, hashMap, pageContext)

