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
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/logic/communication/http/request/RequestMapInterface as RequestMapInterfaceModule
export RequestMapInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import views/business/context/modules/storefront/HttpStoreComponentView as HttpStoreComponentViewModule
export HttpStoreComponentViewModule

type
    DownloadableInventoryItemView* = ref object of HttpStoreComponentView
        logUtilOfDownloadableInventoryItemView*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        itemInterface*: ItemInterface
        downloadableItem*: DownloadableItem
        requestHashMap*: HashMap

converter jAsRequestMapInterface*(value: DownloadableInventoryItemView): RequestMapInterface = cast[RequestMapInterface](value)
proc newDownloadableInventoryItemView*(transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView
proc newDownloadableInventoryItemView*(transformInfoInterface: TransformInfoInterface, empty: string): DownloadableInventoryItemView
proc initDownloadableInventoryItemView*(this: DownloadableInventoryItemView, transformInfoInterface: TransformInfoInterface)
proc initDownloadableInventoryItemView*(this: DownloadableInventoryItemView, transformInfoInterface: TransformInfoInterface, empty: string)
method getTypeId*(this: DownloadableInventoryItemView): int32 {.discardable.}
method getFormData*(this: DownloadableInventoryItemView) {.base.}
method addDomNodeInterfaces*(this: DownloadableInventoryItemView) {.base.}
method view*(this: DownloadableInventoryItemView): string {.discardable.}
method processFile*(this: DownloadableInventoryItemView, fileItem: FileItem) {.base.}
method unzip*(this: DownloadableInventoryItemView, fileItem: FileItem) {.base.}
method getItemFilePath*(this: DownloadableInventoryItemView): string {.base, discardable.}
method setRequestHashMap*(this: DownloadableInventoryItemView, requestHashMap: HashMap) {.base.}
method getRequestHashMap*(this: DownloadableInventoryItemView): HashMap {.base, discardable.}
method getDownloadableItem*(this: DownloadableInventoryItemView): DownloadableItem {.base, discardable.}

var DownloadableInventoryItemView_TYPE_IDValue: int32
var DownloadableInventoryItemView_TYPE_IDSet = false
var DownloadableInventoryItemView_TYPE_IDFailed = false
proc TYPE_ID*(t: typedesc[DownloadableInventoryItemView]): int32 =
    if not DownloadableInventoryItemView_TYPE_IDSet:
        DownloadableInventoryItemView_TYPE_IDSet = true
        try:
            DownloadableInventoryItemView_TYPE_IDValue = 11
        except JException:
            DownloadableInventoryItemView_TYPE_IDFailed = true
            raise
    elif DownloadableInventoryItemView_TYPE_IDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DownloadableInventoryItemView")
    DownloadableInventoryItemView_TYPE_IDValue
proc `TYPE_ID=`*(t: typedesc[DownloadableInventoryItemView], value: int32) =
    DownloadableInventoryItemView_TYPE_IDSet = true
    DownloadableInventoryItemView_TYPE_IDValue = value

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemView as DownloadableItemViewModule
export DownloadableItemViewModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/request/MultipartRequestParams as MultipartRequestParamsModule
export MultipartRequestParamsModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FilePathData as FilePathDataModule
export FilePathDataModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/file/zip/ZipFileUtil as ZipFileUtilModule
export ZipFileUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDownloadableInventoryItemView(this: DownloadableInventoryItemView) =
    this.logUtilOfDownloadableInventoryItemView = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    
    
    
    discard

proc initDownloadableInventoryItemView*(this: DownloadableInventoryItemView, transformInfoInterface: TransformInfoInterface) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsDownloadableInventoryItemView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))
        this.getFormData()

