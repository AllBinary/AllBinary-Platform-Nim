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
    PaymentTransactionResultHelperFactory* = ref object of TagHelperFactoryInterface

proc newPaymentTransactionResultHelperFactory*(): PaymentTransactionResultHelperFactory
proc initPaymentTransactionResultHelperFactory*(this: PaymentTransactionResultHelperFactory)
method getInstance*(this: PaymentTransactionResultHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PaymentTransactionResultHelperFactory_CLASSNAMEValue: string
var PaymentTransactionResultHelperFactory_CLASSNAMESet = false
var PaymentTransactionResultHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PaymentTransactionResultHelperFactory]): string =
    if not PaymentTransactionResultHelperFactory_CLASSNAMESet:
        PaymentTransactionResultHelperFactory_CLASSNAMESet = true
        try:
            PaymentTransactionResultHelperFactory_CLASSNAMEValue = "admin.taghelpers.PaymentTransactionResultHelper"
        except JException:
            PaymentTransactionResultHelperFactory_CLASSNAMEFailed = true
            raise
    elif PaymentTransactionResultHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionResultHelperFactory")
    PaymentTransactionResultHelperFactory_CLASSNAMEValue

var PaymentTransactionResultHelperFactory_FACTORYNAMEValue: string
var PaymentTransactionResultHelperFactory_FACTORYNAMESet = false
var PaymentTransactionResultHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PaymentTransactionResultHelperFactory]): string =
    if not PaymentTransactionResultHelperFactory_FACTORYNAMESet:
        PaymentTransactionResultHelperFactory_FACTORYNAMESet = true
        try:
            PaymentTransactionResultHelperFactory_FACTORYNAMEValue = "PaymentTransactionResultFactory"
        except JException:
            PaymentTransactionResultHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PaymentTransactionResultHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionResultHelperFactory")
    PaymentTransactionResultHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPaymentTransactionResultHelperFactory*(this: PaymentTransactionResultHelperFactory) =
        discard
        discard

proc newPaymentTransactionResultHelperFactory*(): PaymentTransactionResultHelperFactory =
    result = jnewNamed(PaymentTransactionResultHelperFactory(), "admin.taghelpers.PaymentTransactionResultHelperFactory")
    initPaymentTransactionResultHelperFactory(result)

method getInstance*(this: PaymentTransactionResultHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PaymentTransactionResultHelperFactory.FACTORYNAME, PaymentTransactionResultHelperFactory.CLASSNAME, hashMap, pageContext)

