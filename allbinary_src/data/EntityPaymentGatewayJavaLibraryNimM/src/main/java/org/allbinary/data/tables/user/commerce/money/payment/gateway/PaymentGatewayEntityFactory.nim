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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntity as PaymentGatewayEntityModule
export PaymentGatewayEntityModule

type
    PaymentGatewayEntityFactory* = ref object of JObject

proc newPaymentGatewayEntityFactory*(): PaymentGatewayEntityFactory
proc initPaymentGatewayEntityFactory*(this: PaymentGatewayEntityFactory)
proc getInstance*(t: typedesc[PaymentGatewayEntityFactory]): PaymentGatewayEntity {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


proc initPaymentGatewayEntityFactory*(this: PaymentGatewayEntityFactory) =
        discard
        discard

proc newPaymentGatewayEntityFactory*(): PaymentGatewayEntityFactory =
    result = jnewNamed(PaymentGatewayEntityFactory(), "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory")
    initPaymentGatewayEntityFactory(result)

proc getInstance*(t: typedesc[PaymentGatewayEntityFactory]): PaymentGatewayEntity {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newPaymentGatewayEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "PaymentGatewayEntityFactory", commonStrings.GET_INSTANCE, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckPaymentGatewayEntityFactory() {.used.} =
        discard PaymentGatewayEntityFactory.getInstance()


