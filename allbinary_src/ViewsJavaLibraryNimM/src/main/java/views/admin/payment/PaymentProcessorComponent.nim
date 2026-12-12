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
# package views.admin.payment

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    PaymentProcessorComponent* = ref object of HttpStoreComponentView
        logUtilOfPaymentProcessorComponent*: LogUtil

proc newPaymentProcessorComponent*(transformInfoInterface: TransformInfoInterface): PaymentProcessorComponent
proc initPaymentProcessorComponent*(this: PaymentProcessorComponent, transformInfoInterface: TransformInfoInterface)
method addDomNodeInterfaces*(this: PaymentProcessorComponent) {.base.}
method view*(this: PaymentProcessorComponent): string {.discardable.}

import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterface as PaymentProcessorInterfaceModule
export PaymentProcessorInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/processor/PaymentProcessorInterfaceFactory as PaymentProcessorInterfaceFactoryModule
export PaymentProcessorInterfaceFactoryModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentProcessorComponent(this: PaymentProcessorComponent) =
    this.logUtilOfPaymentProcessorComponent = LogUtil.getInstance()
    discard

proc initPaymentProcessorComponent*(this: PaymentProcessorComponent, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsPaymentProcessorComponent()

proc newPaymentProcessorComponent*(transformInfoInterface: TransformInfoInterface): PaymentProcessorComponent =
    result = jnewNamed(PaymentProcessorComponent(), "views.admin.payment.PaymentProcessorComponent")
    initPaymentProcessorComponent(result, transformInfoInterface)

method addDomNodeInterfaces*(this: PaymentProcessorComponent) {.base.} =
        var paymentProcessorInterface: PaymentProcessorInterface = PaymentProcessorInterfaceFactory.getInstance().getInstance(this.getTransformInfoInterface())
        paymentProcessorInterface.process()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        httpTransformInfoInterface.getWeblisketSession().removeBasket()
        this.addDomNodeInterface(DomNodeInterface(JObject(paymentProcessorInterface)))

method view*(this: PaymentProcessorComponent): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfPaymentProcessorComponent.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

when declared(newPaymentProcessorComponentHook1):
    newPaymentProcessorComponentHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newPaymentProcessorComponent(transformInfoInterface)

