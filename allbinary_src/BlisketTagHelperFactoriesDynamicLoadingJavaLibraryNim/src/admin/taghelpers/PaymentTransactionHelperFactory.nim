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
    PaymentTransactionHelperFactory* = ref object of TagHelperFactoryInterface

proc newPaymentTransactionHelperFactory*(): PaymentTransactionHelperFactory
proc initPaymentTransactionHelperFactory*(this: PaymentTransactionHelperFactory)
method getInstance*(this: PaymentTransactionHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PaymentTransactionHelperFactory_CLASSNAMEValue: string
var PaymentTransactionHelperFactory_CLASSNAMESet = false
var PaymentTransactionHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PaymentTransactionHelperFactory]): string =
    if not PaymentTransactionHelperFactory_CLASSNAMESet:
        PaymentTransactionHelperFactory_CLASSNAMESet = true
        try:
            PaymentTransactionHelperFactory_CLASSNAMEValue = "admin.taghelpers.PaymentTransactionHelper"
        except JException:
            PaymentTransactionHelperFactory_CLASSNAMEFailed = true
            raise
    elif PaymentTransactionHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionHelperFactory")
    PaymentTransactionHelperFactory_CLASSNAMEValue

var PaymentTransactionHelperFactory_FACTORYNAMEValue: string
var PaymentTransactionHelperFactory_FACTORYNAMESet = false
var PaymentTransactionHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PaymentTransactionHelperFactory]): string =
    if not PaymentTransactionHelperFactory_FACTORYNAMESet:
        PaymentTransactionHelperFactory_FACTORYNAMESet = true
        try:
            PaymentTransactionHelperFactory_FACTORYNAMEValue = "PaymentTransactionFactory"
        except JException:
            PaymentTransactionHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PaymentTransactionHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionHelperFactory")
    PaymentTransactionHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPaymentTransactionHelperFactory*(this: PaymentTransactionHelperFactory) =
        discard
        discard

proc newPaymentTransactionHelperFactory*(): PaymentTransactionHelperFactory =
    result = jnewNamed(PaymentTransactionHelperFactory(), "admin.taghelpers.PaymentTransactionHelperFactory")
    initPaymentTransactionHelperFactory(result)

method getInstance*(this: PaymentTransactionHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PaymentTransactionHelperFactory.FACTORYNAME, PaymentTransactionHelperFactory.CLASSNAME, hashMap, pageContext)

