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
# package views.admin.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    PaymentGatewayComponent* = ref object of HttpStoreComponentView
        logUtilOfPaymentGatewayComponent*: LogUtil
        paymentGatewayInterface*: PaymentGatewayInterface

proc newPaymentGatewayComponent*(transformInfoInterface: TransformInfoInterface, paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayComponent
proc initPaymentGatewayComponent*(this: PaymentGatewayComponent, transformInfoInterface: TransformInfoInterface, paymentGatewayInterface: PaymentGatewayInterface)
method addDomNodeInterfaces*(this: PaymentGatewayComponent) {.base.}
method view*(this: PaymentGatewayComponent): string {.discardable.}

import org/allbinary/business/user/commerce/money/payment/gateway/modules/gateway/PaymentGatewayDomNodeFactoryInterface as PaymentGatewayDomNodeFactoryInterfaceModule
export PaymentGatewayDomNodeFactoryInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayComponent(this: PaymentGatewayComponent) =
    this.logUtilOfPaymentGatewayComponent = LogUtil.getInstance()
    
    discard

proc initPaymentGatewayComponent*(this: PaymentGatewayComponent, transformInfoInterface: TransformInfoInterface, paymentGatewayInterface: PaymentGatewayInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsPaymentGatewayComponent()
        this.paymentGatewayInterface = paymentGatewayInterface

proc newPaymentGatewayComponent*(transformInfoInterface: TransformInfoInterface, paymentGatewayInterface: PaymentGatewayInterface): PaymentGatewayComponent =
    result = jnewNamed(PaymentGatewayComponent(), "views.admin.payment.gateway.PaymentGatewayComponent")
    initPaymentGatewayComponent(result, transformInfoInterface, paymentGatewayInterface)

method addDomNodeInterfaces*(this: PaymentGatewayComponent) {.base.} =
        var paymentType: BasicPaymentType = BasicPaymentTypeUtil.getInstance().get(this.paymentGatewayInterface.getName())
        var paymentGatewayDomNodeFactoryInterface: PaymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface()
        var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(paymentGatewayDomNodeFactoryInterface.getInstance(this.paymentGatewayInterface)))
        this.addDomNodeInterface(domNodeInterface)

method view*(this: PaymentGatewayComponent): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view payment gateway"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtilOfPaymentGatewayComponent.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

when declared(newPaymentGatewayComponentHook2):
    newPaymentGatewayComponentHook2 = proc (transformInfoInterface: TransformInfoInterface, paymentGatewayInterface: PaymentGatewayInterface): HttpStoreComponentView = newPaymentGatewayComponent(transformInfoInterface, paymentGatewayInterface)

