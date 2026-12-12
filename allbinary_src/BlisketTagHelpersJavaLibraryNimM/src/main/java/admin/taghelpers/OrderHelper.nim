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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    OrderHelper* = ref object of TagHelper
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        storeFrontInterface*: StoreFrontInterface
        propertiesHashMap*: HashMap
        pageContext*: PageContext
        request*: HttpServletRequest

proc newOrderHelper*(propertiesHashMap: HashMap, pageContext: PageContext): OrderHelper
proc initOrderHelper*(this: OrderHelper, propertiesHashMap: HashMap, pageContext: PageContext)
method setPaymentGateway*(this: OrderHelper): bool {.base, discardable.}
method process*(this: OrderHelper): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/OrderProcessorUtil as OrderProcessorUtilModule
export OrderProcessorUtilModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntity as PaymentGatewayEntityModule
export PaymentGatewayEntityModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory as PaymentGatewayEntityFactoryModule
export PaymentGatewayEntityFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHelper(this: OrderHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    discard

proc initOrderHelper*(this: OrderHelper, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsOrderHelper()
        this.propertiesHashMap = propertiesHashMap
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        var storeName: string = jCastString(propertiesHashMap.get(StoreFrontData.getInstance().NAME))
        if (not StringValidationUtil.getInstance().isEmpty(storeName)):
            this.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
        this.weblisketSession = newWeblisketSession(this.propertiesHashMap, this.pageContext)

proc newOrderHelper*(propertiesHashMap: HashMap, pageContext: PageContext): OrderHelper =
    result = jnewNamed(OrderHelper(), "admin.taghelpers.OrderHelper")
    initOrderHelper(result, propertiesHashMap, pageContext)

method setPaymentGateway*(this: OrderHelper): bool {.base, discardable.} =
        try:
            var paymentGatewayBoolean: bool = false
            var orderInterface: OrderInterface = this.weblisketSession.getOrder()
            var requestPaymentGateway: string = jCastString(this.request.getParameter(PaymentGatewayData.NAME.toString()))
            if (not StringValidationUtil.getInstance().isEmpty(requestPaymentGateway)):
                this.weblisketSession.setPaymentMethod(requestPaymentGateway)
                orderInterface.setPaymentMethod(requestPaymentGateway)
                paymentGatewayBoolean = true
            var paymentGatewayEntityInterface: PaymentGatewayEntity = PaymentGatewayEntity(JObject(PaymentGatewayEntityFactory.getInstance()))
            var paymentTypeVector: BasicArrayList = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.weblisketSession.getStoreName())
            if paymentTypeVector.size() == 1:
                var paymentType: BasicPaymentType = BasicPaymentType(JObject(paymentTypeVector.get(0)))
                var paymentGatewayInterface: PaymentGatewayInterface = PaymentGatewayInterface(JObject(paymentGatewayEntityInterface.getPaymentGatewayInterface(this.weblisketSession.getStoreName(), paymentType)))
                var paymentGateway: string = paymentGatewayInterface.getName()
                this.weblisketSession.setPaymentMethod(paymentGateway)
                orderInterface.setPaymentMethod(paymentGateway)
                paymentGatewayBoolean = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Successfully set PaymentGateway Order: ")
                stringBuffer.append(orderInterface.getId())
                stringBuffer.append(" to: ")
                stringBuffer.append(orderInterface.getPaymentMethod())
                this.logUtil.putF(stringBuffer.toString(), this, "setPaymentGateway()")
            return paymentGatewayBoolean
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Failed to set PaymentGateway for Order: ")
                try:
                    var orderInterface: OrderInterface = this.weblisketSession.getOrder()
                    if (not jIsNil(orderInterface)):
                        stringBuffer.append(orderInterface.getId())
                        stringBuffer.append(" to: ")
                        stringBuffer.append(orderInterface.getPaymentMethod())
                except CatchableError as jcaught:
                    let ex = jToException(jcaught)
                    stringBuffer.append(" Exception Getting")
                this.logUtil.put(stringBuffer.toString(), this, "setPaymentGateway()", e)
            return false

method process*(this: OrderHelper): string {.base, discardable.} =
        try:
            var order: OrderInterface = this.weblisketSession.getOrder()
            order.setStoreName(this.storeFrontInterface.getName())
            var jresult: string = OrderProcessorUtil.getInstance().process(this.weblisketSession.getUserName(), Order(JObject(order)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(jstr("Successfully Processed Order: ") & jstr(jresult), this, "processOrder()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Failed to Process Order: ")
            try:
                stringBuffer.append(this.weblisketSession.getOrder().getId())
            except CatchableError as jcaught:
                let ex = jToException(jcaught)
                stringBuffer.append(" Exception Getting Id")
            let error: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
            return error

when declared(newOrderHelperHook2):
    newOrderHelperHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TagHelper = newOrderHelper(propertiesHashMap, pageContext)

