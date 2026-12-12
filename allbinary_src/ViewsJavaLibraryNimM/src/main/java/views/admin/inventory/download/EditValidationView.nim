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
import java/lang/Integer as IntegerModule
export IntegerModule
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
    EditValidationView* = ref object of DownloadableInventoryItemView
        downloadItemId*: string

converter jAsValidationComponentInterface*(value: EditValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: EditValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: EditValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: EditValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: EditValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView
proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface)
method getFormData*(this: EditValidationView)
method isValid*(this: EditValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: EditValidationView): string {.base, discardable.}
method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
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
proc initFieldsEditValidationView(this: EditValidationView) =
    this.downloadItemId = ""
    discard

proc initEditValidationView*(this: EditValidationView, transformInfoInterface: TransformInfoInterface) =
        initDownloadableInventoryItemView(this, transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
        this.initFieldsEditValidationView()
        this.getFormData()

proc newEditValidationView*(transformInfoInterface: TransformInfoInterface): EditValidationView =
    result = jnewNamed(EditValidationView(), "views.admin.inventory.download.EditValidationView")
    initEditValidationView(result, transformInfoInterface)

method getFormData*(this: EditValidationView) =
        var hashMap: HashMap = newRequestParams(this.request).toHashMap()
        if (jIsNil(hashMap)):
            raise newJException("Exception", "No Request Params Found")
        this.id = jCastString(hashMap.get(this.basicItemData.ID))
        this.downloadItemId = jCastString(hashMap.get(DownloadItemData.ID))

method isValid*(this: EditValidationView): bool {.base, discardable.} =
        if (jIsNil(this.id)) or (not StringValidationUtil.getInstance().isNumber(this.id)):
            return false
        this.itemInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id)
        if (jIsNil(this.itemInterface)):
            return false
        var downloadable: int32 = jParseInt(this.itemInterface.getDownloads())
        if downloadable != 0:
            var downloadItemsEntity: DownloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance()
            var vector: BasicArrayList = downloadItemsEntity.getForItem(this.id, this.downloadItemId)
            if vector.size() != 1:
                return false
            this.downloadableItem = DownloadableItem(JObject(vector.get(0)))
            discard
        else:
            return false
        return true

method toValidationInfoDoc*(this: EditValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: EditValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: EditValidationView): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        if (jIsNil(this.id)) or (not StringValidationUtil.getInstance().isNumber(this.id)):
            stringBuffer.append("Id is not valid.<br />")
        if (jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id))):
            stringBuffer.append("Item does not exist.<br />")
        var downloadable: int32 = jParseInt(this.itemInterface.getDownloads())
        if downloadable != 0:
            if (jIsNil(this.downloadableItem)):
                stringBuffer.append("DownloadableItem does not exist for item.<br />")
        else:
            stringBuffer.append("Item should not have DownloadableItem.<br />")
        return stringBuffer.toString()

method getTransformInfoInterface*(this: EditValidationView): TransformInfoInterface {.discardable.} =
        return procCall(DownloadableInventoryItemView(this).getTransformInfoInterface())

when declared(newEditValidationViewHook1):
    newEditValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView = newEditValidationView(transformInfoInterface)

