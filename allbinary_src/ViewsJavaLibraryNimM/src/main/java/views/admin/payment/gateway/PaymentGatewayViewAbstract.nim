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
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayPrimaryKey as PaymentGatewayPrimaryKeyModule
export PaymentGatewayPrimaryKeyModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpComposite as TransformInfoHttpCompositeModule
export TransformInfoHttpCompositeModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    PaymentGatewayViewAbstract* = ref object of TransformInfoHttpComposite
        paymentGatewayPrimaryKey*: PaymentGatewayPrimaryKey

proc newPaymentGatewayViewAbstract*(transformInfoInterface: TransformInfoInterface): PaymentGatewayViewAbstract
proc initPaymentGatewayViewAbstract*(this: PaymentGatewayViewAbstract, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: PaymentGatewayViewAbstract, request: HttpServletRequest) {.base.}
method getPaymentGatewayPrimaryKey*(this: PaymentGatewayViewAbstract): PaymentGatewayPrimaryKey {.base, discardable.}
method setPaymentGatewayPrimaryKey*(this: PaymentGatewayViewAbstract, paymentGatewayPrimaryKey: PaymentGatewayPrimaryKey) {.base.}

import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayViewAbstract(this: PaymentGatewayViewAbstract) =
    
    discard

proc initPaymentGatewayViewAbstract*(this: PaymentGatewayViewAbstract, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoHttpComposite(this, transformInfoInterface)
        this.initFieldsPaymentGatewayViewAbstract()
        this.getFormData(HttpServletRequest(JObject(this.getPageContext().getRequest())))

proc newPaymentGatewayViewAbstract*(transformInfoInterface: TransformInfoInterface): PaymentGatewayViewAbstract =
    result = jnewNamed(PaymentGatewayViewAbstract(), "views.admin.payment.gateway.PaymentGatewayViewAbstract")
    initPaymentGatewayViewAbstract(result, transformInfoInterface)

method getFormData*(this: PaymentGatewayViewAbstract, request: HttpServletRequest) {.base.} =
        var storeName: string = this.getWeblisketSession().getStoreName()
        var gatewayName: string = request.getParameter(PaymentGatewayData.NAME.toString())
        this.setPaymentGatewayPrimaryKey(newPaymentGatewayPrimaryKey(storeName, gatewayName))

method getPaymentGatewayPrimaryKey*(this: PaymentGatewayViewAbstract): PaymentGatewayPrimaryKey {.base, discardable.} =
        return this.paymentGatewayPrimaryKey

method setPaymentGatewayPrimaryKey*(this: PaymentGatewayViewAbstract, paymentGatewayPrimaryKey: PaymentGatewayPrimaryKey) {.base.} =
        this.paymentGatewayPrimaryKey = paymentGatewayPrimaryKey

when declared(newPaymentGatewayViewAbstractHook1):
    newPaymentGatewayViewAbstractHook1 = proc (transformInfoInterface: TransformInfoInterface): TransformInfoHttpComposite = newPaymentGatewayViewAbstract(transformInfoInterface)

