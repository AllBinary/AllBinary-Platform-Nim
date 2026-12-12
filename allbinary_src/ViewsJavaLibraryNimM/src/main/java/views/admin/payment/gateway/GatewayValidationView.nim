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
# package views.admin.payment.gateway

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
    GatewayValidationView* = ref object of HttpStoreComponentView

converter jAsValidationComponentInterface*(value: GatewayValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: GatewayValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: GatewayValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: GatewayValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: GatewayValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newGatewayValidationView*(transformInfoInterface: TransformInfoInterface): GatewayValidationView
proc initGatewayValidationView*(this: GatewayValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: GatewayValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: GatewayValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: GatewayValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: GatewayValidationView): string {.base, discardable.}
method toXmlDoc*(this: GatewayValidationView): Document {.discardable.}
method toXmlNode*(this: GatewayValidationView, document: Document): Node {.base, discardable.}
method view*(this: GatewayValidationView): string {.discardable.}
method getTransformInfoInterface*(this: GatewayValidationView): TransformInfoInterface {.discardable.}

import views/admin/payment/gateway/GatewayView as GatewayViewModule
export GatewayViewModule


proc initGatewayValidationView*(this: GatewayValidationView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)

proc newGatewayValidationView*(transformInfoInterface: TransformInfoInterface): GatewayValidationView =
    result = jnewNamed(GatewayValidationView(), "views.admin.payment.gateway.GatewayValidationView")
    initGatewayValidationView(result, transformInfoInterface)

method isValid*(this: GatewayValidationView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: GatewayValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: GatewayValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: GatewayValidationView): string {.base, discardable.} =
        raise newJException("Exception", "validationInfo")

method toXmlDoc*(this: GatewayValidationView): Document {.discardable.} =
        return nil

method toXmlNode*(this: GatewayValidationView, document: Document): Node {.base, discardable.} =
        return nil

method view*(this: GatewayValidationView): string {.discardable.} =
        return newGatewayView(this.getTransformInfoInterface()).view()

method getTransformInfoInterface*(this: GatewayValidationView): TransformInfoInterface {.discardable.} =
        return procCall(HttpStoreComponentView(this).getTransformInfoInterface())

when declared(newGatewayValidationViewHook1):
    newGatewayValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newGatewayValidationView(transformInfoInterface)

