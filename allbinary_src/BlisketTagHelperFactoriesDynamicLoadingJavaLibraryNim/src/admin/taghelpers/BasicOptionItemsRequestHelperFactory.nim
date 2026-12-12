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
    BasicOptionItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasicOptionItemsRequestHelperFactory*(): BasicOptionItemsRequestHelperFactory
proc initBasicOptionItemsRequestHelperFactory*(this: BasicOptionItemsRequestHelperFactory)
method getInstance*(this: BasicOptionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasicOptionItemsRequestHelperFactory_CLASSNAMEValue: string
var BasicOptionItemsRequestHelperFactory_CLASSNAMESet = false
var BasicOptionItemsRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasicOptionItemsRequestHelperFactory]): string =
    if not BasicOptionItemsRequestHelperFactory_CLASSNAMESet:
        BasicOptionItemsRequestHelperFactory_CLASSNAMESet = true
        try:
            BasicOptionItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasicOptionItemsRequestHelper"
        except JException:
            BasicOptionItemsRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasicOptionItemsRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemsRequestHelperFactory")
    BasicOptionItemsRequestHelperFactory_CLASSNAMEValue

var BasicOptionItemsRequestHelperFactory_FACTORYNAMEValue: string
var BasicOptionItemsRequestHelperFactory_FACTORYNAMESet = false
var BasicOptionItemsRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasicOptionItemsRequestHelperFactory]): string =
    if not BasicOptionItemsRequestHelperFactory_FACTORYNAMESet:
        BasicOptionItemsRequestHelperFactory_FACTORYNAMESet = true
        try:
            BasicOptionItemsRequestHelperFactory_FACTORYNAMEValue = "BasicOptionItemsRequestHelperFactory"
        except JException:
            BasicOptionItemsRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasicOptionItemsRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicOptionItemsRequestHelperFactory")
    BasicOptionItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasicOptionItemsRequestHelperFactory*(this: BasicOptionItemsRequestHelperFactory) =
        discard
        discard

proc newBasicOptionItemsRequestHelperFactory*(): BasicOptionItemsRequestHelperFactory =
    result = jnewNamed(BasicOptionItemsRequestHelperFactory(), "admin.taghelpers.BasicOptionItemsRequestHelperFactory")
    initBasicOptionItemsRequestHelperFactory(result)

method getInstance*(this: BasicOptionItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasicOptionItemsRequestHelperFactory.FACTORYNAME, BasicOptionItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

