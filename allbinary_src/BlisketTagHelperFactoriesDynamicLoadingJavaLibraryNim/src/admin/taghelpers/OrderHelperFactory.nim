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
    OrderHelperFactory* = ref object of TagHelperFactoryInterface

proc newOrderHelperFactory*(): OrderHelperFactory
proc initOrderHelperFactory*(this: OrderHelperFactory)
method getInstance*(this: OrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderHelperFactory_CLASSNAMEValue: string
var OrderHelperFactory_CLASSNAMESet = false
var OrderHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[OrderHelperFactory]): string =
    if not OrderHelperFactory_CLASSNAMESet:
        OrderHelperFactory_CLASSNAMESet = true
        try:
            OrderHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderHelper"
        except JException:
            OrderHelperFactory_CLASSNAMEFailed = true
            raise
    elif OrderHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHelperFactory")
    OrderHelperFactory_CLASSNAMEValue

var OrderHelperFactory_FACTORYNAMEValue: string
var OrderHelperFactory_FACTORYNAMESet = false
var OrderHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[OrderHelperFactory]): string =
    if not OrderHelperFactory_FACTORYNAMESet:
        OrderHelperFactory_FACTORYNAMESet = true
        try:
            OrderHelperFactory_FACTORYNAMEValue = "OrderHelperFactory"
        except JException:
            OrderHelperFactory_FACTORYNAMEFailed = true
            raise
    elif OrderHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHelperFactory")
    OrderHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderHelperFactory*(this: OrderHelperFactory) =
        discard
        discard

proc newOrderHelperFactory*(): OrderHelperFactory =
    result = jnewNamed(OrderHelperFactory(), "admin.taghelpers.OrderHelperFactory")
    initOrderHelperFactory(result)

method getInstance*(this: OrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderHelperFactory.FACTORYNAME, OrderHelperFactory.CLASSNAME, hashMap, pageContext)

