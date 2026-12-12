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
import views/generic/address/shipping/ShippingAddressesView as ShippingAddressesViewModule
export ShippingAddressesViewModule

type
    ValidationView* = ref object of ShippingAddressesView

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

import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule


proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressesView(this, transformInfoInterface)

proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView =
    result = jnewNamed(ValidationView(), "views.generic.address.shipping.ValidationView")
    initValidationView(result, transformInfoInterface)

method isValid*(this: ValidationView): bool {.base, discardable.} =
        var billingAddressesEntity: ShippingAddressesEntity = newShippingAddressesEntity(this.getWeblisketSession().getUserName())
        this.streetAddressList = billingAddressesEntity.get()
        if (jIsNil(this.streetAddressList)):
            return false
        let size: int32 = this.streetAddressList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var streetAddress: StreetAddress = StreetAddress(JObject(this.streetAddressList.get(index)))
                if streetAddress.isValid() == false:
                    this.streetAddressList.remove(streetAddress)
        if this.streetAddressList.size() < 1:
            return false
        return true

method validationInfo*(this: ValidationView): string {.base, discardable.} =
        return "No Shipping Addresses to display.<br />"

method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressesView(this).getTransformInfoInterface())

when declared(newValidationViewHook1):
    newValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressesView = newValidationView(transformInfoInterface)

