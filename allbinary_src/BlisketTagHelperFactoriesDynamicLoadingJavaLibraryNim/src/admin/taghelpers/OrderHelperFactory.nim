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
proc CLASSNAME*(t: typedesc[OrderHelperFactory]): string =
    if not OrderHelperFactory_CLASSNAMESet:
        OrderHelperFactory_CLASSNAMESet = true
        OrderHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderHelper"
    OrderHelperFactory_CLASSNAMEValue

var OrderHelperFactory_FACTORYNAMEValue: string
var OrderHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[OrderHelperFactory]): string =
    if not OrderHelperFactory_FACTORYNAMESet:
        OrderHelperFactory_FACTORYNAMESet = true
        OrderHelperFactory_FACTORYNAMEValue = "OrderHelperFactory"
    OrderHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderHelperFactory*(this: OrderHelperFactory) =
        discard
        discard

proc newOrderHelperFactory*(): OrderHelperFactory =
    result = OrderHelperFactory()
    initOrderHelperFactory(result)

method getInstance*(this: OrderHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderHelperFactory.FACTORYNAME, OrderHelperFactory.CLASSNAME, hashMap, pageContext)

