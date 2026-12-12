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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/Validation as ValidationModule
export ValidationModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    LogoValidation* = ref object of Validation
        logUtil*: LogUtil
        logoFileItem*: FileItem
        logoAbPath*: AbPath
        logoFile*: string
        isFile*: bool

converter jAsDomNodeInterface*(value: LogoValidation): DomNodeInterface = cast[DomNodeInterface](value)
proc newLogoValidation*(): LogoValidation
proc newLogoValidation*(node: Node): LogoValidation
proc newLogoValidation*(hashMap: HashMap): LogoValidation
proc initLogoValidation*(this: LogoValidation)
proc initLogoValidation*(this: LogoValidation, node: Node)
proc initLogoValidation*(this: LogoValidation, hashMap: HashMap)
method getFormData*(this: LogoValidation, hashMap: HashMap) {.base.}
method isValid*(this: LogoValidation): bool {.discardable.}
method validationInfo*(this: LogoValidation): string {.discardable.}
method toValidationInfoDoc*(this: LogoValidation): Document {.discardable.}
method toValidationInfoNode*(this: LogoValidation, document: Document): Node {.discardable.}
method toHashMap*(this: LogoValidation): HashMap {.base, discardable.}
method toXmlNode*(this: LogoValidation, document: Document): Node {.base, discardable.}
method processLogoFile*(this: LogoValidation) {.base.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/HttpRequestUtil as HttpRequestUtilModule
export HttpRequestUtilModule
import org/allbinary/logic/io/file/FileData as FileDataModule
export FileDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoData as LogoDataModule
export LogoDataModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/logo/LogoImageFileUtil as LogoImageFileUtilModule
export LogoImageFileUtilModule


# Java field initializers run after the base initializer
proc initFieldsLogoValidation(this: LogoValidation) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    discard

proc initLogoValidation*(this: LogoValidation) =
        initValidation(this)
        this.initFieldsLogoValidation()
        this.isFile = false
        this.logoAbPath = nil
        this.logoFile = nil

proc newLogoValidation*(): LogoValidation =
    result = jnewNamed(LogoValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation")
    initLogoValidation(result)

proc initLogoValidation*(this: LogoValidation, node: Node) =
        initValidation(this)
        this.initFieldsLogoValidation()
        this.isFile = false
        this.logoAbPath = newAbPath(DomSearchHelper.getNode(LogoData.getInstance().IMAGEPATH, node.getChildNodes()).getNodeValue(), StringUtil.getInstance().EMPTY_STRING)
        this.logoFile = DomSearchHelper.getNode(LogoData.getInstance().IMAGEFILENAME, node.getChildNodes()).getNodeValue()

proc newLogoValidation*(node: Node): LogoValidation =
    result = jnewNamed(LogoValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation")
    initLogoValidation(result, node)

proc initLogoValidation*(this: LogoValidation, hashMap: HashMap) =
        initValidation(this)
        this.initFieldsLogoValidation()
        this.isFile = true
        this.getFormData(hashMap)

proc newLogoValidation*(hashMap: HashMap): LogoValidation =
    result = jnewNamed(LogoValidation(), "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoValidation")
    initLogoValidation(result, hashMap)

method getFormData*(this: LogoValidation, hashMap: HashMap) {.base.} =
        this.logoFileItem = FileItem(JObject(hashMap.get(LogoData.getInstance().IMAGE)))
        this.logoAbPath = newAbPath(jCastString(hashMap.get(LogoData.getInstance().IMAGEPATH)), StringUtil.getInstance().EMPTY_STRING)
        if (not jIsNil(this.logoFileItem)):
            this.logoFile = HttpRequestUtil.getInstance().generateFileName(this.logoFileItem.getName())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("HashMap: ")
            stringBuffer.append(hashMap.toString())
            stringBuffer.append("\nLogoFileName: ")
            stringBuffer.append(this.logoFile)
            this.logUtil.putF(stringBuffer.toString(), this, "getFormData()")

method isValid*(this: LogoValidation): bool {.discardable.} =
        try:
            var valid: bool = true
            var fileData: FileData = FileData.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF("LogoValidation", this, this.commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidRequired(this.logoAbPath.toString(), 0, 512)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtil.putF(jstr("logoPath is invalid: ") & jstr(this.logoAbPath.toString()), this, this.commonStrings.IS_VALID)
                return false
            if (not StringValidationUtil.getInstance().isValidRequired(this.logoFile, fileData.MINLEN, fileData.MAXLEN)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                    this.logUtil.putF(jstr("logoFile is invalid: ") & jstr(this.logoFile), this, this.commonStrings.IS_VALID)
                return false
            if this.isFile:
                if (jIsNil(this.logoFileItem)):
                    return false
                if this.logoFileItem.getSize() > fileData.MAXIMAGEFILESIZE or this.logoFileItem.getSize() < fileData.MINIMAGEFILESIZE:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtil.putF(jstr(jstr(jstr("Image File Is Not The Right Size. ") & jstr(fileData.MINIMAGEFILESIZE)) & jstr("< > ")) & jstr(fileData.MAXIMAGEFILESIZE), this, this.commonStrings.IS_VALID)
                    return false
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Logo Validation: ") & jstr(valid), this, this.commonStrings.IS_VALID)
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: LogoValidation): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Logo is not valid.")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toValidationInfoDoc*(this: LogoValidation): Document {.discardable.} =
        return nil

method toValidationInfoNode*(this: LogoValidation, document: Document): Node {.discardable.} =
        return nil

method toHashMap*(this: LogoValidation): HashMap {.base, discardable.} =
        let stringUtil: StringUtil = StringUtil.getInstance()
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(LogoData.getInstance().IMAGE, stringUtil.EMPTY_STRING)
        if (not jIsNil(this.logoFile)):
            hashMap.put(LogoData.getInstance().IMAGEPATH, this.logoAbPath.toString())
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile)
            discard
        else:
            hashMap.put(LogoData.getInstance().IMAGEPATH, nil)
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile)
        return hashMap

method toXmlNode*(this: LogoValidation, document: Document): Node {.base, discardable.} =
        var hashMap: HashMap = this.toHashMap()
        return ModDomHelper.createNameValueNodes(document, LogoData.getInstance().NAME, hashMap)

method processLogoFile*(this: LogoValidation) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Processing logoFile: ")
            stringBuffer.append(this.logoAbPath.toString())
            stringBuffer.append(this.logoFile)
            this.logUtil.putF(stringBuffer.toString(), this, "processLogoFile()")
        newLogoImageFileUtil(this.logoAbPath, this.logoFile).saveFiles(this.logoFileItem)

when declared(newLogoValidationHook0):
    newLogoValidationHook0 = proc (): Validation = newLogoValidation()

when declared(newLogoValidationHook1):
    newLogoValidationHook1 = proc (node: Node): Validation = newLogoValidation(node)

when declared(newLogoValidationHook1):
    newLogoValidationHook1 = proc (hashMap: HashMap): Validation = newLogoValidation(hashMap)

