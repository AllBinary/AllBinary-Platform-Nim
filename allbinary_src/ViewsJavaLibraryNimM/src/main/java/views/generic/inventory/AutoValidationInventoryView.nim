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
# package views.generic.inventory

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
import views/generic/inventory/InventoryView as InventoryViewModule
export InventoryViewModule

type
    AutoValidationInventoryView* = ref object of InventoryView

converter jAsValidationComponentInterface*(value: AutoValidationInventoryView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AutoValidationInventoryView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AutoValidationInventoryView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AutoValidationInventoryView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AutoValidationInventoryView): ValidationInterface = cast[ValidationInterface](value)
proc newAutoValidationInventoryView*(transformInfoInterface: TransformInfoInterface): AutoValidationInventoryView
proc initAutoValidationInventoryView*(this: AutoValidationInventoryView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AutoValidationInventoryView): bool {.base, discardable.}
method toValidationInfoDoc*(this: AutoValidationInventoryView): Document {.base, discardable.}
method toValidationInfoNode*(this: AutoValidationInventoryView, document: Document): Node {.base, discardable.}
method validationInfo*(this: AutoValidationInventoryView): string {.base, discardable.}
method getTransformInfoInterface*(this: AutoValidationInventoryView): TransformInfoInterface {.discardable.}



proc initAutoValidationInventoryView*(this: AutoValidationInventoryView, transformInfoInterface: TransformInfoInterface) =
        initInventoryView(this, transformInfoInterface)

proc newAutoValidationInventoryView*(transformInfoInterface: TransformInfoInterface): AutoValidationInventoryView =
    result = jnewNamed(AutoValidationInventoryView(), "views.generic.inventory.AutoValidationInventoryView")
    initAutoValidationInventoryView(result, transformInfoInterface)

method isValid*(this: AutoValidationInventoryView): bool {.base, discardable.} =
        return true

method toValidationInfoDoc*(this: AutoValidationInventoryView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AutoValidationInventoryView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: AutoValidationInventoryView): string {.base, discardable.} =
        return ""

method getTransformInfoInterface*(this: AutoValidationInventoryView): TransformInfoInterface {.discardable.} =
        return procCall(InventoryView(this).getTransformInfoInterface())

when declared(newAutoValidationInventoryViewHook1):
    newAutoValidationInventoryViewHook1 = proc (transformInfoInterface: TransformInfoInterface): InventoryView = newAutoValidationInventoryView(transformInfoInterface)

