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
# package views.generic.address.shipping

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
import views/generic/address/shipping/ShippingAddressView as ShippingAddressViewModule
export ShippingAddressViewModule

type
    SelectValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: SelectValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: SelectValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: SelectValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: SelectValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: SelectValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newSelectValidationView*(transformInfoInterface: TransformInfoInterface): SelectValidationView
proc initSelectValidationView*(this: SelectValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: SelectValidationView): bool {.base, discardable.}
method validationInfo*(this: SelectValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: SelectValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: SelectValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: SelectValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/globals/MESSAGES as MESSAGESModule
export MESSAGESModule


proc initSelectValidationView*(this: SelectValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newSelectValidationView*(transformInfoInterface: TransformInfoInterface): SelectValidationView =
    result = jnewNamed(SelectValidationView(), "views.generic.address.shipping.SelectValidationView")
    initSelectValidationView(result, transformInfoInterface)

method isValid*(this: SelectValidationView): bool {.base, discardable.} =
        return true

method validationInfo*(this: SelectValidationView): string {.base, discardable.} =
        return MESSAGES.CONTACTADMIN

method toValidationInfoDoc*(this: SelectValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: SelectValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: SelectValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newSelectValidationViewHook1):
    newSelectValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newSelectValidationView(transformInfoInterface)

