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
    BillingAddressHelperFactory* = ref object of TagHelperFactoryInterface

proc newBillingAddressHelperFactory*(): BillingAddressHelperFactory
proc initBillingAddressHelperFactory*(this: BillingAddressHelperFactory)
method getInstance*(this: BillingAddressHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var BillingAddressHelperFactory_CLASSNAMEValue: string
var BillingAddressHelperFactory_CLASSNAMESet = false
var BillingAddressHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[BillingAddressHelperFactory]): string =
    if not BillingAddressHelperFactory_CLASSNAMESet:
        BillingAddressHelperFactory_CLASSNAMESet = true
        try:
            BillingAddressHelperFactory_CLASSNAMEValue = "admin.taghelpers.BillingAddressHelper"
        except JException:
            BillingAddressHelperFactory_CLASSNAMEFailed = true
            raise
    elif BillingAddressHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressHelperFactory")
    BillingAddressHelperFactory_CLASSNAMEValue

var BillingAddressHelperFactory_FACTORYNAMEValue: string
var BillingAddressHelperFactory_FACTORYNAMESet = false
var BillingAddressHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[BillingAddressHelperFactory]): string =
    if not BillingAddressHelperFactory_FACTORYNAMESet:
        BillingAddressHelperFactory_FACTORYNAMESet = true
        try:
            BillingAddressHelperFactory_FACTORYNAMEValue = "BillingAddressHelperFactory"
        except JException:
            BillingAddressHelperFactory_FACTORYNAMEFailed = true
            raise
    elif BillingAddressHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BillingAddressHelperFactory")
    BillingAddressHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initBillingAddressHelperFactory*(this: BillingAddressHelperFactory) =
        discard
        discard

proc newBillingAddressHelperFactory*(): BillingAddressHelperFactory =
    result = jnewNamed(BillingAddressHelperFactory(), "admin.taghelpers.BillingAddressHelperFactory")
    initBillingAddressHelperFactory(result)

method getInstance*(this: BillingAddressHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(BillingAddressHelperFactory.FACTORYNAME, BillingAddressHelperFactory.CLASSNAME, hashMap, pageContext)

