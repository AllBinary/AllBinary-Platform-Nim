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
# package views.generic.order

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/generic/order/OrderView as OrderViewModule
export OrderViewModule

type
    ValidationView* = ref object of OrderView
        logUtilOfValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: ValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: ValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: ValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: ValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: ValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView
proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: ValidationView): bool {.base, discardable.}
method validationInfo*(this: ValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/commerce/inventory/order/OrderHistoryFactory as OrderHistoryFactoryModule
export OrderHistoryFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntity as OrderItemsEntityModule
export OrderItemsEntityModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsValidationView(this: ValidationView) =
    this.logUtilOfValidationView = LogUtil.getInstance()
    discard

proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface) =
        initOrderView(this, transformInfoInterface)
        this.initFieldsValidationView()

proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView =
    result = jnewNamed(ValidationView(), "views.generic.order.ValidationView")
    initValidationView(result, transformInfoInterface)

method isValid*(this: ValidationView): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if this.order.isIdValid() == false:
                return false
            else:
                this.orderHistory = OrderHistoryFactory.getInstance(this.order.getId())
                if (jIsNil(this.orderHistory)) or this.orderHistory.isValid() == false:
                    return false
                var orderItems: OrderItemsEntity = newOrderItemsEntity()
                this.basketReview = orderItems.getBasketReview(this.order.getId())
                if (jIsNil(this.basketReview)) or this.basketReview.isValid() == false:
                    return false
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfValidationView.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: ValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if this.order.isIdValid() == false:
                stringBuffer.append(this.order.getIdValidationInfo())
                discard
            else:
                this.orderHistory = OrderHistoryFactory.getInstance(this.order.getId())
                if (jIsNil(this.orderHistory)) or this.orderHistory.isValid() == false:
                    stringBuffer.append("Order History data error for: ")
                    stringBuffer.append(this.order.getId())
                    stringBuffer.append("<br />")
                var orderItems: OrderItemsEntity = newOrderItemsEntity()
                this.basketReview = orderItems.getBasketReview(this.order.getId())
                if (jIsNil(this.basketReview)):
                    stringBuffer.append("Order Items data error - does not exist for: ")
                    stringBuffer.append(this.order.getId())
                    stringBuffer.append("<br />")
                    discard
                elif this.basketReview.isValid() == false:
                    stringBuffer.append("Order Items data error - not valid for: ")
                    stringBuffer.append(this.order.getId())
                    stringBuffer.append("<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.} =
        return procCall(OrderView(this).getTransformInfoInterface())

when declared(newValidationViewHook1):
    newValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): OrderView = newValidationView(transformInfoInterface)

