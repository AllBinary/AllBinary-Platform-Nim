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
    SelectExistingValidationView* = ref object of HttpStoreComponentView

converter jAsValidationComponentInterface*(value: SelectExistingValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: SelectExistingValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: SelectExistingValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: SelectExistingValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: SelectExistingValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newSelectExistingValidationView*(transformInfoInterface: TransformInfoInterface): SelectExistingValidationView
proc initSelectExistingValidationView*(this: SelectExistingValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: SelectExistingValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: SelectExistingValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: SelectExistingValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: SelectExistingValidationView): string {.base, discardable.}
method toXmlDoc*(this: SelectExistingValidationView): Document {.discardable.}
method toXmlNode*(this: SelectExistingValidationView, document: Document): Node {.base, discardable.}
method view*(this: SelectExistingValidationView): string {.discardable.}
method getTransformInfoInterface*(this: SelectExistingValidationView): TransformInfoInterface {.discardable.}

import views/admin/payment/gateways/SelectExistingView as SelectExistingViewModule
export SelectExistingViewModule


proc initSelectExistingValidationView*(this: SelectExistingValidationView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)

proc newSelectExistingValidationView*(transformInfoInterface: TransformInfoInterface): SelectExistingValidationView =
    result = jnewNamed(SelectExistingValidationView(), "views.admin.payment.gateways.SelectExistingValidationView")
    initSelectExistingValidationView(result, transformInfoInterface)

method isValid*(this: SelectExistingValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: SelectExistingValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: SelectExistingValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: SelectExistingValidationView): string {.base, discardable.} =
        raise newJException("Exception", "validationInfo")

method toXmlDoc*(this: SelectExistingValidationView): Document {.discardable.} =
        return nil

method toXmlNode*(this: SelectExistingValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: SelectExistingValidationView): string {.discardable.} =
        return newSelectExistingView(this.getTransformInfoInterface()).view()

method getTransformInfoInterface*(this: SelectExistingValidationView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newSelectExistingValidationViewHook1):
    newSelectExistingValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newSelectExistingValidationView(transformInfoInterface)

