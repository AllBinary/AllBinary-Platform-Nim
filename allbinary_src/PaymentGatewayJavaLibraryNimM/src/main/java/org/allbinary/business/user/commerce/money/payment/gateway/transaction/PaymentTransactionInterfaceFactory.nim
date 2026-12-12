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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterface as PaymentTransactionInterfaceModule
export PaymentTransactionInterfaceModule

type
    PaymentTransactionInterfaceFactory* = ref object of JObject
        logUtil*: LogUtil

proc newPaymentTransactionInterfaceFactory*(): PaymentTransactionInterfaceFactory
proc initPaymentTransactionInterfaceFactory*(this: PaymentTransactionInterfaceFactory)
proc getInstance*(t: typedesc[PaymentTransactionInterfaceFactory]): PaymentTransactionInterfaceFactory {.discardable.}
method getInstance*(this: PaymentTransactionInterfaceFactory, orderReview: OrderHistory): PaymentTransactionInterface {.base, discardable.}

import org/allbinary/business/user/commerce/money/payment/types/PaymentType as PaymentTypeModule
export PaymentTypeModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil as PaymentTypeUtilModule
export PaymentTypeUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterfaceFactoryInterface as PaymentTransactionInterfaceFactoryInterfaceModule
export PaymentTransactionInterfaceFactoryInterfaceModule

var PaymentTransactionInterfaceFactory_instanceValue: PaymentTransactionInterfaceFactory
var PaymentTransactionInterfaceFactory_instanceSet = false
var PaymentTransactionInterfaceFactory_instanceFailed = false
proc instance*(t: typedesc[PaymentTransactionInterfaceFactory]): PaymentTransactionInterfaceFactory =
    if not PaymentTransactionInterfaceFactory_instanceSet:
        PaymentTransactionInterfaceFactory_instanceSet = true
        try:
            PaymentTransactionInterfaceFactory_instanceValue = newPaymentTransactionInterfaceFactory()
        except JException:
            PaymentTransactionInterfaceFactory_instanceFailed = true
            raise
    elif PaymentTransactionInterfaceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionInterfaceFactory")
    PaymentTransactionInterfaceFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionInterfaceFactory(this: PaymentTransactionInterfaceFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[PaymentTransactionInterfaceFactory]): PaymentTransactionInterfaceFactory {.discardable.} =
        return PaymentTransactionInterfaceFactory.instance

proc initPaymentTransactionInterfaceFactory*(this: PaymentTransactionInterfaceFactory) =
        this.initFieldsPaymentTransactionInterfaceFactory()
        discard

proc newPaymentTransactionInterfaceFactory*(): PaymentTransactionInterfaceFactory =
    result = jnewNamed(PaymentTransactionInterfaceFactory(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory")
    initPaymentTransactionInterfaceFactory(result)

method getInstance*(this: PaymentTransactionInterfaceFactory, orderReview: OrderHistory): PaymentTransactionInterface {.base, discardable.} =
        try:
            var gatewayName: string = orderReview.getPaymentMethod()
            if (not jIsNil(gatewayName)):
                var paymentType: PaymentType = PaymentTypeUtil.getInstance().get(gatewayName)
                var paymentTransactionInterfaceFactoryInterface: PaymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface()
                var paymentTransactionInterface: PaymentTransactionInterface = paymentTransactionInterfaceFactoryInterface.getInstance(orderReview)
                return paymentTransactionInterface
            raise newJException("Exception", jstr(jstr("Failed to create PaymentTransactionInterface: ") & jstr("GatewayName is: ")) & jstr(gatewayName))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put("Failed to generate test data", this, commonStrings.GET_INSTANCE, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckPaymentTransactionInterfaceFactory() {.used.} =
        discard PaymentTransactionInterfaceFactory.getInstance()
        discard PaymentTransactionInterfaceFactory.instance


when defined(jClinits):
    proc jclinitPaymentTransactionInterfaceFactory*() =
        discard PaymentTransactionInterfaceFactory.instance


