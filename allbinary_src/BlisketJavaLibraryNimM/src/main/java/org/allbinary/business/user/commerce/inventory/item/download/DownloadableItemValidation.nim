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
# package org.allbinary.business.user.commerce.inventory.item.download

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/Validation as ValidationModule
export ValidationModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/item/download/DownloadableItem as DownloadableItemModule
export DownloadableItemModule

type
    DownloadableItemValidation* = ref object of Validation
        logUtil*: LogUtil
        downloadableItem*: DownloadableItem

proc newDownloadableItemValidation*(downloadableItem: DownloadableItem): DownloadableItemValidation
proc initDownloadableItemValidation*(this: DownloadableItemValidation, downloadableItem: DownloadableItem)
method isValid*(this: DownloadableItemValidation): bool {.discardable.}
method validationInfo*(this: DownloadableItemValidation): string {.discardable.}
method toValidationInfoDoc*(this: DownloadableItemValidation): Document {.discardable.}
method toValidationInfoNode*(this: DownloadableItemValidation, document: Document): Node {.discardable.}

import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDownloadableItemValidation(this: DownloadableItemValidation) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initDownloadableItemValidation*(this: DownloadableItemValidation, downloadableItem: DownloadableItem) =
        initValidation(this)
        this.initFieldsDownloadableItemValidation()
        this.downloadableItem = downloadableItem

proc newDownloadableItemValidation*(downloadableItem: DownloadableItem): DownloadableItemValidation =
    result = jnewNamed(DownloadableItemValidation(), "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation")
    initDownloadableItemValidation(result, downloadableItem)

method isValid*(this: DownloadableItemValidation): bool {.discardable.} =
        try:
            if (jIsNil(this.downloadableItem.getId())) or this.downloadableItem.getId().length() < 1 or this.downloadableItem.getId().length() > AbSqlData.MAXNUM:
                return false
            if (not jIsNil(this.downloadableItem.getId())) and (not StringValidationUtil.getInstance().isNumber(this.downloadableItem.getId())):
                return false
            if (jIsNil(this.downloadableItem.getSystem())) or this.downloadableItem.getSystem().length() < 1 or this.downloadableItem.getSystem().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.downloadableItem.getPlatform())) or this.downloadableItem.getPlatform().length() < 1 or this.downloadableItem.getPlatform().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.downloadableItem.getSpecialName())) or this.downloadableItem.getSpecialName().length() < 0 or this.downloadableItem.getSpecialName().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.downloadableItem.getVersion())) or this.downloadableItem.getVersion().length() < 1 or this.downloadableItem.getVersion().length() > AbSqlData.MAXSTRING:
                return false
            if (jIsNil(this.downloadableItem.getChanges())) or this.downloadableItem.getChanges().length() < 1 or this.downloadableItem.getChanges().length() > AbSqlData.MAXBLOB:
                return false
            if (jIsNil(this.downloadableItem.getSize())):
                return false
            else:
                var size: string = this.downloadableItem.getSize().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    return false
            if (jIsNil(this.downloadableItem.getValidTime())):
                return false
            else:
                var size: string = this.downloadableItem.getValidTime().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    return false
            if (jIsNil(this.downloadableItem.getRetries())):
                return false
            else:
                var size: string = this.downloadableItem.getRetries().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: DownloadableItemValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.downloadableItem.getId())) or this.downloadableItem.getId().length() < 1 or this.downloadableItem.getId().length() > AbSqlData.MAXNUM:
                stringBuffer.append("Id is invalid. Must be number < ")
                stringBuffer.appendint(AbSqlData.MAXNUM)
                stringBuffer.append(" and > 0 digits.<br/>")
            if (not jIsNil(this.downloadableItem.getId())) and (not StringValidationUtil.getInstance().isNumber(this.downloadableItem.getId())):
                stringBuffer.append("Id is invalid. Must be > 0.<br/>")
            if (jIsNil(this.downloadableItem.getSystem())) or this.downloadableItem.getSystem().length() < 1 or this.downloadableItem.getSystem().length() > AbSqlData.MAXSTRING:
                stringBuffer.append("System value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData.MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            if (jIsNil(this.downloadableItem.getPlatform())) or this.downloadableItem.getPlatform().length() < 1 or this.downloadableItem.getPlatform().length() > AbSqlData.MAXSTRING:
                stringBuffer.append("Platform value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData.MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            if (jIsNil(this.downloadableItem.getSpecialName())) or this.downloadableItem.getSpecialName().length() < 0 or this.downloadableItem.getSpecialName().length() > AbSqlData.MAXSTRING:
                stringBuffer.append("Special Name value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData.MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            if (jIsNil(this.downloadableItem.getVersion())) or this.downloadableItem.getVersion().length() < 1 or this.downloadableItem.getVersion().length() > AbSqlData.MAXSTRING:
                stringBuffer.append("Version value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData.MAXSTRING)
                stringBuffer.append(" and > 0 characters long.<br/>")
            if (jIsNil(this.downloadableItem.getChanges())) or this.downloadableItem.getChanges().length() < 0 or this.downloadableItem.getChanges().length() > AbSqlData.MAXBLOB:
                stringBuffer.append("Changes value is invalid. Must be < ")
                stringBuffer.appendint(AbSqlData.MAXBLOB)
                stringBuffer.append(" and >= 0 characters long.<br/>")
            if (jIsNil(this.downloadableItem.getSize())):
                stringBuffer.append("File Size is null")
                discard
            else:
                var size: string = this.downloadableItem.getSize().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    stringBuffer.append("File Size is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData.MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
            if (jIsNil(this.downloadableItem.getValidTime())):
                stringBuffer.append("Valid Time is null")
                discard
            else:
                var size: string = this.downloadableItem.getValidTime().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    stringBuffer.append("Valid Time is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData.MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
            if (jIsNil(this.downloadableItem.getRetries())):
                stringBuffer.append("Retries is null")
                discard
            else:
                var size: string = this.downloadableItem.getRetries().toString()
                if jLength(size) < 1 or jLength(size) > AbSqlData.MAXNUM:
                    stringBuffer.append("Retries is invalid. Must be number < ")
                    stringBuffer.appendint(AbSqlData.MAXNUM)
                    stringBuffer.append(" and > 0 digits.<br/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: DownloadableItemValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: DownloadableItemValidation, document: Document): Node {.discardable.} =
        return nil

when declared(newDownloadableItemValidationHook1):
    newDownloadableItemValidationHook1 = proc (downloadableItem: DownloadableItem): Validation = newDownloadableItemValidation(downloadableItem)

