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
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import views/admin/inventory/download/DownloadableInventoryItemView as DownloadableInventoryItemViewModule
export DownloadableInventoryItemViewModule

type
    AddFileValidationView* = ref object of DownloadableInventoryItemView
        logUtilOfAddFileValidationView*: LogUtil
        basicItemDataOfAddFileValidationView*: BasicItemData

converter jAsValidationComponentInterface*(value: AddFileValidationView): ValidationComponentInterface = cast[ValidationComponentInterface](value)
converter jAsTransformInterface*(value: AddFileValidationView): TransformInterface = cast[TransformInterface](value)
converter jAsDomDocumentMappingInterface*(value: AddFileValidationView): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
converter jAsCompositeTransformInfoInterface*(value: AddFileValidationView): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
converter jAsValidationInterface*(value: AddFileValidationView): ValidationInterface = cast[ValidationInterface](value)
proc newAddFileValidationView*(transformInfoInterface: TransformInfoInterface): AddFileValidationView
proc initAddFileValidationView*(this: AddFileValidationView, transformInfoInterface: TransformInfoInterface)
method isValid*(this: AddFileValidationView): bool {.base, discardable.}
method toValidationInfoDoc*(this: AddFileValidationView): Document {.base, discardable.}
method toValidationInfoNode*(this: AddFileValidationView, document: Document): Node {.base, discardable.}
method validationInfo*(this: AddFileValidationView): string {.base, discardable.}
method isValid*(this: AddFileValidationView, fileName: string, size: int64): bool {.base, discardable.}
method validationInfo*(this: AddFileValidationView, stringBuffer: StringMaker, fileName: string, size: int64) {.base.}
method getTransformInfoInterface*(this: AddFileValidationView): TransformInfoInterface {.discardable.}

var AddFileValidationView_ADDPRODUCTValue: string
var AddFileValidationView_ADDPRODUCTSet = false
var AddFileValidationView_ADDPRODUCTFailed = false
proc ADDPRODUCT*(t: typedesc[AddFileValidationView]): string =
    if not AddFileValidationView_ADDPRODUCTSet:
        AddFileValidationView_ADDPRODUCTSet = true
        try:
            AddFileValidationView_ADDPRODUCTValue = "Finish"
        except JException:
            AddFileValidationView_ADDPRODUCTFailed = true
            raise
    elif AddFileValidationView_ADDPRODUCTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AddFileValidationView")
    AddFileValidationView_ADDPRODUCTValue

var AddFileValidationView_ADDANOTHERDOWNLOADABLEValue: string
var AddFileValidationView_ADDANOTHERDOWNLOADABLESet = false
var AddFileValidationView_ADDANOTHERDOWNLOADABLEFailed = false
proc ADDANOTHERDOWNLOADABLE*(t: typedesc[AddFileValidationView]): string =
    if not AddFileValidationView_ADDANOTHERDOWNLOADABLESet:
        AddFileValidationView_ADDANOTHERDOWNLOADABLESet = true
        try:
            AddFileValidationView_ADDANOTHERDOWNLOADABLEValue = "Add Another"
        except JException:
            AddFileValidationView_ADDANOTHERDOWNLOADABLEFailed = true
            raise
    elif AddFileValidationView_ADDANOTHERDOWNLOADABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AddFileValidationView")
    AddFileValidationView_ADDANOTHERDOWNLOADABLEValue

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
proc initFieldsAddFileValidationView(this: AddFileValidationView) =
    this.logUtilOfAddFileValidationView = LogUtil.getInstance()
    this.basicItemDataOfAddFileValidationView = BasicItemData.getInstance()
    discard

proc initAddFileValidationView*(this: AddFileValidationView, transformInfoInterface: TransformInfoInterface) =
        initDownloadableInventoryItemView(this, transformInfoInterface)
        this.initFieldsAddFileValidationView()

