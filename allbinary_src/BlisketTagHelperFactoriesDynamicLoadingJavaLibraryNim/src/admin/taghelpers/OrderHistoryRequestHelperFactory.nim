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
    OrderHistoryRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newOrderHistoryRequestHelperFactory*(): OrderHistoryRequestHelperFactory
proc initOrderHistoryRequestHelperFactory*(this: OrderHistoryRequestHelperFactory)
method getInstance*(this: OrderHistoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderHistoryRequestHelperFactory_CLASSNAMEValue: string
var OrderHistoryRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[OrderHistoryRequestHelperFactory]): string =
    if not OrderHistoryRequestHelperFactory_CLASSNAMESet:
        OrderHistoryRequestHelperFactory_CLASSNAMESet = true
        OrderHistoryRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderHistoryRequestHelper"
    OrderHistoryRequestHelperFactory_CLASSNAMEValue

var OrderHistoryRequestHelperFactory_FACTORYNAMEValue: string
var OrderHistoryRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[OrderHistoryRequestHelperFactory]): string =
    if not OrderHistoryRequestHelperFactory_FACTORYNAMESet:
        OrderHistoryRequestHelperFactory_FACTORYNAMESet = true
        OrderHistoryRequestHelperFactory_FACTORYNAMEValue = "OrderHistoryRequestHelperFactory"
    OrderHistoryRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderHistoryRequestHelperFactory*(this: OrderHistoryRequestHelperFactory) =
        discard
        discard

proc newOrderHistoryRequestHelperFactory*(): OrderHistoryRequestHelperFactory =
    result = OrderHistoryRequestHelperFactory()
    initOrderHistoryRequestHelperFactory(result)

method getInstance*(this: OrderHistoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderHistoryRequestHelperFactory.FACTORYNAME, OrderHistoryRequestHelperFactory.CLASSNAME, hashMap, pageContext)

