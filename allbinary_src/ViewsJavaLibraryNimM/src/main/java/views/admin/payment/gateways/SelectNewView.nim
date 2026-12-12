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
    SelectNewView* = ref object of PaymentGatewayViewAbstract
        logUtilOfSelectNewView*: LogUtil

proc newSelectNewView*(transformInfoInterface: TransformInfoInterface): SelectNewView
proc initSelectNewView*(this: SelectNewView, transformInfoInterface: TransformInfoInterface)
method view*(this: SelectNewView): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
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
proc initFieldsSelectNewView(this: SelectNewView) =
    this.logUtilOfSelectNewView = LogUtil.getInstance()
    discard

proc initSelectNewView*(this: SelectNewView, transformInfoInterface: TransformInfoInterface) =
        initPaymentGatewayViewAbstract(this, transformInfoInterface)
        this.initFieldsSelectNewView()

proc newSelectNewView*(transformInfoInterface: TransformInfoInterface): SelectNewView =
    result = jnewNamed(SelectNewView(), "views.admin.payment.gateways.SelectNewView")
    initSelectNewView(result, transformInfoInterface)

method view*(this: SelectNewView): string {.base, discardable.} =
        try:
            var paymentGatewayEntityInterface: PaymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance()
            var existingGateways: BasicArrayList = paymentGatewayEntityInterface.findPaymentTypeVectorByStore(this.getPaymentGatewayPrimaryKey().getStoreName())
            var allGatewaysLessExisting: BasicArrayList = BasicPaymentTypeUtil.getInstance().difference(existingGateways)
            return newPaymentGatewaysView(this.getTransformInfoInterface(), allGatewaysLessExisting).view()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfSelectNewView.put(this.commonStrings.EXCEPTION, this, "view", e)
            raise e

when declared(newSelectNewViewHook1):
    newSelectNewViewHook1 = proc (transformInfoInterface: TransformInfoInterface): PaymentGatewayViewAbstract = newSelectNewView(transformInfoInterface)

