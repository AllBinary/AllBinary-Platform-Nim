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
    PaymentHelperFactory* = ref object of TagHelperFactoryInterface

proc newPaymentHelperFactory*(): PaymentHelperFactory
proc initPaymentHelperFactory*(this: PaymentHelperFactory)
method getInstance*(this: PaymentHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PaymentHelperFactory_CLASSNAMEValue: string
var PaymentHelperFactory_CLASSNAMESet = false
var PaymentHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PaymentHelperFactory]): string =
    if not PaymentHelperFactory_CLASSNAMESet:
        PaymentHelperFactory_CLASSNAMESet = true
        try:
            PaymentHelperFactory_CLASSNAMEValue = "admin.taghelpers.PaymentHelper"
        except JException:
            PaymentHelperFactory_CLASSNAMEFailed = true
            raise
    elif PaymentHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentHelperFactory")
    PaymentHelperFactory_CLASSNAMEValue

var PaymentHelperFactory_FACTORYNAMEValue: string
var PaymentHelperFactory_FACTORYNAMESet = false
var PaymentHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PaymentHelperFactory]): string =
    if not PaymentHelperFactory_FACTORYNAMESet:
        PaymentHelperFactory_FACTORYNAMESet = true
        try:
            PaymentHelperFactory_FACTORYNAMEValue = "PaymentHelperFactory"
        except JException:
            PaymentHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PaymentHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentHelperFactory")
    PaymentHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPaymentHelperFactory*(this: PaymentHelperFactory) =
        discard
        discard

proc newPaymentHelperFactory*(): PaymentHelperFactory =
    result = jnewNamed(PaymentHelperFactory(), "admin.taghelpers.PaymentHelperFactory")
    initPaymentHelperFactory(result)

method getInstance*(this: PaymentHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PaymentHelperFactory.FACTORYNAME, PaymentHelperFactory.CLASSNAME, hashMap, pageContext)

