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
# package views.admin.inventory.download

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
import views/admin/inventory/download/DownloadableInventoryItemView as DownloadableInventoryItemViewModule
export DownloadableInventoryItemViewModule

type
    NewValidationView* = ref object of DownloadableInventoryItemView

converter jAsValidationComponentInterface*(value: NewValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: NewValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: NewValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: NewValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: NewValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newNewValidationView*(transformInfoInterface: TransformInfoInterface): NewValidationView
proc initNewValidationView*(this: NewValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: NewValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: NewValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: NewValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: NewValidationView): string {.base, discardable.}
method getTransformInfoInterface*(this: NewValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/user/commerce/inventory/item/BasicItem as BasicItemModule
export BasicItemModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


proc initNewValidationView*(this: NewValidationView, transformInfoInterface: TransformInfoInterface) =
        initDownloadableInventoryItemView(this, transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
        this.itemInterface = ItemInterface(JObject(newBasicItem()))
        this.downloadableItem = newDownloadableItem(this.itemInterface.getId())

proc newNewValidationView*(transformInfoInterface: TransformInfoInterface): NewValidationView =
    result = jnewNamed(NewValidationView(), "views.admin.inventory.download.NewValidationView")
    initNewValidationView(result, transformInfoInterface)

method isValid*(this: NewValidationView): bool {.base, discardable.} =
        try:
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method toValidationInfoDoc*(this: NewValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: NewValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: NewValidationView): string {.base, discardable.} =
        return "Error Creating New Downloadable Item"

method getTransformInfoInterface*(this: NewValidationView): TransformInfoInterface {.discardable.} =
        return procCall(DownloadableInventoryItemView(this).getTransformInfoInterface())

when declared(newNewValidationViewHook1):
    newNewValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView = newNewValidationView(transformInfoInterface)

