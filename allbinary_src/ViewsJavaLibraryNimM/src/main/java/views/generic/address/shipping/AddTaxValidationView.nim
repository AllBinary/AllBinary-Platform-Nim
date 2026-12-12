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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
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
    AddTaxValidationView* = ref object of ShippingAddressView
        logUtilOfAddTaxValidationView*: LogUtil

converter jAsValidationComponentInterface*(value: AddTaxValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddTaxValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddTaxValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddTaxValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddTaxValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newAddTaxValidationView*(transformInfoInterface: TransformInfoInterface): AddTaxValidationView
proc initAddTaxValidationView*(this: AddTaxValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddTaxValidationView): bool {.base, discardable.}
method validationInfo*(this: AddTaxValidationView): string {.base, discardable.}
method toValidationInfoDoc*(this: AddTaxValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddTaxValidationView, document: Document): Node {.base, discardable.}
method getTransformInfoInterface*(this: AddTaxValidationView): TransformInfoInterface {.discardable.}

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
import org/allbinary/business/user/commerce/money/tax/modules/TaxModuleInterface as TaxModuleInterfaceModule
export TaxModuleInterfaceModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAddTaxValidationView(this: AddTaxValidationView) =
    this.logUtilOfAddTaxValidationView = LogUtil.getInstance()
    discard

proc initAddTaxValidationView*(this: AddTaxValidationView, transformInfoInterface: TransformInfoInterface) =
        initShippingAddressView(this, transformInfoInterface)
        this.initFieldsAddTaxValidationView()

proc newAddTaxValidationView*(transformInfoInterface: TransformInfoInterface): AddTaxValidationView =
    result = jnewNamed(AddTaxValidationView(), "views.generic.address.shipping.AddTaxValidationView")
    initAddTaxValidationView(result, transformInfoInterface)

method isValid*(this: AddTaxValidationView): bool {.base, discardable.} =
        try:
            this.streetAddress = newStreetAddress(this.getRequest())
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName())
            var taxInterface: TaxModuleInterface = TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface)
            if (jIsNil(taxInterface)):
                return false
            if taxInterface.isValid(this.streetAddress, storeFrontInterface) == false:
                return false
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
                        return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddTaxValidationView.put("Failed to validate", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: AddTaxValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName())
            var taxInterface: TaxModuleInterface = TaxFactory.getInstance().getInstance(this.abeClientInformation, storeFrontInterface)
            if (jIsNil(taxInterface)):
                stringBuffer.append("Unable to Load Tax Component<br/>")
                discard
            else:
                if taxInterface.isValid(this.streetAddress, storeFrontInterface) == false:
                    stringBuffer.append("Unable to validate address with Tax Component<br/>")
            var billingAddressesEntity: ShippingAddressesEntity = newShippingAddressesEntity(this.getWeblisketSession().getUserName())
            var streetAddressList: BasicArrayList = billingAddressesEntity.get()
            let size: int32 = streetAddressList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var aStreetAddress: StreetAddress = StreetAddress(JObject(streetAddressList.get(index)))
                    if aStreetAddress.getName().compareTo(ShippingAddressData.TAX) == 0:
                        stringBuffer.append("Not a valid tax location<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddTaxValidationView.put("Failed to create validateInfo", this, "validationInfo()", e)
            return "Error Creating ValidationInfo"

method toValidationInfoDoc*(this: AddTaxValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddTaxValidationView, document: Document): Node {.base, discardable.} =
        return nil

method getTransformInfoInterface*(this: AddTaxValidationView): TransformInfoInterface {.discardable.} =
        return procCall(ShippingAddressView(this).getTransformInfoInterface())

when declared(newAddTaxValidationViewHook1):
    newAddTaxValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): ShippingAddressView = newAddTaxValidationView(transformInfoInterface)

