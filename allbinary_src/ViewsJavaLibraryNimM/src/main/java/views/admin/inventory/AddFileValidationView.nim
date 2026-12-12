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
import java/lang/Boolean as BooleanModule
export BooleanModule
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
import views/admin/inventory/InventoryItemView as InventoryItemViewModule
export InventoryItemViewModule

type
    AddFileValidationView* = ref object of InventoryItemView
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
method validationInfo*(this: AddFileValidationView, stringBuffer: StringMaker, fileName: string, fileItemFieldName: string, size: int64) {.base.}
method getTransformInfoInterface*(this: AddFileValidationView): TransformInfoInterface {.discardable.}

var AddFileValidationView_ADDPRODUCTValue: string
var AddFileValidationView_ADDPRODUCTSet = false
var AddFileValidationView_ADDPRODUCTFailed = false
proc ADDPRODUCT*(t: typedesc[AddFileValidationView]): string =
    if not AddFileValidationView_ADDPRODUCTSet:
        AddFileValidationView_ADDPRODUCTSet = true
        try:
            AddFileValidationView_ADDPRODUCTValue = "Add Product"
        except JException:
            AddFileValidationView_ADDPRODUCTFailed = true
            raise
    elif AddFileValidationView_ADDPRODUCTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AddFileValidationView")
    AddFileValidationView_ADDPRODUCTValue

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemValidation as BasicItemValidationModule
export BasicItemValidationModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil as HttpFileUploadUtilModule
export HttpFileUploadUtilModule
import org/allbinary/logic/communication/http/file/upload/media/UploadMediaSingleton as UploadMediaSingletonModule
export UploadMediaSingletonModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileData as FileDataModule
export FileDataModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var AddFileValidationView_NEXTSTEPValue: string
var AddFileValidationView_NEXTSTEPSet = false
var AddFileValidationView_NEXTSTEPFailed = false
proc NEXTSTEP*(t: typedesc[AddFileValidationView]): string =
    if not AddFileValidationView_NEXTSTEPSet:
        AddFileValidationView_NEXTSTEPSet = true
        try:
            AddFileValidationView_NEXTSTEPValue = jstr(CommonLabels.getInstance().NEXT) & jstr(" Step")
        except JException:
            AddFileValidationView_NEXTSTEPFailed = true
            raise
    elif AddFileValidationView_NEXTSTEPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AddFileValidationView")
    AddFileValidationView_NEXTSTEPValue


# Java field initializers run after the base initializer
proc initFieldsAddFileValidationView(this: AddFileValidationView) =
    this.logUtilOfAddFileValidationView = LogUtil.getInstance()
    this.basicItemDataOfAddFileValidationView = BasicItemData.getInstance()
    discard

proc initAddFileValidationView*(this: AddFileValidationView, transformInfoInterface: TransformInfoInterface) =
        initInventoryItemView(this, transformInfoInterface)
        this.initFieldsAddFileValidationView()

proc newAddFileValidationView*(transformInfoInterface: TransformInfoInterface): AddFileValidationView =
    result = jnewNamed(AddFileValidationView(), "views.admin.inventory.AddFileValidationView")
    initAddFileValidationView(result, transformInfoInterface)

method isValid*(this: AddFileValidationView): bool {.base, discardable.} =
        try:
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if StringValidationUtil.getInstance().isEmpty(command) or (jCompareTo(command, AddFileValidationView.ADDPRODUCT) != 0 and jCompareTo(command, AddFileValidationView.NEXTSTEP) != 0):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Invalid AdminCommand: ")
                    stringBuffer.append(command)
                    stringBuffer.append(" must be: ")
                    stringBuffer.append(AddFileValidationView.ADDPRODUCT)
                    stringBuffer.append(" or ")
                    stringBuffer.append(AddFileValidationView.NEXTSTEP)
                    this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                return false
            var basicItemValidation: BasicItemValidation = newBasicItemValidation(this.itemInterface)
            if basicItemValidation.isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF(basicItemValidation.validationInfo(), this, this.commonStrings.IS_VALID)
                return false
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            this.itemInterface.setCategory(jstr(storeFrontInterface.getCategoryPath()) & jstr(this.itemInterface.getCategory()))
            var fullCategory: string = newStringMaker().append(URLGLOBALS.getWebappPath()).append(storeFrontInterface.getCurrentHostNamePath()).append(this.itemInterface.getCategory()).toString()
            var categoryFile: AbFile = AbFile.createAbFile(fullCategory)
            if (not categoryFile.isDirectory()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF(jstr("Category Does Not Exist: ") & jstr(fullCategory), this, this.commonStrings.IS_VALID)
                return false
            if (not jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()))):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfAddFileValidationView.putF("Item Already Exists", this, this.commonStrings.IS_VALID)
                return false
            var imageFileItemObject: JObject = this.getRequestHashMap().get(this.basicItemDataOfAddFileValidationView.IMAGE)
            if HttpFileUploadUtil.getInstance().isValid(imageFileItemObject):
                var fileItem: FileItem = FileItem(JObject(imageFileItemObject))
                var fileName: string = fileItem.getName()
                var size: int64 = fileItem.getSize()
                HttpFileUploadUtil.log(fileItem)
                if this.isValid(fileName, size) == false:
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
            if StringValidationUtil.getInstance().isEmpty(command) or (jCompareTo(command, AddFileValidationView.ADDPRODUCT) != 0 and jCompareTo(command, AddFileValidationView.NEXTSTEP) != 0):
                return StringUtil.getInstance().EMPTY_STRING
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
                stringBuffer.append(" does not exist.<br />")
            try:
                if (not jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()))):
                    stringBuffer.append("Id is already in use. Refresh the page for a valid id.<br/>")
            except CatchableError as jcaught:
                let jexception = jToException(jcaught)
                if jCatches(jexception, "MoneyException"):
                    let e = MoneyException(jexception)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtilOfAddFileValidationView.putF("Existing Item With MoneyException", this, "validationInfo()")
                else:
                    raise jcaught
            var anyType: JObject = this.getRequestHashMap().get(this.basicItemDataOfAddFileValidationView.IMAGE)
            if HttpFileUploadUtil.getInstance().isValid(anyType):
                var fileItem: FileItem = FileItem(JObject(anyType))
                var fileName: string = fileItem.getName()
                var fileItemFieldName: string = fileItem.getFieldName()
                var size: int64 = fileItem.getSize()
                this.validationInfo(stringBuffer, fileName, fileItemFieldName, size)
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtilOfAddFileValidationView.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Getting Validation Info"

