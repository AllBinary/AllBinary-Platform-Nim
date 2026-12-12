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
    UpdateTaxValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: UpdateTaxValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UpdateTaxValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UpdateTaxValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UpdateTaxValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UpdateTaxValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newUpdateTaxValidationView*(transformInfoInterface: TransformInfoInterface): UpdateTaxValidationView
proc initUpdateTaxValidationView*(this: UpdateTaxValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: UpdateTaxValidationView): bool {.base, discardable.}
method validationInfo*(this: UpdateTaxValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: UpdateTaxValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: UpdateTaxValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: UpdateTaxValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/money/tax/TaxFactory as TaxFactoryModule
export TaxFactoryModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule


proc initUpdateTaxValidationView*(this: UpdateTaxValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newUpdateTaxValidationView*(transformInfoInterface: TransformInfoInterface): UpdateTaxValidationView =
    result = jnewNamed(UpdateTaxValidationView(), "views.generic.address.shipping.UpdateTaxValidationView")
    initUpdateTaxValidationView(result, transformInfoInterface)

method isValid*(this: UpdateTaxValidationView): bool {.base, discardable.} =
        this.streetAddress = newStreetAddress(this.getRequest())
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName())
        if TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface).isValid(this.streetAddress, storeFrontInterface) == false:
            return false
        var billingAddressesEntity: ShippingAddressesEntity = newShippingAddressesEntity(this.getWeblisketSession().getUserName())
        var streetAddressList: BasicArrayList = billingAddressesEntity.get()
        if (jIsNil(streetAddressList)):
            return false
        var count: int32 = 0
        let size: int32 = streetAddressList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var aStreetAddress: StreetAddress = StreetAddress(JObject(streetAddressList.get(index)))
                if aStreetAddress.getName().compareTo(ShippingAddressData.TAX) == 0:
                    count = count +% 1
        if count != 1:
            return false
        return true

method validationInfo*(this: UpdateTaxValidationView): string {.base, discardable.} =
        return "Unable to update tax location."

method toValidationInfoDoc*(this: UpdateTaxValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UpdateTaxValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: UpdateTaxValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newUpdateTaxValidationViewHook1):
    newUpdateTaxValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newUpdateTaxValidationView(transformInfoInterface)

