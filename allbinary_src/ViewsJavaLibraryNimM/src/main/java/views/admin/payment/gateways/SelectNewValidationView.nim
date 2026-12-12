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
# package views.admin.payment.gateways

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
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    SelectNewValidationView* = ref object of HttpStoreComponentView

converter jAsValidationComponentInterface*(value: SelectNewValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: SelectNewValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: SelectNewValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: SelectNewValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: SelectNewValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newSelectNewValidationView*(transformInfoInterface: TransformInfoInterface): SelectNewValidationView
proc initSelectNewValidationView*(this: SelectNewValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: SelectNewValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: SelectNewValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: SelectNewValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: SelectNewValidationView): string {.base, discardable.}
method toXmlDoc*(this: SelectNewValidationView): Document {.discardable.}
method toXmlNode*(this: SelectNewValidationView, document: Document): Node {.base, discardable.}
method view*(this: SelectNewValidationView): string {.discardable.}
method getTransformInfoInterface*(this: SelectNewValidationView): TransformInfoInterface {.discardable.}

import views/admin/payment/gateways/SelectNewView as SelectNewViewModule
export SelectNewViewModule


proc initSelectNewValidationView*(this: SelectNewValidationView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)

proc newSelectNewValidationView*(transformInfoInterface: TransformInfoInterface): SelectNewValidationView =
    result = jnewNamed(SelectNewValidationView(), "views.admin.payment.gateways.SelectNewValidationView")
    initSelectNewValidationView(result, transformInfoInterface)

method isValid*(this: SelectNewValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: SelectNewValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: SelectNewValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: SelectNewValidationView): string {.base, discardable.} =
        raise newJException("Exception", "validationInfo")

method toXmlDoc*(this: SelectNewValidationView): Document {.discardable.} =
        return nil

method toXmlNode*(this: SelectNewValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: SelectNewValidationView): string {.discardable.} =
        return newSelectNewView(this.getTransformInfoInterface()).view()

method getTransformInfoInterface*(this: SelectNewValidationView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newSelectNewValidationViewHook1):
    newSelectNewValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newSelectNewValidationView(transformInfoInterface)

