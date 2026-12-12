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
# package views.generic.address.billing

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
import views/generic/address/billing/BillingAddressesView as BillingAddressesViewModule
export BillingAddressesViewModule

type
    ValidationView* = ref object of BillingAddressesView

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

import org/allbinary/data/tables/user/address/billing/BillingAddressesEntity as BillingAddressesEntityModule
export BillingAddressesEntityModule


proc initValidationView*(this: ValidationView, transformInfoInterface: TransformInfoInterface) =
        initBillingAddressesView(this, transformInfoInterface)

proc newValidationView*(transformInfoInterface: TransformInfoInterface): ValidationView =
    result = jnewNamed(ValidationView(), "views.generic.address.billing.ValidationView")
    initValidationView(result, transformInfoInterface)

method isValid*(this: ValidationView): bool {.base, discardable.} =
        var billingAddressesEntity: BillingAddressesEntity = newBillingAddressesEntity(this.getWeblisketSession().getUserName())
        this.streetAddresses = billingAddressesEntity.get()
        if (jIsNil(this.streetAddresses)):
            return false
        if this.streetAddresses.size() < 1:
            return false
        return true

method validationInfo*(this: ValidationView): string {.base, discardable.} =
        return "No Billing Addresses to display.<br />"

method toValidationInfoDoc*(this: ValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: ValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: ValidationView): TransformInfoInterface {.discardable.} =
        return procCall(BillingAddressesView(this).getTransformInfoInterface())

when declared(newValidationViewHook1):
    newValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): BillingAddressesView = newValidationView(transformInfoInterface)

