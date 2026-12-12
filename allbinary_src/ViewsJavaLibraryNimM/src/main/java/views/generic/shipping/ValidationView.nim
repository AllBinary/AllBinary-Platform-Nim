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
# package views.generic.shipping

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/generic/shipping/ShippingMethodsView as ShippingMethodsViewModule
export ShippingMethodsViewModule

type
    ValidationView* = ref object of ShippingMethodsView

converter jAsValidationComponentInterface*(value: ValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: ValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: ValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: ValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: ValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView
proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: ValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: ValidationView): string {.base, discardable.}
method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/globals/MESSAGES as MESSAGESModule
export MESSAGESModule


proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingMethodsView(this, transformInfoInterface)

proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView =
    result = jnewNamed(ValidationView(), "views.generic.shipping.ValidationView")
    initValidationView(result, transformInfoInterface)

method isValid*(this: ValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: ValidationView): string {.base, discardable.} =
        return MESSAGES.CONTACTADMIN

method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingMethodsView(this).getTransformInfoInterface())

when declared(newValidationViewHook1):
    newValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingMethodsView = newValidationView(transformInfoInterface)

