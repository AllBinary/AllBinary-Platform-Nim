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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/admin/payment/gateway/PaymentGatewayViewAbstract as PaymentGatewayViewAbstractModule
export PaymentGatewayViewAbstractModule

type
    GatewayView* = ref object of PaymentGatewayViewAbstract
        logUtilOfGatewayView*: LogUtil

proc newGatewayView*(transformInfoInterface: TransformInfoInterface): GatewayView
proc initGatewayView*(this: GatewayView, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: GatewayView, request: HttpServletRequest)
method view*(this: GatewayView): string {.base, discardable.}

import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory as PaymentGatewayEntityFactoryModule
export PaymentGatewayEntityFactoryModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/admin/payment/gateway/PaymentGatewayComponent as PaymentGatewayComponentModule
export PaymentGatewayComponentModule


# Java field initializers run after the base initializer
proc initFieldsGatewayView(this: GatewayView) =
    this.logUtilOfGatewayView = LogUtil.getInstance()
    discard

proc initGatewayView*(this: GatewayView, transformInfoInterface: TransformInfoInterface) =
        initPaymentGatewayViewAbstract(this, transformInfoInterface)
        this.initFieldsGatewayView()

proc newGatewayView*(transformInfoInterface: TransformInfoInterface): GatewayView =
    result = jnewNamed(GatewayView(), "views.admin.payment.gateway.GatewayView")
    initGatewayView(result, transformInfoInterface)

method getFormData*(this: GatewayView, request: HttpServletRequest) =
        jSuperStatement(procCall(PaymentGatewayViewAbstract(this).getFormData(request)))
        if StringValidationUtil.getInstance().isEmpty(this.getPaymentGatewayPrimaryKey().getName()):
            this.getPaymentGatewayPrimaryKey().setName(this.getWeblisketSession().getPaymentMethod())

method view*(this: GatewayView): string {.base, discardable.} =
        try:
            var paymentGatewayInterface: PaymentGatewayInterface = PaymentGatewayEntityFactory.getInstance().getPaymentGatewayInterface(this.getPaymentGatewayPrimaryKey().getStoreName(), BasicPaymentTypeUtil.getInstance().get(this.getPaymentGatewayPrimaryKey().getName()))
            return newPaymentGatewayComponent(this.getTransformInfoInterface(), paymentGatewayInterface).view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfGatewayView.put(this.commonStrings.EXCEPTION, this, "edit()", e)
            raise e

when declared(newGatewayViewHook1):
    newGatewayViewHook1 = proc (transformInfoInterface: TransformInfoInterface): PaymentGatewayViewAbstract = newGatewayView(transformInfoInterface)

