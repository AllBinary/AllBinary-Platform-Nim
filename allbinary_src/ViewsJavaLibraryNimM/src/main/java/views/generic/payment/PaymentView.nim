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
# package views.generic.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    PaymentView* = ref object of HttpStoreComponentView
        logUtilOfPaymentView*: LogUtil

converter jAsDomNodeInterface*(value: PaymentView): DomNodeInterface = cast[DomNodeInterface](value)
proc newPaymentView*(transformInfoInterface: TransformInfoInterface): PaymentView
proc initPaymentView*(this: PaymentView, transformInfoInterface: TransformInfoInterface)
method toXmlNode*(this: PaymentView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: PaymentView) {.base.}
method view*(this: PaymentView): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityFactory as PaymentEntityFactoryModule
export PaymentEntityFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentView(this: PaymentView) =
    this.logUtilOfPaymentView = LogUtil.getInstance()
    discard

proc initPaymentView*(this: PaymentView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsPaymentView()

proc newPaymentView*(transformInfoInterface: TransformInfoInterface): PaymentView =
    result = jnewNamed(PaymentView(), "views.generic.payment.PaymentView")
    initPaymentView(result, transformInfoInterface)

method toXmlNode*(this: PaymentView, document: Document): Node {.base, discardable.} =
        try:
            var paymentNode: Node = document.createElement(PaymentData.PAYMENT)
            document.appendChild(paymentNode)
            var paymentVector: BasicArrayList = PaymentEntityFactory.getInstance().getPaymentEntityInstance().get(this.getWeblisketSession().getUserName())
            var size: int32 = paymentVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var payment: Payment = Payment(JObject(paymentVector.get(index)))
                    paymentNode.appendChild(payment.toXmlNode(document))
            return paymentNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: PaymentView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: PaymentView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view Payment"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfPaymentView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

when declared(newPaymentViewHook1):
    newPaymentViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newPaymentView(transformInfoInterface)

