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
# package views.admin.inventory

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/logic/communication/http/request/RequestMapInterface as RequestMapInterfaceModule
export RequestMapInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/media/MediaData as MediaDataModule
export MediaDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    InventoryItemView* = ref object of HttpStoreComponentView
        logUtilOfInventoryItemView*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        imageFileName*: string
        mediaData*: MediaData
        itemInterface*: ItemInterface
        downloadableItemVector*: BasicArrayList
        requestHashMap*: HashMap

converter jAsRequestMapInterface*(value: InventoryItemView): RequestMapInterface = cast[RequestMapInterface](value)
proc newInventoryItemView*(transformInfoInterface: TransformInfoInterface): InventoryItemView
proc newInventoryItemView*(transformInfoInterface: TransformInfoInterface, empty: string): InventoryItemView
proc initInventoryItemView*(this: InventoryItemView, transformInfoInterface: TransformInfoInterface)
proc initInventoryItemView*(this: InventoryItemView, transformInfoInterface: TransformInfoInterface, empty: string)
method getTypeId*(this: InventoryItemView): int32 {.discardable.}
method getFormData*(this: InventoryItemView) {.base.}
method addDomNodeInterfaces*(this: InventoryItemView) {.base.}
method getItemInterface*(this: InventoryItemView): ItemInterface {.base, discardable.}
method view*(this: InventoryItemView): string {.discardable.}
method processImageFiles*(this: InventoryItemView) {.base.}
method setRequestHashMap*(this: InventoryItemView, requestHashMap: HashMap) {.base.}
method getRequestHashMap*(this: InventoryItemView): HashMap {.base, discardable.}

var InventoryItemView_TYPE_IDValue: int32
var InventoryItemView_TYPE_IDSet = false
var InventoryItemView_TYPE_IDFailed = false
proc TYPE_ID*(t: typedesc[InventoryItemView]): int32 =
    if not InventoryItemView_TYPE_IDSet:
        InventoryItemView_TYPE_IDSet = true
        try:
            InventoryItemView_TYPE_IDValue = 10
        except JException:
            InventoryItemView_TYPE_IDFailed = true
            raise
    elif InventoryItemView_TYPE_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InventoryItemView")
    InventoryItemView_TYPE_IDValue
proc `TYPE_ID=`*(t: typedesc[InventoryItemView], value: int32) =
    InventoryItemView_TYPE_IDSet = true
    InventoryItemView_TYPE_IDValue = value

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItem as BasicItemModule
export BasicItemModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemView as DownloadableItemViewModule
export DownloadableItemViewModule
import org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil as HttpFileUploadUtilModule
export HttpFileUploadUtilModule
import org/allbinary/logic/communication/http/request/HttpRequestUtil as HttpRequestUtilModule
export HttpRequestUtilModule
import org/allbinary/logic/communication/http/request/MultipartRequestParams as MultipartRequestParamsModule
export MultipartRequestParamsModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/io/path/PathUtil as PathUtilModule
export PathUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import views/admin/inventory/InventoryUploadMediaUtil as InventoryUploadMediaUtilModule
export InventoryUploadMediaUtilModule


# Java field initializers run after the base initializer
proc initFieldsInventoryItemView(this: InventoryItemView) =
    this.logUtilOfInventoryItemView = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.imageFileName = ""
    
    
    
    
    discard

proc initInventoryItemView*(this: InventoryItemView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsInventoryItemView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.getFormData()

proc newInventoryItemView*(transformInfoInterface: TransformInfoInterface): InventoryItemView =
    result = jnewNamed(InventoryItemView(), "views.admin.inventory.InventoryItemView")
    initInventoryItemView(result, transformInfoInterface)

proc initInventoryItemView*(this: InventoryItemView, transformInfoInterface: TransformInfoInterface, empty: string) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsInventoryItemView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))

proc newInventoryItemView*(transformInfoInterface: TransformInfoInterface, empty: string): InventoryItemView =
    result = jnewNamed(InventoryItemView(), "views.admin.inventory.InventoryItemView")
    initInventoryItemView(result, transformInfoInterface, empty)

method getTypeId*(this: InventoryItemView): int32 {.discardable.} =
        return InventoryItemView.TYPE_ID

method getFormData*(this: InventoryItemView) {.base.} =
        this.setRequestHashMap(newMultipartRequestParams(this.request).toHashMap())
        var imageFileItemObject: JObject = this.getRequestHashMap().get(this.basicItemData.IMAGE)
        if HttpFileUploadUtil.getInstance().isValid(imageFileItemObject):
            var fileItem: FileItem = FileItem(JObject(imageFileItemObject))
            if (not jIsNil(fileItem)) and fileItem.getSize() > 1:
                this.imageFileName = HttpRequestUtil.getInstance().generateFileName(fileItem.getName())
                let pathData: AbPathData = AbPathData.getInstance()
                let pathUtil: PathUtil = PathUtil.getInstance()
                this.mediaData = MediaData.get(pathData.getExtension(this.imageFileName))
                this.imageFileName = pathUtil.getWithoutExtension(this.imageFileName)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Uploaded File Data: ")
                    stringBuffer.append(this.imageFileName)
                    stringBuffer.append(" Extension: ")
                    stringBuffer.append(this.mediaData.getName())
                    this.logUtilOfInventoryItemView.putF(stringBuffer.toString(), this, "getFormData()")
        this.itemInterface = ItemInterface(JObject(newBasicItem(this.getRequestHashMap())))

method addDomNodeInterfaces*(this: InventoryItemView) {.base.} =
        var vector: BasicArrayList = newBasicArrayListD()
        var downloadableItem: DownloadableItem = nil
        let size: int32 = this.downloadableItemVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                downloadableItem = DownloadableItem(JObject(this.downloadableItemVector.get(index)))
                vector.add(newDownloadableItemView(downloadableItem))
        this.addDomNodeInterface(newBasicItemView(this.itemInterface, vector))

method getItemInterface*(this: InventoryItemView): ItemInterface {.base, discardable.} =
        return this.itemInterface

method view*(this: InventoryItemView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfInventoryItemView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method processImageFiles*(this: InventoryItemView) {.base.} =
        var set: Set = this.getRequestHashMap().keySet()
        let fieldNameArray: JArray[JObject] = set.toArray()
        let size: int32 = fieldNameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var fieldName: string = jCastString(fieldNameArray[index])
                if jCompareTo(fieldName, this.basicItemData.IMAGE) == 0:
                    var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
                    var inventoryUploadMediaUtil: InventoryUploadMediaUtil = newInventoryUploadMediaUtil(storeFrontInterface, this.itemInterface)
                    var fileItem: FileItem = FileItem(JObject(this.getRequestHashMap().get(this.basicItemData.IMAGE)))
                    this.itemInterface = inventoryUploadMediaUtil.saveFiles(fileItem.get(), this.imageFileName, this.mediaData)

method setRequestHashMap*(this: InventoryItemView, requestHashMap: HashMap) {.base.} =
        this.requestHashMap = requestHashMap

method getRequestHashMap*(this: InventoryItemView): HashMap {.base, discardable.} =
        return this.requestHashMap

when declared(newInventoryItemViewHook1):
    newInventoryItemViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newInventoryItemView(transformInfoInterface)

when declared(newInventoryItemViewHook2):
    newInventoryItemViewHook2 = proc (transformInfoInterface: TransformInfoInterface, empty: string): HttpStoreComponentView = newInventoryItemView(transformInfoInterface, empty)

