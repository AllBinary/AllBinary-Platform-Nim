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
    BasicGroupItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasicGroupItemsRequestHelperFactory*(): BasicGroupItemsRequestHelperFactory
proc initBasicGroupItemsRequestHelperFactory*(this: BasicGroupItemsRequestHelperFactory)
method getInstance*(this: BasicGroupItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasicGroupItemsRequestHelperFactory_CLASSNAMEValue: string
var BasicGroupItemsRequestHelperFactory_CLASSNAMESet = false
var BasicGroupItemsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasicGroupItemsRequestHelperFactory]): string =
    if not BasicGroupItemsRequestHelperFactory_CLASSNAMESet:
        BasicGroupItemsRequestHelperFactory_CLASSNAMESet = true
        try:
            BasicGroupItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasicGroupItemsRequestHelper"
        except JException:
            BasicGroupItemsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasicGroupItemsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemsRequestHelperFactory")
    BasicGroupItemsRequestHelperFactory_CLASSNAMEValue

var BasicGroupItemsRequestHelperFactory_FACTORYNAMEValue: string
var BasicGroupItemsRequestHelperFactory_FACTORYNAMESet = false
var BasicGroupItemsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasicGroupItemsRequestHelperFactory]): string =
    if not BasicGroupItemsRequestHelperFactory_FACTORYNAMESet:
        BasicGroupItemsRequestHelperFactory_FACTORYNAMESet = true
        try:
            BasicGroupItemsRequestHelperFactory_FACTORYNAMEValue = "BasicGroupItemsRequestHelperFactory"
        except JException:
            BasicGroupItemsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasicGroupItemsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicGroupItemsRequestHelperFactory")
    BasicGroupItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasicGroupItemsRequestHelperFactory*(this: BasicGroupItemsRequestHelperFactory) =
        discard
        discard

proc newBasicGroupItemsRequestHelperFactory*(): BasicGroupItemsRequestHelperFactory =
    result = jnewNamed(BasicGroupItemsRequestHelperFactory(), "admin.taghelpers.BasicGroupItemsRequestHelperFactory")
    initBasicGroupItemsRequestHelperFactory(result)

method getInstance*(this: BasicGroupItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasicGroupItemsRequestHelperFactory.FACTORYNAME, BasicGroupItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

