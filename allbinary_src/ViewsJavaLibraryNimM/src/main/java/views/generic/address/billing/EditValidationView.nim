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
import views/generic/address/billing/BillingAddressView as BillingAddressViewModule
export BillingAddressViewModule

type
    EditValidationView* = ref object of BillingAddressView
        value*: string

converter jAsValidationComponentInterface*(value: EditValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView
proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: EditValidationView): bool {.base, discardable.}
method validationInfo*(this: EditValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntity as BillingAddressesEntityModule
export BillingAddressesEntityModule


# Java field initializers run after the base initializer
proc initFieldsEditValidationView(this: EditValidationView) =
    
    discard

proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface) =
        initBillingAddressView(this, transformInfoInterface)
        this.initFieldsEditValidationView()
        this.value = this.getPageContext().getRequest().getParameter(StreetAddressData.ID)

proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView =
    result = jnewNamed(EditValidationView(), "views.generic.address.billing.EditValidationView")
    initEditValidationView(result, transformInfoInterface)

method isValid*(this: EditValidationView): bool {.base, discardable.} =
        if (not jIsNil(this.getWeblisketSession().getUserName())):
            return false
        var billingAddressesEntity: BillingAddressesEntity = newBillingAddressesEntity(this.getWeblisketSession().getUserName())
        this.streetAddress = billingAddressesEntity.get(this.value)
        if (jIsNil(this.streetAddress)):
            return false
        return this.streetAddress.isValid()

method validationInfo*(this: EditValidationView): string {.base, discardable.} =
        return this.streetAddress.validationInfo()

method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.} =
        return procCall(BillingAddressView(this).getTransformInfoInterface())

when declared(newEditValidationViewHook1):
    newEditValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): BillingAddressView = newEditValidationView(transformInfoInterface)

