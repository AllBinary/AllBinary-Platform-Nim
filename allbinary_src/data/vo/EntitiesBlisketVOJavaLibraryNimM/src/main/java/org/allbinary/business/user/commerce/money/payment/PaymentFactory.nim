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
# package org.allbinary.business.user.commerce.money.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule

type
    PaymentFactory* = ref object of JObject

proc newPaymentFactory*(): PaymentFactory
proc initPaymentFactory*(this: PaymentFactory)
proc getInstance*(t: typedesc[PaymentFactory], request: ServletRequest): PaymentInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule


proc initPaymentFactory*(this: PaymentFactory) =
        discard
        discard

proc newPaymentFactory*(): PaymentFactory =
    result = jnewNamed(PaymentFactory(), "org.allbinary.business.user.commerce.money.payment.PaymentFactory")
    initPaymentFactory(result)

proc getInstance*(t: typedesc[PaymentFactory], request: ServletRequest): PaymentInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return PaymentInterface(JObject(newPayment(request)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "PaymentFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckPaymentFactory() {.used.} =
        discard PaymentFactory.getInstance(default(ServletRequest))


