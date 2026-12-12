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
import java/lang/Integer as IntegerModule
export IntegerModule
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
    DeleteValidationView* = ref object of ShippingAddressView
        value*: string

converter jAsValidationComponentInterface*(value: DeleteValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DeleteValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DeleteValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DeleteValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DeleteValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newDeleteValidationView*(transformInfoInterface: TransformInfoInterface): DeleteValidationView
proc initDeleteValidationView*(this: DeleteValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: DeleteValidationView): bool {.base, discardable.}
method validationInfo*(this: DeleteValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: DeleteValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: DeleteValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: DeleteValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsDeleteValidationView(this: DeleteValidationView) =
    
    discard

proc initDeleteValidationView*(this: DeleteValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)
        this.initFieldsDeleteValidationView()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.getTransformInfoInterface()))
        this.value = httpTransformInfoInterface.getPageContext().getRequest().getParameter(StreetAddressData.ID)

proc newDeleteValidationView*(transformInfoInterface: TransformInfoInterface): DeleteValidationView =
    result = jnewNamed(DeleteValidationView(), "views.generic.address.shipping.DeleteValidationView")
    initDeleteValidationView(result, transformInfoInterface)

method isValid*(this: DeleteValidationView): bool {.base, discardable.} =
        if (not jIsNil(this.getWeblisketSession().getUserName())):
            return false
        var billingAddressesEntity: ShippingAddressesEntity = newShippingAddressesEntity(this.getWeblisketSession().getUserName())
        this.streetAddress = billingAddressesEntity.get(this.value)
        if (jIsNil(this.streetAddress)):
            return false
        return this.streetAddress.isValid()

method validationInfo*(this: DeleteValidationView): string {.base, discardable.} =
        return this.streetAddress.validationInfo()

method toValidationInfoDoc*(this: DeleteValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DeleteValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: DeleteValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newDeleteValidationViewHook1):
    newDeleteValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newDeleteValidationView(transformInfoInterface)

