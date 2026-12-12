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
    TaxValidationView* = ref object of ShippingAddressView

converter jAsValidationComponentInterface*(value: TaxValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: TaxValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: TaxValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: TaxValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: TaxValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newTaxValidationView*(transformInfoInterface: TransformInfoInterface): TaxValidationView
proc initTaxValidationView*(this: TaxValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: TaxValidationView): bool {.base, discardable.}
method validationInfo*(this: TaxValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: TaxValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: TaxValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: TaxValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initTaxValidationView*(this: TaxValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)

proc newTaxValidationView*(transformInfoInterface: TransformInfoInterface): TaxValidationView =
    result = jnewNamed(TaxValidationView(), "views.generic.address.shipping.TaxValidationView")
    initTaxValidationView(result, transformInfoInterface)

method isValid*(this: TaxValidationView): bool {.base, discardable.} =
        var billingAddressesEntity: ShippingAddressesEntity = newShippingAddressesEntity(this.getWeblisketSession().getUserName())
        var streetAddressList: BasicArrayList = billingAddressesEntity.get()
        if (jIsNil(streetAddressList)):
            return false
        let size: int32 = streetAddressList.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var aStreetAddress: StreetAddress = StreetAddress(JObject(streetAddressList.get(index)))
                if aStreetAddress.getName().compareTo(ShippingAddressData.TAX) == 0:
                    this.streetAddress = aStreetAddress
                    return true
        return false

method validationInfo*(this: TaxValidationView): string {.base, discardable.} =
        return StringUtil.getInstance().EMPTY_STRING

method toValidationInfoDoc*(this: TaxValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: TaxValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: TaxValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newTaxValidationViewHook1):
    newTaxValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newTaxValidationView(transformInfoInterface)

