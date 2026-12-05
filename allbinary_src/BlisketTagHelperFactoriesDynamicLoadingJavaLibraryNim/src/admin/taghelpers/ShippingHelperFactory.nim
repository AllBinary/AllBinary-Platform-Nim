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
    ShippingHelperFactory* = ref object of TagHelperFactoryInterface

proc newShippingHelperFactory*(): ShippingHelperFactory
proc initShippingHelperFactory*(this: ShippingHelperFactory)
method getInstance*(this: ShippingHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var ShippingHelperFactory_CLASSNAMEValue: string
var ShippingHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[ShippingHelperFactory]): string =
    if not ShippingHelperFactory_CLASSNAMESet:
        ShippingHelperFactory_CLASSNAMESet = true
        ShippingHelperFactory_CLASSNAMEValue = "admin.taghelpers.ShippingHelper"
    ShippingHelperFactory_CLASSNAMEValue

var ShippingHelperFactory_FACTORYNAMEValue: string
var ShippingHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[ShippingHelperFactory]): string =
    if not ShippingHelperFactory_FACTORYNAMESet:
        ShippingHelperFactory_FACTORYNAMESet = true
        ShippingHelperFactory_FACTORYNAMEValue = "ShippingHelperFactory"
    ShippingHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initShippingHelperFactory*(this: ShippingHelperFactory) =
        discard
        discard

proc newShippingHelperFactory*(): ShippingHelperFactory =
    result = ShippingHelperFactory()
    initShippingHelperFactory(result)

method getInstance*(this: ShippingHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(ShippingHelperFactory.FACTORYNAME, ShippingHelperFactory.CLASSNAME, hashMap, pageContext)

