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
    PaymentProcessHelperFactory* = ref object of TagHelperFactoryInterface

proc newPaymentProcessHelperFactory*(): PaymentProcessHelperFactory
proc initPaymentProcessHelperFactory*(this: PaymentProcessHelperFactory)
method getInstance*(this: PaymentProcessHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PaymentProcessHelperFactory_CLASSNAMEValue: string
var PaymentProcessHelperFactory_CLASSNAMESet = false
var PaymentProcessHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PaymentProcessHelperFactory]): string =
    if not PaymentProcessHelperFactory_CLASSNAMESet:
        PaymentProcessHelperFactory_CLASSNAMESet = true
        try:
            PaymentProcessHelperFactory_CLASSNAMEValue = "admin.taghelpers.PaymentProcessHelper"
        except JException:
            PaymentProcessHelperFactory_CLASSNAMEFailed = true
            raise
    elif PaymentProcessHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentProcessHelperFactory")
    PaymentProcessHelperFactory_CLASSNAMEValue

var PaymentProcessHelperFactory_FACTORYNAMEValue: string
var PaymentProcessHelperFactory_FACTORYNAMESet = false
var PaymentProcessHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PaymentProcessHelperFactory]): string =
    if not PaymentProcessHelperFactory_FACTORYNAMESet:
        PaymentProcessHelperFactory_FACTORYNAMESet = true
        try:
            PaymentProcessHelperFactory_FACTORYNAMEValue = "PaymentProcessFactory"
        except JException:
            PaymentProcessHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PaymentProcessHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentProcessHelperFactory")
    PaymentProcessHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPaymentProcessHelperFactory*(this: PaymentProcessHelperFactory) =
        discard
        discard

proc newPaymentProcessHelperFactory*(): PaymentProcessHelperFactory =
    result = jnewNamed(PaymentProcessHelperFactory(), "admin.taghelpers.PaymentProcessHelperFactory")
    initPaymentProcessHelperFactory(result)

method getInstance*(this: PaymentProcessHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PaymentProcessHelperFactory.FACTORYNAME, PaymentProcessHelperFactory.CLASSNAME, hashMap, pageContext)

