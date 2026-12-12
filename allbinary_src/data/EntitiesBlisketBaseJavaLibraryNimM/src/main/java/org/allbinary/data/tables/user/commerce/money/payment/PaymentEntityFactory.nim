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
# package org.allbinary.data.tables.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntity as PaymentEntityModule
export PaymentEntityModule

type
    PaymentEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newPaymentEntityFactory*(): PaymentEntityFactory
proc initPaymentEntityFactory*(this: PaymentEntityFactory)
proc getInstance*(t: typedesc[PaymentEntityFactory]): PaymentEntityFactory {.discardable.}
method getPaymentEntityInstance*(this: PaymentEntityFactory): PaymentEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var PaymentEntityFactory_instanceValue: PaymentEntityFactory
var PaymentEntityFactory_instanceSet = false
var PaymentEntityFactory_instanceFailed = false
proc instance*(t: typedesc[PaymentEntityFactory]): PaymentEntityFactory =
    if not PaymentEntityFactory_instanceSet:
        PaymentEntityFactory_instanceSet = true
        try:
            PaymentEntityFactory_instanceValue = newPaymentEntityFactory()
        except JException:
            PaymentEntityFactory_instanceFailed = true
            raise
    elif PaymentEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentEntityFactory")
    PaymentEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentEntityFactory(this: PaymentEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[PaymentEntityFactory]): PaymentEntityFactory {.discardable.} =
        return PaymentEntityFactory.instance

proc initPaymentEntityFactory*(this: PaymentEntityFactory) =
        this.initFieldsPaymentEntityFactory()
        discard

proc newPaymentEntityFactory*(): PaymentEntityFactory =
    result = jnewNamed(PaymentEntityFactory(), "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityFactory")
    initPaymentEntityFactory(result)

method getPaymentEntityInstance*(this: PaymentEntityFactory): PaymentEntity {.base, discardable.} =
        try:
            return newPaymentEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckPaymentEntityFactory() {.used.} =
        discard PaymentEntityFactory.getInstance()
        discard PaymentEntityFactory.instance


when defined(jClinits):
    proc jclinitPaymentEntityFactory*() =
        discard PaymentEntityFactory.instance


