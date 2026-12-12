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
    UpdateValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: UpdateValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UpdateValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UpdateValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UpdateValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UpdateValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newUpdateValidationView*(transformInfoInterface: TransformInfoInterface): UpdateValidationView
proc initUpdateValidationView*(this: UpdateValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: UpdateValidationView): bool {.base, discardable.}
method validationInfo*(this: UpdateValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: UpdateValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: UpdateValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: UpdateValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule


proc initUpdateValidationView*(this: UpdateValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newUpdateValidationView*(transformInfoInterface: TransformInfoInterface): UpdateValidationView =
    result = jnewNamed(UpdateValidationView(), "views.generic.address.shipping.UpdateValidationView")
    initUpdateValidationView(result, transformInfoInterface)

method isValid*(this: UpdateValidationView): bool {.base, discardable.} =
        this.streetAddress = newStreetAddress(this.getRequest())
        if this.streetAddress.isValid() == false:
            return false
        return this.streetAddress.isValid()

method validationInfo*(this: UpdateValidationView): string {.base, discardable.} =
        return this.streetAddress.validationInfo()

method toValidationInfoDoc*(this: UpdateValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UpdateValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: UpdateValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newUpdateValidationViewHook1):
    newUpdateValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newUpdateValidationView(transformInfoInterface)