method isValid*(this: AddFileValidationView, fileName: string, size: int64): bool {.base, discardable.} =
        let fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINIMAGEFILESIZE):
            if size < int64(fileData.MAXIMAGEFILESIZE):
                if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    return false
                else:
                    let pathData: AbPathData = AbPathData.getInstance()
                    let extension: string = pathData.getExtension(fileName)
                    let uploadMedia: UploadMediaSingleton = UploadMediaSingleton.getInstance()
                    if (not uploadMedia.isWriterSupported(extension)) and (not uploadMedia.isReaderSupported(extension)):
                        return false
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    let stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("File Size To Large: ")
                    stringBuffer.appendlong(size)
                    stringBuffer.append(">")
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE)
                    this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                return false
            this.processImageFiles()
            discard
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                let stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("File Size To Small: ")
                stringBuffer.appendlong(size)
                stringBuffer.append(">")
                stringBuffer.appendint(fileData.MINIMAGEFILESIZE)
                this.logUtilOfAddFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            return false
        return true

method validationInfo*(this: AddFileValidationView, stringBuffer: StringMaker, fileName: string, fileItemFieldName: string, size: int64) {.base.} =
        let fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINIMAGEFILESIZE):
            if jCompareTo(fileItemFieldName, this.basicItemDataOfAddFileValidationView.IMAGE) == 0:
                if size < int64(fileData.MAXIMAGEFILESIZE):
                    if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                        stringBuffer.append("FileName must be >")
                        stringBuffer.appendint(fileData.MINLEN)
                        stringBuffer.append(" and <")
                        stringBuffer.appendint(fileData.MAXLEN)
                        stringBuffer.append("<br/>")
                        discard
                    else:
                        let pathData: AbPathData = AbPathData.getInstance()
                        var extension: string = pathData.getExtension(fileName)
                        let uploadMedia: UploadMediaSingleton = UploadMediaSingleton.getInstance()
                        if (not uploadMedia.isWriterSupported(extension)) and (not uploadMedia.isReaderSupported(extension)):
                            stringBuffer.append("Image type: ")
                            stringBuffer.append(extension)
                            stringBuffer.append(" not supported.<br />")
                else:
                    stringBuffer.append("Image File Is To Large. ")
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE)
                    stringBuffer.append(" < > ")
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE)
                    stringBuffer.append("<br/>")
        else:
            stringBuffer.append("Image File Is To Small. ")
            stringBuffer.appendint(fileData.MINIMAGEFILESIZE)
            stringBuffer.append(" < > ")
            stringBuffer.appendint(fileData.MAXIMAGEFILESIZE)
            stringBuffer.append("<br/>")

method getTransformInfoInterface*(this: AddFileValidationView): TransformInfoInterface {.discardable.} =
        return procCall(InventoryItemView(this).getTransformInfoInterface())

when defined(jStaticCheck):
    proc jStaticCheckAddFileValidationView() {.used.} =
        discard AddFileValidationView.NEXTSTEP


when defined(jClinits):
    proc jclinitAddFileValidationView*() =
        discard AddFileValidationView.NEXTSTEP


when declared(newAddFileValidationViewHook1):
    newAddFileValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): InventoryItemView = newAddFileValidationView(transformInfoInterface)

