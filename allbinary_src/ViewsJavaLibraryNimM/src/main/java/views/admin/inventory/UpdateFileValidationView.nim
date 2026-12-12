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
    UpdateFileValidationView* = ref object of InventoryItemView
        logUtilOfUpdateFileValidationView*: LogUtil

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
method validationInfo*(this: UpdateFileValidationView, stringBuffer: StringMaker, fileName: string, fileItemFieldName: string, size: int64) {.base.}
method getTransformInfoInterface*(this: UpdateFileValidationView): TransformInfoInterface {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemValidation as BasicItemValidationModule
export BasicItemValidationModule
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
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var UpdateFileValidationView_UPDATEPRODUCTValue: string
var UpdateFileValidationView_UPDATEPRODUCTSet = false
var UpdateFileValidationView_UPDATEPRODUCTFailed = false
proc UPDATEPRODUCT*(t: typedesc[UpdateFileValidationView]): string =
    if not UpdateFileValidationView_UPDATEPRODUCTSet:
        UpdateFileValidationView_UPDATEPRODUCTSet = true
        try:
            UpdateFileValidationView_UPDATEPRODUCTValue = CommonStrings.getInstance().UPDATE
        except JException:
            UpdateFileValidationView_UPDATEPRODUCTFailed = true
            raise
    elif UpdateFileValidationView_UPDATEPRODUCTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpdateFileValidationView")
    UpdateFileValidationView_UPDATEPRODUCTValue


# Java field initializers run after the base initializer
proc initFieldsUpdateFileValidationView(this: UpdateFileValidationView) =
    this.logUtilOfUpdateFileValidationView = LogUtil.getInstance()
    discard

proc initUpdateFileValidationView*(this: UpdateFileValidationView, transformInfoInterface: TransformInfoInterface) =
        initInventoryItemView(this, transformInfoInterface)
        this.initFieldsUpdateFileValidationView()

proc newUpdateFileValidationView*(transformInfoInterface: TransformInfoInterface): UpdateFileValidationView =
    result = jnewNamed(UpdateFileValidationView(), "views.admin.inventory.UpdateFileValidationView")
    initUpdateFileValidationView(result, transformInfoInterface)

method isValid*(this: UpdateFileValidationView): bool {.base, discardable.} =
        try:
            var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
            if (jIsNil(command)) or jCompareTo(command, UpdateFileValidationView.UPDATEPRODUCT) != 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF(jstr("Invalid AdminCommand=") & jstr(command), this, this.commonStrings.IS_VALID)
                return false
            if newBasicItemValidation(this.itemInterface).isValid() == false:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF("BasicItem is not valid", this, this.commonStrings.IS_VALID)
                return false
            var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(storeFrontInterface.getCurrentHostNamePath())
            stringBuffer.append(this.itemInterface.getCategory())
            var fullCategory: string = stringBuffer.toString()
            var categoryFile: AbFile = AbFile.createAbFile(fullCategory)
            if (not categoryFile.isDirectory()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF(jstr("Category Does Not Exist: ") & jstr(fullCategory), this, this.commonStrings.IS_VALID)
                return false
            var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            if (jIsNil(inventoryEntity.getItem(this.itemInterface.getId()))):
                return false
            var anyType: JObject = this.getRequestHashMap().get(this.basicItemData.IMAGE)
            if HttpFileUploadUtil.getInstance().isValid(anyType):
                var fileItem: FileItem = FileItem(JObject(anyType))
                var size: int64 = fileItem.getSize()
                var fileName: string = fileItem.getName()
                HttpFileUploadUtil.log(fileItem)
                if this.isValid(fileName, size) == false:
                    return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtilOfUpdateFileValidationView.put("Exception in validation", this, this.commonStrings.IS_VALID, e)
            return false

method toValidationInfoDoc*(this: UpdateFileValidationView): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: UpdateFileValidationView, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: UpdateFileValidationView): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var command: string = jCastString(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND))
        if (jIsNil(command)) or jCompareTo(command, UpdateFileValidationView.UPDATEPRODUCT) != 0:
            return CommonSeps.getInstance().SPACE
        stringBuffer.append(newBasicItemValidation(this.itemInterface).validationInfo())
        var storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName())
        var fullCategory: string = jstr(jstr(jCastString(URLGLOBALS.getWebappPath())) & jstr(storeFrontInterface.getCurrentHostNamePath())) & jstr(this.itemInterface.getCategory())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfUpdateFileValidationView.putF(jstr("Category: ") & jstr(fullCategory), this, "validationInfo()")
        try:
            if (jIsNil(InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()))):
                stringBuffer.append("Item does not exist.<br>")
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "MoneyException"):
                let e = MoneyException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtilOfUpdateFileValidationView.putF("Existing Item With MoneyException", this, "validationInfo()")
            else:
                raise jcaught
        var anyType: JObject = this.getRequestHashMap().get(this.basicItemData.IMAGE)
        if HttpFileUploadUtil.getInstance().isValid(anyType):
            var fileItem: FileItem = FileItem(JObject(anyType))
            var size: int64 = fileItem.getSize()
            var fileName: string = fileItem.getName()
            var fileItemFieldName: string = fileItem.getFieldName()
            this.validationInfo(stringBuffer, fileName, fileItemFieldName, size)
        return stringBuffer.toString()

method isValid*(this: UpdateFileValidationView, fileName: string, size: int64): bool {.base, discardable.} =
        var fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINIMAGEFILESIZE):
            if size < int64(fileData.MAXIMAGEFILESIZE):
                if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                    return false
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("File Size To Large: ")
                    stringBuffer.appendlong(size)
                    stringBuffer.append(">")
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE)
                    this.logUtilOfUpdateFileValidationView.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
                return false
            this.processImageFiles()
        return true

method validationInfo*(this: UpdateFileValidationView, stringBuffer: StringMaker, fileName: string, fileItemFieldName: string, size: int64) {.base.} =
        var fileData: FileData = FileData.getInstance()
        if size > int64(fileData.MINIMAGEFILESIZE):
            if jCompareTo(fileItemFieldName, this.basicItemData.IMAGE) == 0:
                if size < int64(fileData.MAXIMAGEFILESIZE):
                    if (not StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)):
                        stringBuffer.append("FileName must be >")
                        stringBuffer.appendint(fileData.MINLEN)
                        stringBuffer.append("and <")
                        stringBuffer.appendint(fileData.MAXLEN)
                        stringBuffer.append("<br />")
                else:
                    stringBuffer.append("Image File Is Not The Right Size. ")
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE)
                    stringBuffer.append("< > ")
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE)
                    stringBuffer.append("<br />")

method getTransformInfoInterface*(this: UpdateFileValidationView): TransformInfoInterface {.discardable.} =
        return procCall(InventoryItemView(this).getTransformInfoInterface())

when defined(jStaticCheck):
    proc jStaticCheckUpdateFileValidationView() {.used.} =
        discard UpdateFileValidationView.UPDATEPRODUCT


when defined(jClinits):
    proc jclinitUpdateFileValidationView*() =
        discard UpdateFileValidationView.UPDATEPRODUCT


when declared(newUpdateFileValidationViewHook1):
    newUpdateFileValidationViewHook1 = proc (transformInfoInterface: TransformInfoInterface): InventoryItemView = newUpdateFileValidationView(transformInfoInterface)

