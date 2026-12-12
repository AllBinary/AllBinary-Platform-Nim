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
    PaymentProcessHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newPaymentProcessHelperFactory*(): PaymentProcessHelperFactory
proc initPaymentProcessHelperFactory*(this: PaymentProcessHelperFactory)
method getInstance*(this: PaymentProcessHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import admin/taghelpers/PaymentProcessHelper as PaymentProcessHelperModule
export PaymentProcessHelperModule


# Java field initializers run after the base initializer
proc initFieldsPaymentProcessHelperFactory(this: PaymentProcessHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPaymentProcessHelperFactory*(this: PaymentProcessHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsPaymentProcessHelperFactory()
        discard

proc newPaymentProcessHelperFactory*(): PaymentProcessHelperFactory =
    result = jnewNamed(PaymentProcessHelperFactory(), "admin.taghelpers.PaymentProcessHelperFactory")
    initPaymentProcessHelperFactory(result)

method getInstance*(this: PaymentProcessHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newPaymentProcessHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newPaymentProcessHelperFactoryHook0):
    newPaymentProcessHelperFactoryHook0 = proc (): TagHelperFactory = newPaymentProcessHelperFactory()

