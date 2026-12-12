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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule

type
    PaymentGatewayHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newPaymentGatewayHelperFactory*(): PaymentGatewayHelperFactory
proc initPaymentGatewayHelperFactory*(this: PaymentGatewayHelperFactory)
method getInstance*(this: PaymentGatewayHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/PaymentGatewayHelper as PaymentGatewayHelperModule
export PaymentGatewayHelperModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayHelperFactory(this: PaymentGatewayHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPaymentGatewayHelperFactory*(this: PaymentGatewayHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsPaymentGatewayHelperFactory()
        discard

proc newPaymentGatewayHelperFactory*(): PaymentGatewayHelperFactory =
    result = jnewNamed(PaymentGatewayHelperFactory(), "admin.taghelpers.PaymentGatewayHelperFactory")
    initPaymentGatewayHelperFactory(result)

method getInstance*(this: PaymentGatewayHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newPaymentGatewayHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newPaymentGatewayHelperFactoryHook0):
    newPaymentGatewayHelperFactoryHook0 = proc (): TagHelperFactory = newPaymentGatewayHelperFactory()

