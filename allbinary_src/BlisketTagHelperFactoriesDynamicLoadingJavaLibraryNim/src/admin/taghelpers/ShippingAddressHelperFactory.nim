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
    ShippingAddressHelperFactory* = ref object of TagHelperFactoryInterface

proc newShippingAddressHelperFactory*(): ShippingAddressHelperFactory
proc initShippingAddressHelperFactory*(this: ShippingAddressHelperFactory)
method getInstance*(this: ShippingAddressHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var ShippingAddressHelperFactory_CLASSNAMEValue: string
var ShippingAddressHelperFactory_CLASSNAMESet = false
var ShippingAddressHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[ShippingAddressHelperFactory]): string =
    if not ShippingAddressHelperFactory_CLASSNAMESet:
        ShippingAddressHelperFactory_CLASSNAMESet = true
        try:
            ShippingAddressHelperFactory_CLASSNAMEValue = "admin.taghelpers.ShippingAddressHelper"
        except JException:
            ShippingAddressHelperFactory_CLASSNAMEFailed = true
            raise
    elif ShippingAddressHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressHelperFactory")
    ShippingAddressHelperFactory_CLASSNAMEValue

var ShippingAddressHelperFactory_FACTORYNAMEValue: string
var ShippingAddressHelperFactory_FACTORYNAMESet = false
var ShippingAddressHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[ShippingAddressHelperFactory]): string =
    if not ShippingAddressHelperFactory_FACTORYNAMESet:
        ShippingAddressHelperFactory_FACTORYNAMESet = true
        try:
            ShippingAddressHelperFactory_FACTORYNAMEValue = "ShippingAddressHelperFactory"
        except JException:
            ShippingAddressHelperFactory_FACTORYNAMEFailed = true
            raise
    elif ShippingAddressHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShippingAddressHelperFactory")
    ShippingAddressHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initShippingAddressHelperFactory*(this: ShippingAddressHelperFactory) =
        discard
        discard

proc newShippingAddressHelperFactory*(): ShippingAddressHelperFactory =
    result = jnewNamed(ShippingAddressHelperFactory(), "admin.taghelpers.ShippingAddressHelperFactory")
    initShippingAddressHelperFactory(result)

method getInstance*(this: ShippingAddressHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(ShippingAddressHelperFactory.FACTORYNAME, ShippingAddressHelperFactory.CLASSNAME, hashMap, pageContext)

