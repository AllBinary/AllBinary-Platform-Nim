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
    OrderHistoryHelperFactory* = ref object of TagHelperFactoryInterface

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory
proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory)
method getInstance*(this: OrderHistoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderHistoryHelperFactory_CLASSNAMEValue: string
var OrderHistoryHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[OrderHistoryHelperFactory]): string =
    if not OrderHistoryHelperFactory_CLASSNAMESet:
        OrderHistoryHelperFactory_CLASSNAMESet = true
        OrderHistoryHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderHistoryHelper"
    OrderHistoryHelperFactory_CLASSNAMEValue

var OrderHistoryHelperFactory_FACTORYNAMEValue: string
var OrderHistoryHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[OrderHistoryHelperFactory]): string =
    if not OrderHistoryHelperFactory_FACTORYNAMESet:
        OrderHistoryHelperFactory_FACTORYNAMESet = true
        OrderHistoryHelperFactory_FACTORYNAMEValue = "OrderHistoryHelperFactory"
    OrderHistoryHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory) =
        discard
        discard

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory =
    result = OrderHistoryHelperFactory()
    initOrderHistoryHelperFactory(result)

method getInstance*(this: OrderHistoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderHistoryHelperFactory.FACTORYNAME, OrderHistoryHelperFactory.CLASSNAME, hashMap, pageContext)

