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
    NewValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: NewValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newNewValidationView*(transformInfoInterface: TransformInfoInterface): NewValidationView
proc initNewValidationView*(this: NewValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: NewValidationView): bool {.base, discardable.}
method validationInfo*(this: NewValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: NewValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: NewValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule


proc initNewValidationView*(this: NewValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newNewValidationView*(transformInfoInterface: TransformInfoInterface): NewValidationView =
    result = jnewNamed(NewValidationView(), "views.generic.address.shipping.NewValidationView")
    initNewValidationView(result, transformInfoInterface)

method isValid*(this: NewValidationView): bool {.base, discardable.} =
        this.streetAddress = newStreetAddress()
        return true

method validationInfo*(this: NewValidationView): string {.base, discardable.} =
        return "Please contact the administrator."

method toValidationInfoDoc*(this: NewValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: NewValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newNewValidationViewHook1):
    newNewValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newNewValidationView(transformInfoInterface)

