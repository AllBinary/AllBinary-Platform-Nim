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
    PaymentGatewayHelperFactory* = ref object of TagHelperFactoryInterface

proc newPaymentGatewayHelperFactory*(): PaymentGatewayHelperFactory
proc initPaymentGatewayHelperFactory*(this: PaymentGatewayHelperFactory)
method getInstance*(this: PaymentGatewayHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var PaymentGatewayHelperFactory_CLASSNAMEValue: string
var PaymentGatewayHelperFactory_CLASSNAMESet = false
var PaymentGatewayHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[PaymentGatewayHelperFactory]): string =
    if not PaymentGatewayHelperFactory_CLASSNAMESet:
        PaymentGatewayHelperFactory_CLASSNAMESet = true
        try:
            PaymentGatewayHelperFactory_CLASSNAMEValue = "admin.taghelpers.PaymentGatewayHelper"
        except JException:
            PaymentGatewayHelperFactory_CLASSNAMEFailed = true
            raise
    elif PaymentGatewayHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayHelperFactory")
    PaymentGatewayHelperFactory_CLASSNAMEValue

var PaymentGatewayHelperFactory_FACTORYNAMEValue: string
var PaymentGatewayHelperFactory_FACTORYNAMESet = false
var PaymentGatewayHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[PaymentGatewayHelperFactory]): string =
    if not PaymentGatewayHelperFactory_FACTORYNAMESet:
        PaymentGatewayHelperFactory_FACTORYNAMESet = true
        try:
            PaymentGatewayHelperFactory_FACTORYNAMEValue = "PaymentGatewayFactory"
        except JException:
            PaymentGatewayHelperFactory_FACTORYNAMEFailed = true
            raise
    elif PaymentGatewayHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentGatewayHelperFactory")
    PaymentGatewayHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initPaymentGatewayHelperFactory*(this: PaymentGatewayHelperFactory) =
        discard
        discard

proc newPaymentGatewayHelperFactory*(): PaymentGatewayHelperFactory =
    result = jnewNamed(PaymentGatewayHelperFactory(), "admin.taghelpers.PaymentGatewayHelperFactory")
    initPaymentGatewayHelperFactory(result)

method getInstance*(this: PaymentGatewayHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(PaymentGatewayHelperFactory.FACTORYNAME, PaymentGatewayHelperFactory.CLASSNAME, hashMap, pageContext)

