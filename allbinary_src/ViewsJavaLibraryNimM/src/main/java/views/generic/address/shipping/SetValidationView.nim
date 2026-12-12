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
    SetValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: SetValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: SetValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: SetValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: SetValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: SetValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newSetValidationView*(transformInfoInterface: TransformInfoInterface): SetValidationView
proc initSetValidationView*(this: SetValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: SetValidationView): bool {.base, discardable.}
method validationInfo*(this: SetValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: SetValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: SetValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: SetValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/globals/MESSAGES as MESSAGESModule
export MESSAGESModule


proc initSetValidationView*(this: SetValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newSetValidationView*(transformInfoInterface: TransformInfoInterface): SetValidationView =
    result = jnewNamed(SetValidationView(), "views.generic.address.shipping.SetValidationView")
    initSetValidationView(result, transformInfoInterface)

method isValid*(this: SetValidationView): bool {.base, discardable.} =
        return true

method validationInfo*(this: SetValidationView): string {.base, discardable.} =
        return MESSAGES.CONTACTADMIN

method toValidationInfoDoc*(this: SetValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: SetValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: SetValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newSetValidationViewHook1):
    newSetValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newSetValidationView(transformInfoInterface)

