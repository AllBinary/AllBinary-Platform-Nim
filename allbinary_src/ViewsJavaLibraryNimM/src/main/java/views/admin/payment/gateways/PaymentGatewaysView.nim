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
# package views.admin.payment.gateways

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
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
    PaymentGatewaysView* = ref object of HttpStoreComponentView
        logUtilOfPaymentGatewaysView*: LogUtil
        paymentGatewayVector*: BasicArrayList

converter jAsDomNodeInterface*(value: PaymentGatewaysView): DomNodeInterface = cast[DomNodeInterface](value)
proc newPaymentGatewaysView*(transformInfoInterface: TransformInfoInterface, gatewayVector: BasicArrayList): PaymentGatewaysView
proc initPaymentGatewaysView*(this: PaymentGatewaysView, transformInfoInterface: TransformInfoInterface, gatewayVector: BasicArrayList)
method toXmlNode*(this: PaymentGatewaysView, document: Document): Node {.base, discardable.}
method addDomNodeInterfaces*(this: PaymentGatewaysView) {.base.}
method view*(this: PaymentGatewaysView): string {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewaysData as PaymentGatewaysDataModule
export PaymentGatewaysDataModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/business/user/commerce/money/payment/types/PaymentTypeUtil as PaymentTypeUtilModule
export PaymentTypeUtilModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewaysView(this: PaymentGatewaysView) =
    this.logUtilOfPaymentGatewaysView = LogUtil.getInstance()
    
    discard

proc initPaymentGatewaysView*(this: PaymentGatewaysView, transformInfoInterface: TransformInfoInterface, gatewayVector: BasicArrayList) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsPaymentGatewaysView()
        this.paymentGatewayVector = gatewayVector

proc newPaymentGatewaysView*(transformInfoInterface: TransformInfoInterface, gatewayVector: BasicArrayList): PaymentGatewaysView =
    result = jnewNamed(PaymentGatewaysView(), "views.admin.payment.gateways.PaymentGatewaysView")
    initPaymentGatewaysView(result, transformInfoInterface, gatewayVector)

method toXmlNode*(this: PaymentGatewaysView, document: Document): Node {.base, discardable.} =
        try:
            var storeName: string = this.getTransformInfoInterface().getStoreName()
            var paymentGatewaysNode: Node = document.createElement(PaymentGatewaysData.NAME)
            var size: int32 = this.paymentGatewayVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var paymentType: BasicPaymentType = BasicPaymentType(JObject(this.paymentGatewayVector.get(index)))
                    var hashMap: HashMap = paymentType.toHashMap()
                    hashMap.put(EntryData.getInstance().DEFAULT, PaymentTypeUtil.getInstance().getDefault(storeName).getBasicPaymentType().getName())
                    var paymentGatewayNode: Node = ModDomHelper.createNodeWithValueNodes(document, PaymentGatewayData.NAME.toString(), hashMap)
                    paymentGatewaysNode.appendChild(paymentGatewayNode)
            return paymentGatewaysNode
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR):
                this.logUtilOfPaymentGatewaysView.put(this.commonStrings.FAILURE, this, "toXmlNode", e)
            raise e

method addDomNodeInterfaces*(this: PaymentGatewaysView) {.base.} =
        this.addDomNodeInterface(DomNodeInterface(JObject(this)))

method view*(this: PaymentGatewaysView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view payment gateways"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfPaymentGatewaysView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

when declared(newPaymentGatewaysViewHook2):
    newPaymentGatewaysViewHook2 = proc (transformInfoInterface: TransformInfoInterface, gatewayVector: BasicArrayList): HttpStoreComponentView = newPaymentGatewaysView(transformInfoInterface, gatewayVector)

