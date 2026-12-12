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
import java/util/HashMap as HashMapModule
export HashMapModule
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
    DeleteFileValidationView* = ref object of DownloadableInventoryItemView
        downloadItemId*: string

converter jAsValidationComponentInterface*(value: DeleteFileValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: DeleteFileValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: DeleteFileValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: DeleteFileValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: DeleteFileValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newDeleteFileValidationView*(transformInfoInterface: TransformInfoInterface): DeleteFileValidationView
proc initDeleteFileValidationView*(this: DeleteFileValidationView, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: DeleteFileValidationView)
method isValid*(this: DeleteFileValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: DeleteFileValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: DeleteFileValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: DeleteFileValidationView): string {.base, discardable.}
method getTransformInfoInterface*(this: DeleteFileValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntity as DownloadItemsEntityModule
export DownloadItemsEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory as DownloadItemsEntityFactoryModule
export DownloadItemsEntityFactoryModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule


# Java field initializers run after the base initializer
proc initFieldsDeleteFileValidationView(this: DeleteFileValidationView) =
    this.downloadItemId = ""
    discard

proc initDeleteFileValidationView*(this: DeleteFileValidationView, transformInfoInterface: TransformInfoInterface) =
        initDownloadableInventoryItemView(this, transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
        this.initFieldsDeleteFileValidationView()
        this.getFormData()

proc newDeleteFileValidationView*(transformInfoInterface: TransformInfoInterface): DeleteFileValidationView =
    result = jnewNamed(DeleteFileValidationView(), "views.admin.inventory.download.DeleteFileValidationView")
    initDeleteFileValidationView(result, transformInfoInterface)

method getFormData*(this: DeleteFileValidationView) =
        var hashMap: HashMap = newRequestParams(this.request).toHashMap()
        if (jIsNil(hashMap)):
            raise newJException("Exception", "No Request Params Found")
        this.id = jCastString(hashMap.get(this.basicItemData.ID))
        this.downloadItemId = jCastString(hashMap.get(DownloadItemData.ID))

method isValid*(this: DeleteFileValidationView): bool {.base, discardable.} =
        try:
            if (jIsNil(this.id)) or (not StringValidationUtil.getInstance().isNumber(this.id)):
                return false
            var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            this.itemInterface = inventoryEntity.getItem(this.id)
            if (jIsNil(this.itemInterface)):
                return false
            var downloadItemsEntity: DownloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance()
            var vector: BasicArrayList = downloadItemsEntity.getForItem(this.id, this.downloadItemId)
            if vector.size() != 1:
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method toValidationInfoDoc*(this: DeleteFileValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: DeleteFileValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: DeleteFileValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.id)) or (not StringValidationUtil.getInstance().isNumber(this.id)):
                stringBuffer.append("Id is not valid.<br />")
            if (jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id))):
                stringBuffer.append("Item does not exist.<br />")
            var downloadItemsEntity: DownloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance()
            var vector: BasicArrayList = downloadItemsEntity.getForItem(this.id, this.downloadItemId)
            if vector.size() == 0:
                stringBuffer.append("DownloadItem does not exist.<br />")
            if vector.size() > 1:
                stringBuffer.append("To Many DownloadItems exist.<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return "Unkown Validation Error.<br />"

method getTransformInfoInterface*(this: DeleteFileValidationView): TransformInfoInterface {.discardable.} =
        return procCall(DownloadableInventoryItemView(this).getTransformInfoInterface())

when declared(newDeleteFileValidationViewHook1):
    newDeleteFileValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView = newDeleteFileValidationView(transformInfoInterface)

