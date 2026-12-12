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
# package org.allbinary.business.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactoryInterface as PaymentGatewayInterfaceFactoryInterfaceModule
export PaymentGatewayInterfaceFactoryInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule

type
    PaymentGatewayInterfaceFactory* = ref object of PaymentGatewayInterfaceFactoryInterface
        logUtil*: LogUtil

proc newPaymentGatewayInterfaceFactory*(): PaymentGatewayInterfaceFactory
proc initPaymentGatewayInterfaceFactory*(this: PaymentGatewayInterfaceFactory)
method getInstance*(this: PaymentGatewayInterfaceFactory, httpServletRequest: HttpServletRequest): PaymentGatewayInterface {.discardable.}
method getInstance*(this: PaymentGatewayInterfaceFactory, paymentType: BasicPaymentType): PaymentGatewayInterface {.discardable.}
method getInstance*(this: PaymentGatewayInterfaceFactory, hashMap: HashMap): PaymentGatewayInterface {.discardable.}

import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayInterfaceFactory(this: PaymentGatewayInterfaceFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initPaymentGatewayInterfaceFactory*(this: PaymentGatewayInterfaceFactory) =
        this.initFieldsPaymentGatewayInterfaceFactory()
        discard

proc newPaymentGatewayInterfaceFactory*(): PaymentGatewayInterfaceFactory =
    result = jnewNamed(PaymentGatewayInterfaceFactory(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory")
    initPaymentGatewayInterfaceFactory(result)

method getInstance*(this: PaymentGatewayInterfaceFactory, httpServletRequest: HttpServletRequest): PaymentGatewayInterface {.discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                this.logUtil.putF("Getting", this, commonStrings.GET_INSTANCE)
            return this.getInstance(newRequestParams(httpServletRequest).toHashMap())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(HttpServletRequest)", e)
            raise e

method getInstance*(this: PaymentGatewayInterfaceFactory, paymentType: BasicPaymentType): PaymentGatewayInterface {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(PaymentGatewayData.NAME.toString(), paymentType.getName())
        return this.getInstance(hashMap)

method getInstance*(this: PaymentGatewayInterfaceFactory, hashMap: HashMap): PaymentGatewayInterface {.discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            var gatewayName: string = jCastString(hashMap.get(PaymentGatewayData.NAME.toString()))
            var paymentType: BasicPaymentType = BasicPaymentTypeUtil.getInstance().get(gatewayName)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                this.logUtil.putF(jstr(jstr(jstr("Getting PaymentGatewayInterface for PaymentType: ") & jstr(paymentType.getName())) & jstr(" with: ")) & jstr(hashMap), this, commonStrings.GET_INSTANCE)
            var paymentGatewayInterfaceFactoryInterface: PaymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface()
            return paymentGatewayInterfaceFactoryInterface.getInstance(hashMap)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            raise e