proc newDownloadableInventoryItemView*(transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView =
    result = jnewNamed(DownloadableInventoryItemView(), "views.admin.inventory.download.DownloadableInventoryItemView")
    initDownloadableInventoryItemView(result, transformInfoInterface)

proc initDownloadableInventoryItemView*(this: DownloadableInventoryItemView, transformInfoInterface: TransformInfoInterface, empty: string) =
        initHttpStoreComponentView(this, transformInfoInterface)
        this.initFieldsDownloadableInventoryItemView()
        this.request = HttpServletRequest(JObject(this.getPageContext().getRequest()))

proc newDownloadableInventoryItemView*(transformInfoInterface: TransformInfoInterface, empty: string): DownloadableInventoryItemView =
    result = jnewNamed(DownloadableInventoryItemView(), "views.admin.inventory.download.DownloadableInventoryItemView")
    initDownloadableInventoryItemView(result, transformInfoInterface, empty)

method getTypeId*(this: DownloadableInventoryItemView): int32 {.discardable.} =
        return DownloadableInventoryItemView.TYPE_ID

method getFormData*(this: DownloadableInventoryItemView) {.base.} =
        this.setRequestHashMap(newMultipartRequestParams(this.request).toHashMap())
        this.id = jCastString(this.getRequestHashMap().get(this.basicItemData.ID))

method addDomNodeInterfaces*(this: DownloadableInventoryItemView) {.base.} =
        var vector: BasicArrayList = newBasicArrayListD()
        if (not jIsNil(this.downloadableItem)):
            vector.add(newDownloadableItemView(this.downloadableItem))
        this.addDomNodeInterface(newBasicItemView(this.itemInterface, vector))

method view*(this: DownloadableInventoryItemView): string {.discardable.} =
        try:
            this.addDomNodeInterfaces()
            return procCall(HttpStoreComponentView(this).view())
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfDownloadableInventoryItemView.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method processFile*(this: DownloadableInventoryItemView, fileItem: FileItem) {.base.} =
        let fileName: string = fileItem.getName()
        let fullPath: string = this.getItemFilePath()
        let itemResourceFile: AbFile = AbFile.createAbFile(fullPath)
        itemResourceFile.mkdir()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        this.logUtilOfDownloadableInventoryItemView.putF(jstr("FileName: ") & jstr(fileName), this, "processFile()")
        let file: AbFile = AbFile.createAbFile(stringBuffer.toString())
        this.logUtilOfDownloadableInventoryItemView.putF(file.getPath(), this, "processFiles()")
        file.createNewFile()
        var byteArray: JArray[int8] = fileItem.get()
        FileUtil.getInstance().write(newByteArrayInputStream(byteArray), file)

method unzip*(this: DownloadableInventoryItemView, fileItem: FileItem) {.base.} =
        let fileName: string = fileItem.getName()
        let fullPath: string = this.getItemFilePath()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(fullPath)
        stringBuffer.append(fileName)
        this.logUtilOfDownloadableInventoryItemView.putF(jstr("FileName: ") & jstr(fileName), this, "unzip()")
        let file: AbFile = AbFile.createAbFile(stringBuffer.toString())
        this.logUtilOfDownloadableInventoryItemView.putF(file.getPath(), this, "unzip()")
        ZipFileUtil.getInstance().unzip(fullPath, file, fileName)

method getItemFilePath*(this: DownloadableInventoryItemView): string {.base, discardable.} =
        let storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
        let filePathData: FilePathData = FilePathData.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getWebappPath())
        stringBuffer.append(storeFrontInterface.getCurrentHostNamePath())
        stringBuffer.append(this.itemInterface.getCategory())
        stringBuffer.appendchar(filePathData.SEPARATORCHAR)
        stringBuffer.append(this.itemInterface.getId())
        stringBuffer.appendchar(filePathData.SEPARATORCHAR)
        stringBuffer.append(this.downloadableItem.getId())
        stringBuffer.appendchar(filePathData.SEPARATORCHAR)
        return stringBuffer.toString()

method setRequestHashMap*(this: DownloadableInventoryItemView, requestHashMap: HashMap) {.base.} =
        this.requestHashMap = requestHashMap

method getRequestHashMap*(this: DownloadableInventoryItemView): HashMap {.base, discardable.} =
        return this.requestHashMap

method getDownloadableItem*(this: DownloadableInventoryItemView): DownloadableItem {.base, discardable.} =
        return this.downloadableItem

when declared(newDownloadableInventoryItemViewHook1):
    newDownloadableInventoryItemViewHook1 = proc (transformInfoInterface: TransformInfoInterface): HttpStoreComponentView = newDownloadableInventoryItemView(transformInfoInterface)

when declared(newDownloadableInventoryItemViewHook2):
    newDownloadableInventoryItemViewHook2 = proc (transformInfoInterface: TransformInfoInterface, empty: string): HttpStoreComponentView = newDownloadableInventoryItemView(transformInfoInterface, empty)

