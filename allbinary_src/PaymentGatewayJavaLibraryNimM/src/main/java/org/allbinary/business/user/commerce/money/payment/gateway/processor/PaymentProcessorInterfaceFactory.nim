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
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterface as PaymentProcessorInterfaceModule
export PaymentProcessorInterfaceModule

type
    PaymentProcessorInterfaceFactory* = ref object of JObject
        logUtil*: LogUtil

proc newPaymentProcessorInterfaceFactory*(): PaymentProcessorInterfaceFactory
proc initPaymentProcessorInterfaceFactory*(this: PaymentProcessorInterfaceFactory)
proc getInstance*(t: typedesc[PaymentProcessorInterfaceFactory]): PaymentProcessorInterfaceFactory {.discardable.}
method getInstance*(this: PaymentProcessorInterfaceFactory, transformInfoInterface: TransformInfoInterface): PaymentProcessorInterface {.base, discardable.}

import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterface as PaymentTransactionInterfaceModule
export PaymentTransactionInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterfaceRequestFactory as PaymentTransactionInterfaceRequestFactoryModule
export PaymentTransactionInterfaceRequestFactoryModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentType as PaymentTypeModule
export PaymentTypeModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil as PaymentTypeUtilModule
export PaymentTypeUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterfaceFactoryInterface as PaymentProcessorInterfaceFactoryInterfaceModule
export PaymentProcessorInterfaceFactoryInterfaceModule

var PaymentProcessorInterfaceFactory_instanceValue: PaymentProcessorInterfaceFactory
var PaymentProcessorInterfaceFactory_instanceSet = false
var PaymentProcessorInterfaceFactory_instanceFailed = false
proc instance*(t: typedesc[PaymentProcessorInterfaceFactory]): PaymentProcessorInterfaceFactory =
    if not PaymentProcessorInterfaceFactory_instanceSet:
        PaymentProcessorInterfaceFactory_instanceSet = true
        try:
            PaymentProcessorInterfaceFactory_instanceValue = newPaymentProcessorInterfaceFactory()
        except JException:
            PaymentProcessorInterfaceFactory_instanceFailed = true
            raise
    elif PaymentProcessorInterfaceFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentProcessorInterfaceFactory")
    PaymentProcessorInterfaceFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentProcessorInterfaceFactory(this: PaymentProcessorInterfaceFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[PaymentProcessorInterfaceFactory]): PaymentProcessorInterfaceFactory {.discardable.} =
        return PaymentProcessorInterfaceFactory.instance

proc initPaymentProcessorInterfaceFactory*(this: PaymentProcessorInterfaceFactory) =
        this.initFieldsPaymentProcessorInterfaceFactory()
        discard

proc newPaymentProcessorInterfaceFactory*(): PaymentProcessorInterfaceFactory =
    result = jnewNamed(PaymentProcessorInterfaceFactory(), "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory")
    initPaymentProcessorInterfaceFactory(result)

method getInstance*(this: PaymentProcessorInterfaceFactory, transformInfoInterface: TransformInfoInterface): PaymentProcessorInterface {.base, discardable.} =
        try:
            var paymentTransactionInterface: PaymentTransactionInterface = PaymentTransactionInterfaceRequestFactory.getInstance().getInstance(transformInfoInterface)
            var gatewayName: string = paymentTransactionInterface.getOrderHistory().getPaymentMethod()
            if (not StringValidationUtil.getInstance().isEmpty(gatewayName)):
                var paymentType: PaymentType = PaymentTypeUtil.getInstance().get(gatewayName)
                var paymentProcessorInterfaceFactoryInterface: PaymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface()
                return PaymentProcessorInterface(JObject(paymentProcessorInterfaceFactoryInterface.getInstance(transformInfoInterface, paymentTransactionInterface)))
            raise newJException("Exception", "Error Getting PaymentProcessorInterface")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckPaymentProcessorInterfaceFactory() {.used.} =
        discard PaymentProcessorInterfaceFactory.getInstance()
        discard PaymentProcessorInterfaceFactory.instance


when defined(jClinits):
    proc jclinitPaymentProcessorInterfaceFactory*() =
        discard PaymentProcessorInterfaceFactory.instance


