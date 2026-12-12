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
    AddValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: AddValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newAddValidationView*(transformInfoInterface: TransformInfoInterface): AddValidationView
proc initAddValidationView*(this: AddValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddValidationView): bool {.base, discardable.}
method validationInfo*(this: AddValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: AddValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: AddValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule


proc initAddValidationView*(this: AddValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newAddValidationView*(transformInfoInterface: TransformInfoInterface): AddValidationView =
    result = jnewNamed(AddValidationView(), "views.generic.address.shipping.AddValidationView")
    initAddValidationView(result, transformInfoInterface)

method isValid*(this: AddValidationView): bool {.base, discardable.} =
        this.streetAddress = newStreetAddress(this.getRequest())
        if this.streetAddress.isValid() == false:
            return false
        return true

method validationInfo*(this: AddValidationView): string {.base, discardable.} =
        return this.streetAddress.validationInfo()

method toValidationInfoDoc*(this: AddValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: AddValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newAddValidationViewHook1):
    newAddValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newAddValidationView(transformInfoInterface)

