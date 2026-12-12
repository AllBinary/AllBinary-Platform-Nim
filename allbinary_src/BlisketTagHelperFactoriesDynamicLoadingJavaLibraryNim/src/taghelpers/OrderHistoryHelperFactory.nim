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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule

type
    OrderHistoryHelperFactory* = ref object of JObject

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory
proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory)
proc getInstance*(t: typedesc[OrderHistoryHelperFactory], hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var OrderHistoryHelperFactory_CLASSNAMEValue: string
var OrderHistoryHelperFactory_CLASSNAMESet = false
var OrderHistoryHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[OrderHistoryHelperFactory]): string =
    if not OrderHistoryHelperFactory_CLASSNAMESet:
        OrderHistoryHelperFactory_CLASSNAMESet = true
        try:
            OrderHistoryHelperFactory_CLASSNAMEValue = "taghelpers.OrderHistoryHelper"
        except JException:
            OrderHistoryHelperFactory_CLASSNAMEFailed = true
            raise
    elif OrderHistoryHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryHelperFactory")
    OrderHistoryHelperFactory_CLASSNAMEValue

var OrderHistoryHelperFactory_FACTORYNAMEValue: string
var OrderHistoryHelperFactory_FACTORYNAMESet = false
var OrderHistoryHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[OrderHistoryHelperFactory]): string =
    if not OrderHistoryHelperFactory_FACTORYNAMESet:
        OrderHistoryHelperFactory_FACTORYNAMESet = true
        try:
            OrderHistoryHelperFactory_FACTORYNAMEValue = "taghelpers.OrderHistoryHelperFactory"
        except JException:
            OrderHistoryHelperFactory_FACTORYNAMEFailed = true
            raise
    elif OrderHistoryHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OrderHistoryHelperFactory")
    OrderHistoryHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initOrderHistoryHelperFactory*(this: OrderHistoryHelperFactory) =
        discard
        discard

proc newOrderHistoryHelperFactory*(): OrderHistoryHelperFactory =
    result = jnewNamed(OrderHistoryHelperFactory(), "taghelpers.OrderHistoryHelperFactory")
    initOrderHistoryHelperFactory(result)

proc getInstance*(t: typedesc[OrderHistoryHelperFactory], hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(OrderHistoryHelperFactory.FACTORYNAME, OrderHistoryHelperFactory.CLASSNAME, hashMap, pageContext)

when defined(jStaticCheck):
    proc jStaticCheckOrderHistoryHelperFactory() {.used.} =
        discard OrderHistoryHelperFactory.getInstance(default(HashMap), default(PageContext))


