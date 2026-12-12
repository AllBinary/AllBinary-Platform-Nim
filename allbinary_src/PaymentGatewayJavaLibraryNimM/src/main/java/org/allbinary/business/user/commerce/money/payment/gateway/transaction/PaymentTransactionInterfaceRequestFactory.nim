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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterface as PaymentTransactionInterfaceModule
export PaymentTransactionInterfaceModule

type
    PaymentTransactionInterfaceRequestFactory* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newPaymentTransactionInterfaceRequestFactory*(): PaymentTransactionInterfaceRequestFactory
proc initPaymentTransactionInterfaceRequestFactory*(this: PaymentTransactionInterfaceRequestFactory)
proc getInstance*(t: typedesc[PaymentTransactionInterfaceRequestFactory]): PaymentTransactionInterfaceRequestFactory {.discardable.}
method getInstance*(this: PaymentTransactionInterfaceRequestFactory, transformInfoInterface: TransformInfoInterface): PaymentTransactionInterface {.base, discardable.}
method generateFromTestData*(this: PaymentTransactionInterfaceRequestFactory, transformInfoInterface: TransformInfoInterface): PaymentTransactionInterface {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/basket/Basket as BasketModule
export BasketModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/commerce/money/payment/types/TenderTypeFactory as TenderTypeFactoryModule
export TenderTypeFactoryModule
import org/allbinary/business/user/commerce/money/payment/types/TransactionTypeFactory as TransactionTypeFactoryModule
export TransactionTypeFactoryModule
import org/allbinary/data/generator/OrderIdGenerator as OrderIdGeneratorModule
export OrderIdGeneratorModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityInterface as OrderHistoryEntityInterfaceModule
export OrderHistoryEntityInterfaceModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionInterfaceFactory as PaymentTransactionInterfaceFactoryModule
export PaymentTransactionInterfaceFactoryModule

var PaymentTransactionInterfaceRequestFactory_instanceValue: PaymentTransactionInterfaceRequestFactory
var PaymentTransactionInterfaceRequestFactory_instanceSet = false
var PaymentTransactionInterfaceRequestFactory_instanceFailed = false
proc instance*(t: typedesc[PaymentTransactionInterfaceRequestFactory]): PaymentTransactionInterfaceRequestFactory =
    if not PaymentTransactionInterfaceRequestFactory_instanceSet:
        PaymentTransactionInterfaceRequestFactory_instanceSet = true
        try:
            PaymentTransactionInterfaceRequestFactory_instanceValue = newPaymentTransactionInterfaceRequestFactory()
        except JException:
            PaymentTransactionInterfaceRequestFactory_instanceFailed = true
            raise
    elif PaymentTransactionInterfaceRequestFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PaymentTransactionInterfaceRequestFactory")
    PaymentTransactionInterfaceRequestFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionInterfaceRequestFactory(this: PaymentTransactionInterfaceRequestFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc getInstance*(t: typedesc[PaymentTransactionInterfaceRequestFactory]): PaymentTransactionInterfaceRequestFactory {.discardable.} =
        return PaymentTransactionInterfaceRequestFactory.instance

proc initPaymentTransactionInterfaceRequestFactory*(this: PaymentTransactionInterfaceRequestFactory) =
        this.initFieldsPaymentTransactionInterfaceRequestFactory()
        discard

proc newPaymentTransactionInterfaceRequestFactory*(): PaymentTransactionInterfaceRequestFactory =
    result = jnewNamed(PaymentTransactionInterfaceRequestFactory(), "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory")
    initPaymentTransactionInterfaceRequestFactory(result)

method getInstance*(this: PaymentTransactionInterfaceRequestFactory, transformInfoInterface: TransformInfoInterface): PaymentTransactionInterface {.base, discardable.} =
        try:
            var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
            var pageContext: PageContext = httpTransformInfoInterface.getPageContext()
            var httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
            var command: string = httpServletRequest.getParameter(GLOBALS2.ADMINCOMMAND)
            if (not jIsNil(command)) and jCompareTo(command, GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0:
                return this.generateFromTestData(transformInfoInterface)
            else:
                var propertiesHashMap: HashMap = httpTransformInfoInterface.getPropertiesHashMap()
                var weblisketSession: WeblisketSession = newWeblisketSession(propertiesHashMap, pageContext)
                var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName())
                var order: OrderInterface = weblisketSession.getOrder()
                var orderId: string = order.getId()
                var orderHistoryEntityInterface: OrderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance()
                var orderReview: OrderHistory = orderHistoryEntityInterface.getOrder(orderId)
                var orderPaymentInfo: Payment = orderReview.getPaymentInfo()
                orderPaymentInfo.setTransactionType(TransactionTypeFactory.getInstance().SALE.toString())
                orderPaymentInfo.setTenderType(TenderTypeFactory.getInstance().CREDITCARD.toString())
                orderReview.setPaymentInfo(orderPaymentInfo)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT):
                    this.logUtil.putF(orderReview.getId(), this, "getPaymentTransactionInterface()")
                var paymentTransactionInterface: PaymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance().getInstance(orderReview)
                return paymentTransactionInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getPaymentTransactionInterface()", e)
            raise e

method generateFromTestData*(this: PaymentTransactionInterfaceRequestFactory, transformInfoInterface: TransformInfoInterface): PaymentTransactionInterface {.base, discardable.} =
        try:
            var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
            var propertiesHashMap: HashMap = httpTransformInfoInterface.getPropertiesHashMap()
            var pageContext: PageContext = httpTransformInfoInterface.getPageContext()
            var weblisketSession: WeblisketSession = newWeblisketSession(propertiesHashMap, pageContext)
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName())
            var httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
            var gatewayName: string = jCastString(weblisketSession.getPaymentMethod())
            if StringValidationUtil.getInstance().isEmpty(gatewayName):
                gatewayName = httpServletRequest.getParameter(PaymentGatewayData.NAME.toString())
            var transactionType: string = httpServletRequest.getParameter(PaymentData.TRANSACTIONTYPE)
            var tenderType: string = httpServletRequest.getParameter(PaymentData.TENDERTYPE)
            var payment: Payment = newPayment()
            payment.setTransactionType(transactionType)
            payment.setTenderType(tenderType)
            var orderReview: OrderHistory = newOrderHistory(newBasket())
            orderReview.setStoreName(storeFrontInterface.getName())
            orderReview.setPaymentMethod(gatewayName)
            orderReview.setUserName("testing")
            var orderId: string = httpServletRequest.getParameter("orderNumber")
            if (jIsNil(orderId)) or jCompareTo(orderId, StringUtil.getInstance().EMPTY_STRING) == 0:
                orderId = newOrderIdGenerator().getNext()
                orderReview.setId(orderId)
                var account: string = httpServletRequest.getParameter("account")
                var expirationDate: string = httpServletRequest.getParameter("expirationDate")
                var checkNumber: string = httpServletRequest.getParameter("checkNumber")
                var driversLicense: string = httpServletRequest.getParameter("driversLicense")
                var magneticInkCheckReader: string = httpServletRequest.getParameter("magneticInkCheckReader")
                var aba: string = httpServletRequest.getParameter("aba")
                var accountType: string = httpServletRequest.getParameter("accountType")
                var name: string = httpServletRequest.getParameter("name")
                payment.setName(name)
                payment.setNumber(account)
                payment.setExpiration(expirationDate)
                payment.setCheckNumber(checkNumber)
                payment.setDriversLicense(driversLicense)
                payment.setMagneticInkCheckReader(magneticInkCheckReader)
                payment.setAba(aba)
                payment.setAccountType(accountType)
                var street: string = httpServletRequest.getParameter("street")
                var city: string = httpServletRequest.getParameter("city")
                var state: string = httpServletRequest.getParameter("state")
                var zip: string = httpServletRequest.getParameter("zip")
                var streetAddress: StreetAddress = newStreetAddress()
                streetAddress.setName(name)
                streetAddress.setStreet(street)
                streetAddress.setCity(city)
                streetAddress.setState(state)
                streetAddress.setCode(zip)
                var email: string = httpServletRequest.getParameter("email")
                var amount: string = httpServletRequest.getParameter("amount")
                orderReview.setTotal(newMoney(amount))
                orderReview.setBillingAddress(streetAddress)
                discard
            else:
                orderReview.setId(orderId)
            orderReview.setPaymentInfo(payment)
            var paymentTransactionInterface: PaymentTransactionInterface = PaymentTransactionInterfaceFactory.getInstance().getInstance(orderReview)
            return paymentTransactionInterface
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generatePaymentTransactionInterfaceFromTestData()", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckPaymentTransactionInterfaceRequestFactory() {.used.} =
        discard PaymentTransactionInterfaceRequestFactory.getInstance()
        discard PaymentTransactionInterfaceRequestFactory.instance


when defined(jClinits):
    proc jclinitPaymentTransactionInterfaceRequestFactory*() =
        discard PaymentTransactionInterfaceRequestFactory.instance


