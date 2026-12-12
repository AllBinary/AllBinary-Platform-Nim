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
    BasketRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasketRequestHelperFactory*(): BasketRequestHelperFactory
proc initBasketRequestHelperFactory*(this: BasketRequestHelperFactory)
method getInstance*(this: BasketRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasketRequestHelperFactory_CLASSNAMEValue: string
var BasketRequestHelperFactory_CLASSNAMESet = false
var BasketRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasketRequestHelperFactory]): string =
    if not BasketRequestHelperFactory_CLASSNAMESet:
        BasketRequestHelperFactory_CLASSNAMESet = true
        try:
            BasketRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasketRequestHelper"
        except JException:
            BasketRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasketRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketRequestHelperFactory")
    BasketRequestHelperFactory_CLASSNAMEValue

var BasketRequestHelperFactory_FACTORYNAMEValue: string
var BasketRequestHelperFactory_FACTORYNAMESet = false
var BasketRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasketRequestHelperFactory]): string =
    if not BasketRequestHelperFactory_FACTORYNAMESet:
        BasketRequestHelperFactory_FACTORYNAMESet = true
        try:
            BasketRequestHelperFactory_FACTORYNAMEValue = "BasketRequestHelperFactory"
        except JException:
            BasketRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasketRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketRequestHelperFactory")
    BasketRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasketRequestHelperFactory*(this: BasketRequestHelperFactory) =
        discard
        discard

proc newBasketRequestHelperFactory*(): BasketRequestHelperFactory =
    result = jnewNamed(BasketRequestHelperFactory(), "admin.taghelpers.BasketRequestHelperFactory")
    initBasketRequestHelperFactory(result)

method getInstance*(this: BasketRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasketRequestHelperFactory.FACTORYNAME, BasketRequestHelperFactory.CLASSNAME, hashMap, pageContext)

