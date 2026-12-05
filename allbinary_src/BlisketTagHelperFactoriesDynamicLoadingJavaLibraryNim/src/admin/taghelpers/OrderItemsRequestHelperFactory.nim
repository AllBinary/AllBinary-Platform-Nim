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
    OrderItemsRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newOrderItemsRequestHelperFactory*(): OrderItemsRequestHelperFactory
proc initOrderItemsRequestHelperFactory*(this: OrderItemsRequestHelperFactory)
method getInstance*(this: OrderItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderItemsRequestHelperFactory_CLASSNAMEValue: string
var OrderItemsRequestHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[OrderItemsRequestHelperFactory]): string =
    if not OrderItemsRequestHelperFactory_CLASSNAMESet:
        OrderItemsRequestHelperFactory_CLASSNAMESet = true
        OrderItemsRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderItemsRequestHelper"
    OrderItemsRequestHelperFactory_CLASSNAMEValue

var OrderItemsRequestHelperFactory_FACTORYNAMEValue: string
var OrderItemsRequestHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[OrderItemsRequestHelperFactory]): string =
    if not OrderItemsRequestHelperFactory_FACTORYNAMESet:
        OrderItemsRequestHelperFactory_FACTORYNAMESet = true
        OrderItemsRequestHelperFactory_FACTORYNAMEValue = "OrderItemsRequestHelperFactory"
    OrderItemsRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderItemsRequestHelperFactory*(this: OrderItemsRequestHelperFactory) =
        discard
        discard

proc newOrderItemsRequestHelperFactory*(): OrderItemsRequestHelperFactory =
    result = OrderItemsRequestHelperFactory()
    initOrderItemsRequestHelperFactory(result)

method getInstance*(this: OrderItemsRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderItemsRequestHelperFactory.FACTORYNAME, OrderItemsRequestHelperFactory.CLASSNAME, hashMap, pageContext)

