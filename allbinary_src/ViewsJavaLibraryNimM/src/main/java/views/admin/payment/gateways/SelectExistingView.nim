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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/admin/payment/gateway/PaymentGatewayViewAbstract as PaymentGatewayViewAbstractModule
export PaymentGatewayViewAbstractModule

type
    SelectExistingView* = ref object of PaymentGatewayViewAbstract
        logUtilOfSelectExistingView*: LogUtil

proc newSelectExistingView*(transformInfoInterface: TransformInfoInterface): SelectExistingView
proc initSelectExistingView*(this: SelectExistingView, transformInfoInterface: TransformInfoInterface)
method view*(this: SelectExistingView): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory as PaymentGatewayEntityFactoryModule
export PaymentGatewayEntityFactoryModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityInterface as PaymentGatewayEntityInterfaceModule
export PaymentGatewayEntityInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/admin/payment/gateways/PaymentGatewaysView as PaymentGatewaysViewModule
export PaymentGatewaysViewModule


# Java field initializers run after the base initializer
proc initFieldsSelectExistingView(this: SelectExistingView) =
    this.logUtilOfSelectExistingView = LogUtil.getInstance()
    discard

proc initSelectExistingView*(this: SelectExistingView, transformInfoInterface: TransformInfoInterface) =
        initPaymentGatewayViewAbstract(this, transformInfoInterface)
        this.initFieldsSelectExistingView()

proc newSelectExistingView*(transformInfoInterface: TransformInfoInterface): SelectExistingView =
    result = jnewNamed(SelectExistingView(), "views.admin.payment.gateways.SelectExistingView")
    initSelectExistingView(result, transformInfoInterface)

method view*(this: SelectExistingView): string {.base, discardable.} =
        try:
            var paymentGatewayEntityInterface: PaymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance()
            var existingGateways: BasicArrayList = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.getPaymentGatewayPrimaryKey().getStoreName())
            return newPaymentGatewaysView(this.getTransformInfoInterface(), existingGateways).view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfSelectExistingView.put(this.commonStrings.EXCEPTION, this, "view", e)
            raise e

when declared(newSelectExistingViewHook1):
    newSelectExistingViewHook1 = proc (transformInfoInterface: TransformInfoInterface): PaymentGatewayViewAbstract = newSelectExistingView(transformInfoInterface)

