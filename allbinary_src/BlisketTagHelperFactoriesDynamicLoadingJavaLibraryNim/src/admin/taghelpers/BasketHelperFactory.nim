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
    BasketHelperFactory* = ref object of TagHelperFactoryInterface

proc newBasketHelperFactory*(): BasketHelperFactory
proc initBasketHelperFactory*(this: BasketHelperFactory)
method getInstance*(this: BasketHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BasketHelperFactory_CLASSNAMEValue: string
var BasketHelperFactory_CLASSNAMESet = false
var BasketHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BasketHelperFactory]): string =
    if not BasketHelperFactory_CLASSNAMESet:
        BasketHelperFactory_CLASSNAMESet = true
        try:
            BasketHelperFactory_CLASSNAMEValue = "admin.taghelpers.BasketHelper"
        except JException:
            BasketHelperFactory_CLASSNAMEFailed = true
            raise
    elif BasketHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketHelperFactory")
    BasketHelperFactory_CLASSNAMEValue

var BasketHelperFactory_FACTORYNAMEValue: string
var BasketHelperFactory_FACTORYNAMESet = false
var BasketHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BasketHelperFactory]): string =
    if not BasketHelperFactory_FACTORYNAMESet:
        BasketHelperFactory_FACTORYNAMESet = true
        try:
            BasketHelperFactory_FACTORYNAMEValue = "BasketHelperFactory"
        except JException:
            BasketHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BasketHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasketHelperFactory")
    BasketHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBasketHelperFactory*(this: BasketHelperFactory) =
        discard
        discard

proc newBasketHelperFactory*(): BasketHelperFactory =
    result = jnewNamed(BasketHelperFactory(), "admin.taghelpers.BasketHelperFactory")
    initBasketHelperFactory(result)

method getInstance*(this: BasketHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BasketHelperFactory.FACTORYNAME, BasketHelperFactory.CLASSNAME, hashMap, pageContext)

