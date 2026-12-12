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
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/admin/inventory/download/DownloadableInventoryItemView as DownloadableInventoryItemViewModule
export DownloadableInventoryItemViewModule

type
    UpdateFileValidationView* = ref object of DownloadableInventoryItemView
        logUtilOfUpdateFileValidationView*: LogUtil
        commonStringsOfUpdateFileValidationView*: CommonStrings

converter jAsValidationComponentInterface*(value: UpdateFileValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: UpdateFileValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: UpdateFileValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: UpdateFileValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: UpdateFileValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newUpdateFileValidationView*(transformInfoInterface: TransformInfoInterface): UpdateFileValidationView
proc initUpdateFileValidationView*(this: UpdateFileValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: UpdateFileValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: UpdateFileValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: UpdateFileValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: UpdateFileValidationView): string {.base, discardable.}
method isValid*(this: UpdateFileValidationView, fileName: string, size: int64): bool {.base, discardable.}
method validationInfo*(this: UpdateFileValidationView, stringBuffer: StringMaker, fileName: string, size: int64) {.base.}
method getTransformInfoInterface*(this: UpdateFileValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemValidation as BasicItemValidationModule
export BasicItemValidationModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadItemData as DownloadItemDataModule
export DownloadItemDataModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItemValidation as DownloadableItemValidationModule
export DownloadableItemValidationModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil as HttpFileUploadUtilModule
export HttpFileUploadUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileData as FileDataModule
export FileDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUpdateFileValidationView(this: UpdateFileValidationView) =
    this.logUtilOfUpdateFileValidationView = LogUtil.getInstance()
    this.commonStringsOfUpdateFileValidationView = CommonStrings.getInstance()
    discard

proc initUpdateFileValidationView*(this: UpdateFileValidationView, transformInfoInterface: TransformInfoInterface) =
        initDownloadableInventoryItemView(this, transformInfoInterface)
        this.initFieldsUpdateFileValidationView()

proc newUpdateFileValidationView*(transformInfoInterface: TransformInfoInterface): UpdateFileValidationView =
    result = jnewNamed(UpdateFileValidationView(), "views.admin.inventory.download.UpdateFileValidationView")
    initUpdateFileValidationView(result, transformInfoInterface)

method isValid*(this: UpdateFileValidationView): bool {.base, discardable.} =
        try:
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if StringValidationUtil.getInstance().isEmpty(command) or jCompareTo(command, this.commonStringsOfUpdateFileValidationView.UPDATE) != 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF(jstr("Invalid AdminCommand=") & jstr(command), this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
            try:
                var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
                this.itemInterface = inventoryEntity.getItem(this.id)
            except CatchableError as jcaught:
                let jexception = jToException(jcaught)
                if jCatches(jexception, "MoneyException"):
                    let e = MoneyException(jexception)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtilOfUpdateFileValidationView.put("Existing Item With MoneyException", this, this.commonStringsOfUpdateFileValidationView.IS_VALID, e)
                else:
                    raise jcaught
            if (jIsNil(this.itemInterface)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF("Item Does Not Exist", this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
            if newBasicItemValidation(this.itemInterface).isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF("BasicItem is not valid", this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            var fullCategory: string = newStringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()).toString()
            var categoryFile: AbFile = AbFile.createAbFile(fullCategory)
            if (not categoryFile.isDirectory()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF(jstr("Category Does Not Exist: ") & jstr(fullCategory), this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
            var downloadableFileObject: JObject = this.getRequestHashMap().get(DownloadItemData.FILE)
            if HttpFileUploadUtil.getInstance().isValid(downloadableFileObject):
                var fileItem: FileItem = FileItem(JObject(downloadableFileObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                HttpFileUploadUtil.log(fileItem)
                if this.isValid(fileName, size) == false:
                    return false
                else:
                    this.processFile(fileItem)
                    this.getRequestHashMap().put(DownloadItemData.SIZE, jstr(size))
            else:
                this.getRequestHashMap().remove(DownloadItemData.FILE)
            var licenseFileObject: JObject = this.getRequestHashMap().get(DownloadItemData.LICENSE_FILE)
            if HttpFileUploadUtil.getInstance().isValid(licenseFileObject):
                var fileItem: FileItem = FileItem(JObject(licenseFileObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                HttpFileUploadUtil.log(fileItem)
                if this.isValid(fileName, size) == false:
                    discard
                else:
                    this.processFile(fileItem)
            else:
                this.getRequestHashMap().remove(DownloadItemData.LICENSE_FILE)
            var extraFilesObject: JObject = this.getRequestHashMap().get(DownloadItemData.EXTRA_FILES)
            if HttpFileUploadUtil.getInstance().isValid(extraFilesObject):
                var fileItem: FileItem = FileItem(JObject(extraFilesObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                HttpFileUploadUtil.log(fileItem)
                if this.isValid(fileName, size) == false:
                    discard
                else:
                    this.processFile(fileItem)
                    this.unzip(fileItem)
            else:
                this.getRequestHashMap().remove(DownloadItemData.EXTRA_FILES)
            var hashMap: HashMap = this.getRequestHashMap()
            hashMap.put(this.basicItemData.ID, this.itemInterface.getId())
            var licenseObject: JObject = hashMap.get(DownloadItemData.LICENSE_FILE)
            if (not jIsNil(licenseObject)):
                hashMap.put(DownloadItemData.LICENSE_FILE, (FileItem(JObject(licenseObject))).getName())
                discard
            else:
                hashMap.put(DownloadItemData.LICENSE_FILE, StringUtil.getInstance().EMPTY_STRING)
            var fileObject: JObject = hashMap.get(DownloadItemData.FILE)
            if (not jIsNil(fileObject)):
                hashMap.put(DownloadItemData.FILE, (FileItem(JObject(fileObject))).getName())
                discard
            else:
                hashMap.put(DownloadItemData.FILE, StringUtil.getInstance().EMPTY_STRING)
            this.downloadableItem = newDownloadableItem(hashMap)
            var downloadableItemValidation: DownloadableItemValidation = newDownloadableItemValidation(this.downloadableItem)
            if downloadableItemValidation.isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF("DownloadableItem is not valid", this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUpdateFileValidationView.put("Exception in validation", this, this.commonStringsOfUpdateFileValidationView.IS_VALID, e)
            return false

method toValidationInfoDoc*(this: UpdateFileValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UpdateFileValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: UpdateFileValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if StringValidationUtil.getInstance().isEmpty(command) or jCompareTo(command, this.commonStringsOfUpdateFileValidationView.UPDATE) != 0:
                return StringUtil.getInstance().EMPTY_STRING
            if (jIsNil(this.itemInterface)):
                let ITEM_NOT_FOUND: string = "Item Does Not Exist"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF(ITEM_NOT_FOUND, this, "validationInfo()")
                return ITEM_NOT_FOUND
            var basicItemValidation: BasicItemValidation = newBasicItemValidation(this.itemInterface)
            if basicItemValidation.isValid() == false:
                stringBuffer.append(basicItemValidation.validationInfo())
                stringBuffer.append("<br/>")
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            var fullCategory: string = newStringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()).toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfUpdateFileValidationView.putF(jstr("Category: ") & jstr(fullCategory), this, "validationInfo()")
            var categoryFile: AbFile = AbFile.createAbFile(fullCategory)
            if (not categoryFile.isDirectory()):
                stringBuffer.append("Category ")
                stringBuffer.append(this.itemInterface.getCategory())
                stringBuffer.append(" does not exist.")
                stringBuffer.append("<br />")
            var downloadableFileObject: JObject = this.getRequestHashMap().get(DownloadItemData.FILE)
            if HttpFileUploadUtil.getInstance().isValid(downloadableFileObject):
                var fileItem: FileItem = FileItem(JObject(downloadableFileObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                this.validationInfo(stringBuffer, fileName, size)
                discard
            else:
                stringBuffer.append("Download File Missing")
                stringBuffer.append("<br/>")
            var licenseFileObject: JObject = this.getRequestHashMap().get(DownloadItemData.LICENSE_FILE)
            if HttpFileUploadUtil.getInstance().isValid(licenseFileObject):
                var fileItem: FileItem = FileItem(JObject(licenseFileObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                this.validationInfo(stringBuffer, fileName, size)
                discard
            else:
                discard
            var extraFilesObject: JObject = this.getRequestHashMap().get(DownloadItemData.EXTRA_FILES)
            if HttpFileUploadUtil.getInstance().isValid(extraFilesObject):
                var fileItem: FileItem = FileItem(JObject(extraFilesObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                this.validationInfo(stringBuffer, fileName, size)
                discard
            else:
                discard
            if (not jIsNil(this.downloadableItem)):
                var downloadableItemValidation: DownloadableItemValidation = newDownloadableItemValidation(this.downloadableItem)
                if downloadableItemValidation.isValid() == false:
                    let log: string = downloadableItemValidation.validationInfo()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtilOfUpdateFileValidationView.putF(log, this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                    stringBuffer.append(log)
                    stringBuffer.append("<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfUpdateFileValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method isValid*(this: UpdateFileValidationView, fileName: string, size: int64): bool {.base, discardable.} =
        var fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINDOWNLOADABLEFILESIZE):
            if size < int64(fileData.MAXDOWNLOADABLEFILESIZE):
                if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("File name is not valid: ")
                        stringBuffer.append(fileName)
                        this.logUtilOfUpdateFileValidationView.putF(stringBuffer.toString(), this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                    return false
                else:
                    discard
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("File Size To Large: ")
                    stringBuffer.appendlong(size)
                    stringBuffer.append(">")
                    stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE)
                    this.logUtilOfUpdateFileValidationView.putF(stringBuffer.toString(), this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
                return false
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("File Size To Small: ")
                stringBuffer.appendlong(size)
                stringBuffer.append(">")
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE)
                this.logUtilOfUpdateFileValidationView.putF(stringBuffer.toString(), this, this.commonStringsOfUpdateFileValidationView.IS_VALID)
            return false
        return true

method validationInfo*(this: UpdateFileValidationView, stringBuffer: StringMaker, fileName: string, size: int64) {.base.} =
        var fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINDOWNLOADABLEFILESIZE):
            if size < int64(fileData.MAXDOWNLOADABLEFILESIZE):
                if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    stringBuffer.append("File Name must be more than ")
                    stringBuffer.appendint(fileData.MINLEN)
                    stringBuffer.append(" and less than ")
                    stringBuffer.appendint(fileData.MAXLEN)
                    stringBuffer.append(" characters in length: ")
                    stringBuffer.append(fileName)
                    stringBuffer.append("<br/>")
                    discard
                else:
                    discard
            else:
                stringBuffer.append("File Is Not The Right Size. ")
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE)
                stringBuffer.append("< >")
                stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE)
                stringBuffer.append("<br/>")

method getTransformInfoInterface*(this: UpdateFileValidationView): TransformInfoInterface {.discardable.} =
        return procCall(DownloadableInventoryItemView(this).getTransformInfoInterface())

when declared(newUpdateFileValidationViewHook1):
    newUpdateFileValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView = newUpdateFileValidationView(transformInfoInterface)

