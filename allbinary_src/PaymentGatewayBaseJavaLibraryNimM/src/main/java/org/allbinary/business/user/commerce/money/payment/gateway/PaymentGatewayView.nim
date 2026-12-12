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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule

type
    PaymentGatewayView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        paymentGatewayInterface*: PaymentGatewayInterface

proc newPaymentGatewayView*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayView
proc initPaymentGatewayView*(this: PaymentGatewayView, paymentGatewayInterface: PaymentGatewayInterface)
method getPaymentGatewayInterface*(this: PaymentGatewayView): PaymentGatewayInterface {.base, discardable.}
method toHashMap*(this: PaymentGatewayView): HashMap {.base, discardable.}
method toXmlNode*(this: PaymentGatewayView, document: Document): Node {.discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayMapping as PaymentGatewayMappingModule
export PaymentGatewayMappingModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayView(this: PaymentGatewayView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initPaymentGatewayView*(this: PaymentGatewayView, paymentGatewayInterface: PaymentGatewayInterface) =
        this.initFieldsPaymentGatewayView()
        this.paymentGatewayInterface = paymentGatewayInterface

proc newPaymentGatewayView*(paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayView =
    result = jnewNamed(PaymentGatewayView(), "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView")
    initPaymentGatewayView(result, paymentGatewayInterface)

method getPaymentGatewayInterface*(this: PaymentGatewayView): PaymentGatewayInterface {.base, discardable.} =
        return this.paymentGatewayInterface

method toHashMap*(this: PaymentGatewayView): HashMap {.base, discardable.} =
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        return hashMap

method toXmlNode*(this: PaymentGatewayView, document: Document): Node {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(this.commonStrings.START, this, "toXmlNode")
            let hashMap: HashMap = newPaymentGatewayMapping(this.paymentGatewayInterface).toHashMap()
            hashMap.putAll(this.toHashMap())
            let paymentGatewayNode: Node = ModDomHelper.createNodeWithValueNodes(document, PaymentGatewayData.NAME.toString(), hashMap)
            return paymentGatewayNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode", e)
            raise e

