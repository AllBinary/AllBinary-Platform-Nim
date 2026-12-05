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
    OrderItemsHelperFactory* = ref object of TagHelperFactoryInterface

proc newOrderItemsHelperFactory*(): OrderItemsHelperFactory
proc initOrderItemsHelperFactory*(this: OrderItemsHelperFactory)
method getInstance*(this: OrderItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderItemsHelperFactory_CLASSNAMEValue: string
var OrderItemsHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[OrderItemsHelperFactory]): string =
    if not OrderItemsHelperFactory_CLASSNAMESet:
        OrderItemsHelperFactory_CLASSNAMESet = true
        OrderItemsHelperFactory_CLASSNAMEValue = "admin.taghelpers.OrderItemsHelper"
    OrderItemsHelperFactory_CLASSNAMEValue

var OrderItemsHelperFactory_FACTORYNAMEValue: string
var OrderItemsHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[OrderItemsHelperFactory]): string =
    if not OrderItemsHelperFactory_FACTORYNAMESet:
        OrderItemsHelperFactory_FACTORYNAMESet = true
        OrderItemsHelperFactory_FACTORYNAMEValue = "OrderItemsHelperFactory"
    OrderItemsHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderItemsHelperFactory*(this: OrderItemsHelperFactory) =
        discard
        discard

proc newOrderItemsHelperFactory*(): OrderItemsHelperFactory =
    result = OrderItemsHelperFactory()
    initOrderItemsHelperFactory(result)

method getInstance*(this: OrderItemsHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderItemsHelperFactory.FACTORYNAME, OrderItemsHelperFactory.CLASSNAME, hashMap, pageContext)