proc newAddFileValidationView*(transformInfoInterface: TransformInfoInterface): AddFileValidationView =
    result = jnewNamed(AddFileValidationView(), "views.admin.inventory.download.AddFileValidationView")
    initAddFileValidationView(result, transformInfoInterface)

method isValid*(this: AddFileValidationView): bool {.base, discardable.} =
        try:
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if StringValidationUtil.getInstance().isEmpty(command) or (jCompareTo(command, AddFileValidationView.ADDPRODUCT) != 0 and jCompareTo(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF(jstr("Invalid AdminCommand=") & jstr(command), this, this.commonStrings.IS_VALID)
                return false
            try:
                var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
                this.itemInterface = inventoryEntity.getItem(this.id)
            except CatchableError as jcaught:
                let jexception = jToException(jcaught)
                if jCatches(jexception, "MoneyException"):
                    let e = MoneyException(jexception)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtilOfAddFileValidationView.put("Existing Item With MoneyException", this, this.commonStrings.IS_VALID, e)
                else:
                    raise jcaught
            if (jIsNil(this.itemInterface)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF("Item Does Not Exist", this, this.commonStrings.IS_VALID)
                return false
            if newBasicItemValidation(this.itemInterface).isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF("BasicItem is not valid", this, this.commonStrings.IS_VALID)
                return false
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            var fullCategory: string = newStringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()).toString()
            var categoryFile: AbFile = AbFile.createAbFile(fullCategory)
            if (not categoryFile.isDirectory()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF(jstr("Category Does Not Exist: ") & jstr(fullCategory), this, this.commonStrings.IS_VALID)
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
            hashMap.put(this.basicItemDataOfAddFileValidationView.ID, this.itemInterface.getId())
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
                    this.logUtilOfAddFileValidationView.putF("DownloadableItem is not valid", this, this.commonStrings.IS_VALID)
                return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddFileValidationView.put("Exception in validation", this, this.commonStrings.IS_VALID, e)
            return false

method toValidationInfoDoc*(this: AddFileValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: AddFileValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: AddFileValidationView): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if StringValidationUtil.getInstance().isEmpty(command) or (jCompareTo(command, AddFileValidationView.ADDPRODUCT) != 0 and jCompareTo(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0):
                return StringUtil.getInstance().EMPTY_STRING
            if (jIsNil(this.itemInterface)):
                let ITEM_NOT_FOUND: string = "Item Does Not Exist"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF(ITEM_NOT_FOUND, this, "validationInfo()")
                return ITEM_NOT_FOUND
            var basicItemValidation: BasicItemValidation = newBasicItemValidation(this.itemInterface)
            if basicItemValidation.isValid() == false:
                stringBuffer.append(basicItemValidation.validationInfo())
                stringBuffer.append("<br/>")
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            var fullCategory: string = newStringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()).toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfAddFileValidationView.putF(jstr("Category: ") & jstr(fullCategory), this, "validationInfo()")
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
                        this.logUtilOfAddFileValidationView.putF(log, this, this.commonStrings.IS_VALID)
                    stringBuffer.append(log)
                    stringBuffer.append("<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddFileValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method isValid*(this: AddFileValidationView, fileName: string, size: int64): bool {.base, discardable.} =
        var fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINDOWNLOADABLEFILESIZE):
            if size < int64(fileData.MAXDOWNLOADABLEFILESIZE):
                if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("File name is not valid: ")
                        stringBuffer.append(fileName)
                        this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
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
                    this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                return false
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("File Size To Small: ")
                stringBuffer.appendlong(size)
                stringBuffer.append(">")
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE)
                this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            return false
        return true

method validationInfo*(this: AddFileValidationView, stringBuffer: StringMaker, fileName: string, size: int64) {.base.} =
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

method getTransformInfoInterface*(this: AddFileValidationView): TransformInfoInterface {.discardable.} =
        return procCall(DownloadableInventoryItemView(this).getTransformInfoInterface())

when declared(newAddFileValidationViewHook1):
    newAddFileValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): DownloadableInventoryItemView = newAddFileValidationView(transformInfoInterface)

