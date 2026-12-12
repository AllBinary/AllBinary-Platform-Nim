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
# package org.allbinary.business.context.modules.storefront

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathUtil as AbPathUtilModule
export AbPathUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule

type
    StoreFront* = ref object of StoreFrontInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        directory*: Directory
        stringUtil*: StringUtil
        abPathUtil*: AbPathUtil
        name*: string
        basketName*: string
        homeHostName*: string
        homeHostNamePath*: AbPath
        hostName*: string
        hostNamePath*: AbPath
        testHomeHostName*: string
        testHomeHostNamePath*: AbPath
        testHostName*: string
        testHostNamePath*: AbPath
        imagePath*: AbPath
        staticPath*: AbPath
        categoryPath*: AbPath
        inventoryControl*: string
        contextConfigurationInterface*: ContextConfigurationInterface
        subStores*: string
        tagLocation*: string
        packageLocation*: string
        ftp*: string
        ftpPath*: AbPath
        ftpUserName*: string
        ftpPassword*: string
        testFtp*: string
        testFtpPath*: AbPath
        testFtpUserName*: string
        testFtpPassword*: string
        timeCreated*: string
        lastModified*: string
        MINCHAR*: int32
        MINSTORENAMELENGTH*: int32
        MAXCHAR*: int32
        EMPTY_STRING*: string
        ONE_EMPTY_STRING_ARRAY*: JArray[string]

proc newStoreFront*(): StoreFront
proc newStoreFront*(request: HttpServletRequest): StoreFront
proc newStoreFront*(hashMap: HashMap): StoreFront
proc initStoreFront*(this: StoreFront)
proc initStoreFront*(this: StoreFront, request: HttpServletRequest)
proc initStoreFront*(this: StoreFront, hashMap: HashMap)
method isColumn*(this: StoreFront, columnName: string): bool {.base, discardable.}
method createPath*(this: StoreFront, key: string, hashMap: HashMap): AbPath {.base, discardable.}
method createPath*(this: StoreFront, append: string, key: string, hashMap: HashMap): AbPath {.base, discardable.}
method get*(this: StoreFront, key: string, hashMap: HashMap): string {.base, discardable.}
method create*(this: StoreFront, append: string, key: string, hashMap: HashMap): string {.base, discardable.}
method getFormData*(this: StoreFront, storeHashMap: HashMap) {.base.}
method isNameValid*(this: StoreFront): bool {.discardable.}
method isValid*(this: StoreFront): bool {.discardable.}
method nameValidationInfo*(this: StoreFront): string {.discardable.}
method validationInfo*(this: StoreFront): string {.discardable.}
method getTestHtmlPath*(this: StoreFront): string {.discardable.}
method getCurrentHostName*(this: StoreFront): string {.discardable.}
method getCurrentHostNamePath*(this: StoreFront): string {.discardable.}
method getCurrentHomeHostName*(this: StoreFront): string {.discardable.}
method getCurrentHomeHostNamePath*(this: StoreFront): string {.discardable.}
method getName*(this: StoreFront): string {.discardable.}
method getBasketName*(this: StoreFront): string {.discardable.}
method getHomeHostName*(this: StoreFront): string {.discardable.}
method getHomeHostNamePath*(this: StoreFront): string {.discardable.}
method getHostName*(this: StoreFront): string {.discardable.}
method getHostNamePath*(this: StoreFront): string {.discardable.}
method getTestHomeHostName*(this: StoreFront): string {.discardable.}
method getTestHomeHostNamePath*(this: StoreFront): string {.discardable.}
method getTestHostName*(this: StoreFront): string {.discardable.}
method getTestHostNamePath*(this: StoreFront): string {.discardable.}
method getStaticPath*(this: StoreFront): string {.discardable.}
method getCategoryPath*(this: StoreFront): string {.discardable.}
method getInventoryControl*(this: StoreFront): string {.discardable.}
method getSubStores*(this: StoreFront): BasicArrayList {.discardable.}
method getTagLocation*(this: StoreFront): string {.discardable.}
method getPackageLocation*(this: StoreFront): string {.discardable.}
method getFtp*(this: StoreFront): string {.discardable.}
method getFtpUserName*(this: StoreFront): string {.discardable.}
method getFtpPassword*(this: StoreFront): string {.discardable.}
method getTestFtp*(this: StoreFront): string {.discardable.}
method getTestFtpUserName*(this: StoreFront): string {.discardable.}
method getTestFtpPassword*(this: StoreFront): string {.discardable.}
method getFtpPath*(this: StoreFront): string {.discardable.}
method getTestFtpPath*(this: StoreFront): string {.discardable.}
method getTimeCreated*(this: StoreFront): string {.discardable.}
method getLastModified*(this: StoreFront): string {.discardable.}
method setName*(this: StoreFront, value: string)
method setBasketName*(this: StoreFront, value: string)
method setHomeHostName*(this: StoreFront, value: string)
method setHomeHostNamePath*(this: StoreFront, value: string)
method setHostName*(this: StoreFront, value: string)
method setHostNamePath*(this: StoreFront, value: string)
method setTestHomeHostName*(this: StoreFront, value: string)
method setTestHomeHostNamePath*(this: StoreFront, value: string)
method setTestHostName*(this: StoreFront, value: string)
method setTestHostNamePath*(this: StoreFront, value: string)
method setImagePath*(this: StoreFront, value: string)
method setStaticPath*(this: StoreFront, value: string)
method setCategoryPath*(this: StoreFront, value: string)
method setSubStores*(this: StoreFront, value: string) {.base.}
method setTagLocation*(this: StoreFront, value: string) {.base.}
method setPackageLocation*(this: StoreFront, value: string)
method setInventoryControl*(this: StoreFront, value: string)
method getPackageLocation*(this: StoreFront, value: string) {.base.}
method setFtp*(this: StoreFront, value: string)
method setFtpUserName*(this: StoreFront, value: string)
method setFtpPassword*(this: StoreFront, value: string)
method setTestFtp*(this: StoreFront, value: string)
method setTestFtpUserName*(this: StoreFront, value: string)
method setTestFtpPassword*(this: StoreFront, value: string)
method setTimeCreated*(this: StoreFront, value: string)
method setLastModified*(this: StoreFront, value: string)
method setFtpPath*(this: StoreFront, value: string)
method setTestFtpPath*(this: StoreFront, value: string)
method createDirectories*(this: StoreFront): bool {.base, discardable.}
method install*(this: StoreFront, current: int32, total: int32)
method installViews*(this: StoreFront, fromDirectoryAbPath: AbPath, toDirectoryAbPath: AbPath, current: int32, total: int32) {.base.}
method installResources*(this: StoreFront, fromDirectoryAbPath: AbPath, current: int32, total: int32) {.base.}
method installMedia*(this: StoreFront, fromDirectoryAbPath: AbPath, current: int32, total: int32) {.base.}
method toVector*(this: StoreFront): BasicArrayList {.discardable.}
method toHashMap*(this: StoreFront): HashMap {.discardable.}
method getKey*(this: StoreFront): JObject {.discardable.}
method getContextConfigurationInterface*(this: StoreFront): ContextConfigurationInterface {.discardable.}
method setContextConfigurationInterface*(this: StoreFront, contextConfigurationInterface: ContextConfigurationInterface)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/configuration/ContextConfiguration as ContextConfigurationModule
export ContextConfigurationModule
import org/allbinary/business/context/configuration/ContextConfigurationDomDocumentMapping as ContextConfigurationDomDocumentMappingModule
export ContextConfigurationDomDocumentMappingModule
import org/allbinary/business/context/configuration/ContextConfigurationInterfaceFactory as ContextConfigurationInterfaceFactoryModule
export ContextConfigurationInterfaceFactoryModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/SpecialCharacterUtil as SpecialCharacterUtilModule
export SpecialCharacterUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/apache/commons/lang3/StringEscapeUtils as StringEscapeUtilsModule
export StringEscapeUtilsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule

var StoreFront_RESOURCESValue: string
var StoreFront_RESOURCESSet = false
var StoreFront_RESOURCESFailed = false
proc RESOURCES*(t: typedesc[StoreFront]): string =
    if not StoreFront_RESOURCESSet:
        StoreFront_RESOURCESSet = true
        try:
            StoreFront_RESOURCESValue = jstr(" Resources") & jstr(AbPathData.getInstance().SEPARATOR)
        except JException:
            StoreFront_RESOURCESFailed = true
            raise
    elif StoreFront_RESOURCESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class StoreFront")
    StoreFront_RESOURCESValue


# Java field initializers run after the base initializer
proc initFieldsStoreFront(this: StoreFront) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.directory = Directory.getInstance()
    this.stringUtil = StringUtil.getInstance()
    this.abPathUtil = AbPathUtil.getInstance()
    this.name = this.stringUtil.EMPTY_STRING
    this.basketName = this.stringUtil.EMPTY_STRING
    this.homeHostName = this.stringUtil.EMPTY_STRING
    this.homeHostNamePath = this.abPathUtil.NO_ABPATH
    this.hostName = this.stringUtil.EMPTY_STRING
    this.hostNamePath = this.abPathUtil.NO_ABPATH
    this.testHomeHostName = this.stringUtil.EMPTY_STRING
    this.testHomeHostNamePath = this.abPathUtil.NO_ABPATH
    this.testHostName = this.stringUtil.EMPTY_STRING
    this.testHostNamePath = this.abPathUtil.NO_ABPATH
    this.imagePath = this.abPathUtil.NO_ABPATH
    this.staticPath = this.abPathUtil.NO_ABPATH
    this.categoryPath = this.abPathUtil.NO_ABPATH
    this.inventoryControl = this.stringUtil.EMPTY_STRING
    
    this.subStores = this.stringUtil.EMPTY_STRING
    this.tagLocation = this.stringUtil.EMPTY_STRING
    this.packageLocation = this.stringUtil.EMPTY_STRING
    this.ftp = this.stringUtil.EMPTY_STRING
    this.ftpPath = this.abPathUtil.NO_ABPATH
    this.ftpUserName = this.stringUtil.EMPTY_STRING
    this.ftpPassword = this.stringUtil.EMPTY_STRING
    this.testFtp = this.stringUtil.EMPTY_STRING
    this.testFtpPath = this.abPathUtil.NO_ABPATH
    this.testFtpUserName = this.stringUtil.EMPTY_STRING
    this.testFtpPassword = this.stringUtil.EMPTY_STRING
    this.timeCreated = this.stringUtil.EMPTY_STRING
    this.lastModified = this.stringUtil.EMPTY_STRING
    this.MINCHAR = 0
    this.MINSTORENAMELENGTH = 1
    this.MAXCHAR = 255
    this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
    this.ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
    discard

proc initStoreFront*(this: StoreFront) =
        this.initFieldsStoreFront()
        this.contextConfigurationInterface = newContextConfiguration()

proc newStoreFront*(): StoreFront =
    result = jnewNamed(StoreFront(), "org.allbinary.business.context.modules.storefront.StoreFront")
    initStoreFront(result)

proc initStoreFront*(this: StoreFront, request: HttpServletRequest) =
        this.initFieldsStoreFront()
        this.getFormData(newRequestParams(request).toHashMap())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING):
            this.logUtil.putF("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront")
        this.setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance().getInstance("Admin"))

proc newStoreFront*(request: HttpServletRequest): StoreFront =
    result = jnewNamed(StoreFront(), "org.allbinary.business.context.modules.storefront.StoreFront")
    initStoreFront(result, request)

proc initStoreFront*(this: StoreFront, hashMap: HashMap) =
        this.initFieldsStoreFront()
        this.getFormData(hashMap)
        let domDocumentString: string = jCastString(hashMap.get(StoreFrontData.getInstance().CONFIGURATION))
        if (jIsNil(domDocumentString)):
            let document: Document = DomDocumentHelper.create(domDocumentString)
            this.setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance().getInstance(document))

proc newStoreFront*(hashMap: HashMap): StoreFront =
    result = jnewNamed(StoreFront(), "org.allbinary.business.context.modules.storefront.StoreFront")
    initStoreFront(result, hashMap)

method isColumn*(this: StoreFront, columnName: string): bool {.base, discardable.} =
        if jCompareTo(columnName, StoreFrontData.getInstance().NAME) == 0 or jCompareTo(columnName, UserData.MAINEMAIL) == 0:
            return true
        else:
            return false

method createPath*(this: StoreFront, key: string, hashMap: HashMap): AbPath {.base, discardable.} =
        return newAbPath(this.create(this.EMPTY_STRING, key, hashMap), StringUtil.getInstance().EMPTY_STRING)

method createPath*(this: StoreFront, append: string, key: string, hashMap: HashMap): AbPath {.base, discardable.} =
        return newAbPath(this.create(append, key, hashMap), StringUtil.getInstance().EMPTY_STRING)

method get*(this: StoreFront, key: string, hashMap: HashMap): string {.base, discardable.} =
        return this.create(this.EMPTY_STRING, key, hashMap)

method create*(this: StoreFront, append: string, key: string, hashMap: HashMap): string {.base, discardable.} =
        var path: string = jCastString(hashMap.get(key))
        if StringValidationUtil.getInstance().isEmpty(path):
            return this.EMPTY_STRING
        else:
            if this.isColumn(path):
                return jstr(jCastString(hashMap.get(path))) & jstr(append)
            else:
                return path

method getFormData*(this: StoreFront, storeHashMap: HashMap) {.base.} =
        var storeFrontData: StoreFrontData = StoreFrontData.getInstance()
        this.name = jCastString(storeHashMap.get(storeFrontData.NAME))
        this.basketName = jCastString(storeHashMap.get(storeFrontData.NAME))
        this.homeHostName = jCastString(storeHashMap.get(storeFrontData.HOMEHOSTNAME))
        this.homeHostNamePath = this.createPath(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap)
        this.hostName = jCastString(storeHashMap.get(storeFrontData.HOSTNAME))
        this.hostNamePath = this.createPath(storeFrontData.HOSTNAMEPATH, storeHashMap)
        this.testHomeHostName = jCastString(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAME))
        this.testHomeHostNamePath = this.createPath(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap)
        this.testHostName = jCastString(storeHashMap.get(storeFrontData.TESTHOSTNAME))
        this.testHostNamePath = this.createPath(storeFrontData.TESTHOSTNAMEPATH, storeHashMap)
        this.imagePath = this.createPath(StoreFront.RESOURCES, storeFrontData.IMAGEPATH, storeHashMap)
        this.staticPath = this.createPath(jstr(" Products") & jstr(AbPathData.getInstance().SEPARATOR), storeFrontData.STATICPATH, storeHashMap)
        this.categoryPath = this.createPath(StoreFront.RESOURCES, storeFrontData.CATEGORYPATH, storeHashMap)
        this.inventoryControl = jCastString(storeHashMap.get(storeFrontData.INVENTORYCONTROL))
        this.subStores = jCastString(storeHashMap.get(storeFrontData.SUBSTORES))
        this.tagLocation = jCastString(storeHashMap.get(storeFrontData.TAGLOCATION))
        this.packageLocation = jCastString(storeHashMap.get(storeFrontData.PACKAGELOCATION))
        this.ftp = jCastString(storeHashMap.get(storeFrontData.FTP))
        this.ftpPath = this.createPath(storeFrontData.FTPPATH, storeHashMap)
        this.ftpUserName = jCastString(storeHashMap.get(storeFrontData.FTPUSERNAME))
        this.ftpPassword = jCastString(storeHashMap.get(storeFrontData.FTPPASSWORD))
        this.testFtp = jCastString(storeHashMap.get(storeFrontData.TESTFTP))
        this.testFtpPath = this.createPath(storeFrontData.TESTFTPPATH, storeHashMap)
        this.testFtpUserName = jCastString(storeHashMap.get(storeFrontData.TESTFTPUSERNAME))
        this.testFtpPassword = jCastString(storeHashMap.get(storeFrontData.TESTFTPPASSWORD))
        this.timeCreated = jCastString(storeHashMap.get(EntryData.getInstance().TIMECREATED))
        this.lastModified = jCastString(storeHashMap.get(EntryData.getInstance().LASTMODIFIED))

method isNameValid*(this: StoreFront): bool {.discardable.} =
        if (not StringValidationUtil.getInstance().isValidRequired(this.name, this.MINSTORENAMELENGTH, this.MAXCHAR)):
            return false
        else:
            var isEscapedCharactersContained: bool = false
            let storeNameEscaped: string = StringEscapeUtils.escapeHtml3(this.name)
            if jCompareTo(this.name, storeNameEscaped) != 0:
                isEscapedCharactersContained = true
            let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            var isSpacesContained: bool = false
            if stringValidationUtil.containsSpaces(this.name):
                isSpacesContained = true
            if isSpacesContained or isEscapedCharactersContained:
                let hashMap: HashMap = SpecialCharacterUtil.getHashMap()
                hashMap.put(newJArrayFrom[string]([CommonSeps.getInstance().SPACE]), this.ONE_EMPTY_STRING_ARRAY)
                this.name = newReplace(hashMap).all(this.name)
        return true

method isValid*(this: StoreFront): bool {.discardable.} =
        var valid: bool = true
        valid = this.isNameValid()
        let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.homeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.hostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testHomeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.imagePath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.staticPath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.categoryPath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.ftpPath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testFtpPath.toString(), this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if (not stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)):
            valid = false
        if valid.booleanValue() == true:
            return true
        else:
            return false

method nameValidationInfo*(this: StoreFront): string {.discardable.} =
        let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.name, this.MINCHAR, this.MAXCHAR)):
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Name is invalid. Must be < ")
            stringBuffer.appendint(this.MAXCHAR)
            stringBuffer.append(" and > 0 characters.<br>")
            return stringBuffer.toString()
        return this.EMPTY_STRING

method validationInfo*(this: StoreFront): string {.discardable.} =
        try:
            let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.nameValidationInfo())
            if (not stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append("Basket name is invalid. Must be < ")
                stringBuffer.appendint(this.MAXCHAR)
                stringBuffer.append(" and > 0 characters.<br>")
            if (not stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append("Home host name is invalid. Must be < ")
                stringBuffer.appendint(this.MAXCHAR)
                stringBuffer.append(" and > 0 characters.<br>")
            if (not stringValidationUtil.isValidNotRequired(this.homeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append("Home host name path is invalid. Must be < ")
                stringBuffer.appendint(this.MAXCHAR)
                stringBuffer.append(" and > 0 characters.<br>")
            if (not stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append("Host name is invalid. Must be < ")
                stringBuffer.appendint(this.MAXCHAR)
                stringBuffer.append(" and > 0 characters.<br>")
            if (not stringValidationUtil.isValidRequired(this.hostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append("Host name path is invalid. Must be < ")
                stringBuffer.appendint(this.MAXCHAR)
                stringBuffer.append(" and > 0 characters.<br>")
            if (not stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test home host name is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testHomeHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test home host name path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test host name is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testHostNamePath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test host name path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidRequired(this.imagePath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Image path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidRequired(this.staticPath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Static path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidRequired(this.categoryPath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Category path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Inventory control is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Sub stores is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Tag location is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Package location is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Ftp is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.ftpPath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Ftp path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Ftp username is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Ftp password is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test ftp is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testFtpPath.toString(), this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test ftp Path is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test ftp username is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            if (not stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)):
                stringBuffer.append(jstr(jstr("Test ftp password is invalid. Must be < ") & jstr(this.MAXCHAR)) & jstr(" and > 0 characters.<br>"))
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method getTestHtmlPath*(this: StoreFront): string {.discardable.} =
        return jstr(URLGLOBALS.getTestHtmlPath()) & jstr(this.getCurrentHostNamePath())

method getCurrentHostName*(this: StoreFront): string {.discardable.} =
        var location: string = this.EMPTY_STRING
        if URLGLOBALS.isTestingMode():
            location = this.getTestHostName()
            discard
        else:
            location = this.getHostName()
        return location

method getCurrentHostNamePath*(this: StoreFront): string {.discardable.} =
        var location: string = this.EMPTY_STRING
        if URLGLOBALS.isTestingMode():
            location = this.getTestHostNamePath()
            discard
        else:
            location = this.getHostNamePath()
        return location

method getCurrentHomeHostName*(this: StoreFront): string {.discardable.} =
        var location: string = this.EMPTY_STRING
        if URLGLOBALS.isTestingMode():
            location = this.getTestHomeHostName()
            discard
        else:
            location = this.getHomeHostName()
        return location

method getCurrentHomeHostNamePath*(this: StoreFront): string {.discardable.} =
        var location: string = this.EMPTY_STRING
        if URLGLOBALS.isTestingMode():
            location = this.getTestHomeHostNamePath()
            discard
        else:
            location = this.getHomeHostNamePath()
        return location

method getName*(this: StoreFront): string {.discardable.} =
        return this.name

method getBasketName*(this: StoreFront): string {.discardable.} =
        return this.basketName

method getHomeHostName*(this: StoreFront): string {.discardable.} =
        return this.homeHostName

method getHomeHostNamePath*(this: StoreFront): string {.discardable.} =
        return this.homeHostNamePath.toString()

method getHostName*(this: StoreFront): string {.discardable.} =
        return this.hostName

method getHostNamePath*(this: StoreFront): string {.discardable.} =
        return this.hostNamePath.toString()

method getTestHomeHostName*(this: StoreFront): string {.discardable.} =
        return this.testHomeHostName

method getTestHomeHostNamePath*(this: StoreFront): string {.discardable.} =
        return this.testHomeHostNamePath.toString()

method getTestHostName*(this: StoreFront): string {.discardable.} =
        return this.testHostName

method getTestHostNamePath*(this: StoreFront): string {.discardable.} =
        return this.testHostNamePath.toString()

method getStaticPath*(this: StoreFront): string {.discardable.} =
        return this.staticPath.toString()

method getCategoryPath*(this: StoreFront): string {.discardable.} =
        return this.categoryPath.toString()

method getInventoryControl*(this: StoreFront): string {.discardable.} =
        return this.inventoryControl

method getSubStores*(this: StoreFront): BasicArrayList {.discardable.} =
        try:
            let tokenizer: Tokenizer = newTokenizer(CommonSeps.getInstance().SEMICOLON)
            let subStoreVector: BasicArrayList = tokenizer.getTokensFromString(this.subStores, newBasicArrayListD())
            return subStoreVector
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

method getTagLocation*(this: StoreFront): string {.discardable.} =
        return this.tagLocation

method getPackageLocation*(this: StoreFront): string {.discardable.} =
        return this.packageLocation

method getFtp*(this: StoreFront): string {.discardable.} =
        return this.ftp

method getFtpUserName*(this: StoreFront): string {.discardable.} =
        return this.ftpUserName

method getFtpPassword*(this: StoreFront): string {.discardable.} =
        return this.ftpPassword

method getTestFtp*(this: StoreFront): string {.discardable.} =
        return this.testFtp

method getTestFtpUserName*(this: StoreFront): string {.discardable.} =
        return this.testFtpUserName

method getTestFtpPassword*(this: StoreFront): string {.discardable.} =
        return this.testFtpPassword

method getFtpPath*(this: StoreFront): string {.discardable.} =
        return this.ftpPath.toString()

method getTestFtpPath*(this: StoreFront): string {.discardable.} =
        return this.testFtpPath.toString()

method getTimeCreated*(this: StoreFront): string {.discardable.} =
        return this.timeCreated

method getLastModified*(this: StoreFront): string {.discardable.} =
        return this.lastModified

method setName*(this: StoreFront, value: string) =
        this.name = value

method setBasketName*(this: StoreFront, value: string) =
        this.basketName = value

method setHomeHostName*(this: StoreFront, value: string) =
        this.homeHostName = value

method setHomeHostNamePath*(this: StoreFront, value: string) =
        this.homeHostNamePath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setHostName*(this: StoreFront, value: string) =
        this.hostName = value

method setHostNamePath*(this: StoreFront, value: string) =
        this.hostNamePath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setTestHomeHostName*(this: StoreFront, value: string) =
        this.testHomeHostName = value

method setTestHomeHostNamePath*(this: StoreFront, value: string) =
        this.testHomeHostNamePath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setTestHostName*(this: StoreFront, value: string) =
        this.testHostName = value

method setTestHostNamePath*(this: StoreFront, value: string) =
        this.testHostNamePath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setImagePath*(this: StoreFront, value: string) =
        this.imagePath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setStaticPath*(this: StoreFront, value: string) =
        this.staticPath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setCategoryPath*(this: StoreFront, value: string) =
        this.categoryPath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setSubStores*(this: StoreFront, value: string) {.base.} =
        this.subStores = value

method setTagLocation*(this: StoreFront, value: string) {.base.} =
        this.tagLocation = value

method setPackageLocation*(this: StoreFront, value: string) =
        this.packageLocation = value

method setInventoryControl*(this: StoreFront, value: string) =
        this.inventoryControl = value

method getPackageLocation*(this: StoreFront, value: string) {.base.} =
        this.packageLocation = value

method setFtp*(this: StoreFront, value: string) =
        this.ftp = value

method setFtpUserName*(this: StoreFront, value: string) =
        this.ftpUserName = value

method setFtpPassword*(this: StoreFront, value: string) =
        this.ftpPassword = value

method setTestFtp*(this: StoreFront, value: string) =
        this.testFtp = value

method setTestFtpUserName*(this: StoreFront, value: string) =
        this.testFtpUserName = value

method setTestFtpPassword*(this: StoreFront, value: string) =
        this.testFtpPassword = value

method setTimeCreated*(this: StoreFront, value: string) =
        this.timeCreated = value

method setLastModified*(this: StoreFront, value: string) =
        this.lastModified = value

method setFtpPath*(this: StoreFront, value: string) =
        this.ftpPath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method setTestFtpPath*(this: StoreFront, value: string) =
        this.testFtpPath = newAbPath(value, StringUtil.getInstance().EMPTY_STRING)

method createDirectories*(this: StoreFront): bool {.base, discardable.} =
        var storeAbPath: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(this.getCurrentHomeHostNamePath()), StringUtil.getInstance().EMPTY_STRING)
        if (not this.directory.create(storeAbPath)):
            return false
        if (not this.directory.create(newAbPath(jstr(storeAbPath) & jstr(this.getCategoryPath()), StringUtil.getInstance().EMPTY_STRING))):
            return false
        if (not this.directory.create(newAbPath(jstr(storeAbPath) & jstr(this.getStaticPath()), StringUtil.getInstance().EMPTY_STRING))):
            return false
        return true

method install*(this: StoreFront, current: int32, total: int32) =
        try:
            if (not this.createDirectories()):
                raise newJException("Exception", "Unable to create store directories")
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(URLGLOBALS.getMainPath())
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
            let viewPath: string = stringBuffer.toString()
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH)
            let fromDirectoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append("special")
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            let fromSpecialDirectoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(viewPath)
            stringBuffer.append(this.getName())
            stringBuffer.append(AbPathData.getInstance().SEPARATOR)
            let toDirectoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
            if current == 0:
                if (not this.directory.create(toDirectoryAbPath)):
                    raise newJException("Exception", jstr("Unable to create store view directory: ") & jstr(toDirectoryAbPath.toString()))
            let viewTotal: int32 = (total *% 85) div 100
            let installTotal: int32 = (total *% 93) div 100
            if current < viewTotal:
                let file: AbFile = AbFile.createAbFileFromAbPath(fromSpecialDirectoryAbPath)
                if file.isDirectory():
                    var halfViewTotal: int32 = viewTotal div 2
                    if current < halfViewTotal:
                        this.installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal)
                        discard
                    elif current < viewTotal:
                        this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current -% halfViewTotal, viewTotal -% halfViewTotal)
                else:
                    this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal)
            elif current < installTotal:
                this.installResources(fromDirectoryAbPath, current -% viewTotal, installTotal -% viewTotal)
                discard
            else:
                this.installMedia(fromDirectoryAbPath, current -% installTotal, total -% installTotal)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "install()", e)
            raise e

method installViews*(this: StoreFront, fromDirectoryAbPath: AbPath, toDirectoryAbPath: AbPath, current: int32, total: int32) {.base.} =
        FileUtil.getInstance().copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total)

method installResources*(this: StoreFront, fromDirectoryAbPath: AbPath, current: int32, total: int32) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(fromDirectoryAbPath.toString())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append("Resources")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        let installCategoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(this.getCurrentHomeHostNamePath())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append(this.getCategoryPath())
        let categoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        FileUtil.getInstance().copyDirectoryPortion(installCategoryAbPath, categoryAbPath, true, false, current, total)

method installMedia*(this: StoreFront, fromDirectoryAbPath: AbPath, current: int32, total: int32) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(fromDirectoryAbPath.toString())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().TEMPLATEPATH)
        stringBuffer.append("images")
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        let viewStoreImagesDirectoryAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        let storeAbPath: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(this.getCurrentHomeHostNamePath()), StringUtil.getInstance().EMPTY_STRING)
        FileUtil.getInstance().copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total)

method toVector*(this: StoreFront): BasicArrayList {.discardable.} =
        let dataVector: BasicArrayList = newBasicArrayListD()
        dataVector.add(this.name)
        dataVector.add(this.homeHostName)
        dataVector.add(this.homeHostNamePath.toString())
        dataVector.add(this.hostName)
        dataVector.add(this.hostNamePath.toString())
        dataVector.add(this.testHomeHostName)
        dataVector.add(this.testHomeHostNamePath.toString())
        dataVector.add(this.testHostName)
        dataVector.add(this.testHostNamePath.toString())
        dataVector.add(this.imagePath.toString())
        dataVector.add(this.staticPath.toString())
        dataVector.add(this.categoryPath.toString())
        dataVector.add(this.inventoryControl)
        let contextConfigurationDomDocumentMapping: ContextConfigurationDomDocumentMapping = newContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface())
        dataVector.add(contextConfigurationDomDocumentMapping.toDomDocumentString())
        dataVector.add(this.subStores)
        dataVector.add(this.tagLocation)
        dataVector.add(this.packageLocation)
        dataVector.add(this.ftp)
        dataVector.add(this.ftpPath.toString())
        dataVector.add(this.ftpUserName)
        dataVector.add(this.ftpPassword)
        dataVector.add(this.testFtp)
        dataVector.add(this.testFtpPath.toString())
        dataVector.add(this.testFtpUserName)
        dataVector.add(this.testFtpPassword)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        dataVector.add(time)
        dataVector.add(time)
        return dataVector

method toHashMap*(this: StoreFront): HashMap {.discardable.} =
        let storeFrontData: StoreFrontData = StoreFrontData.getInstance()
        let dataHashMap: HashMap = StdUtil.getInstance().createHashMap()
        dataHashMap.put(storeFrontData.NAME, this.name)
        dataHashMap.put(storeFrontData.HOMEHOSTNAME, this.homeHostName)
        dataHashMap.put(storeFrontData.HOMEHOSTNAMEPATH, this.homeHostNamePath.toString())
        dataHashMap.put(storeFrontData.HOSTNAME, this.hostName)
        dataHashMap.put(storeFrontData.HOSTNAMEPATH, this.hostNamePath.toString())
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAME, this.testHomeHostName)
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAMEPATH, this.testHomeHostNamePath.toString())
        dataHashMap.put(storeFrontData.TESTHOSTNAME, this.testHostName)
        dataHashMap.put(storeFrontData.TESTHOSTNAMEPATH, this.testHostNamePath.toString())
        dataHashMap.put(storeFrontData.IMAGEPATH, this.imagePath.toString())
        dataHashMap.put(storeFrontData.STATICPATH, this.staticPath.toString())
        dataHashMap.put(storeFrontData.CATEGORYPATH, this.categoryPath.toString())
        dataHashMap.put(storeFrontData.INVENTORYCONTROL, this.inventoryControl)
        var contextConfigurationDomDocumentMapping: ContextConfigurationDomDocumentMapping = newContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface())
        dataHashMap.put(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping.toDomDocumentString())
        dataHashMap.put(storeFrontData.SUBSTORES, this.subStores)
        dataHashMap.put(storeFrontData.TAGLOCATION, this.tagLocation)
        dataHashMap.put(storeFrontData.PACKAGELOCATION, this.packageLocation)
        dataHashMap.put(storeFrontData.FTP, this.ftp)
        dataHashMap.put(storeFrontData.FTPPATH, this.ftpPath.toString())
        dataHashMap.put(storeFrontData.FTPUSERNAME, this.ftpUserName)
        dataHashMap.put(storeFrontData.FTPPASSWORD, this.ftpPassword)
        dataHashMap.put(storeFrontData.TESTFTP, this.testFtp)
        dataHashMap.put(storeFrontData.TESTFTPPATH, this.testFtpPath.toString())
        dataHashMap.put(storeFrontData.TESTFTPUSERNAME, this.testFtpUserName)
        dataHashMap.put(storeFrontData.TESTFTPPASSWORD, this.testFtpPassword)
        let calendar: Calendar = Calendar.getInstance()
        let time: string = jNewString(calendar.getTimeInMillis().toString())
        dataHashMap.put(EntryData.getInstance().LASTMODIFIED, time)
        return dataHashMap

method getKey*(this: StoreFront): JObject {.discardable.} =
        return JObject(JObject(this.getName()))

method getContextConfigurationInterface*(this: StoreFront): ContextConfigurationInterface {.discardable.} =
        return this.contextConfigurationInterface

method setContextConfigurationInterface*(this: StoreFront, contextConfigurationInterface: ContextConfigurationInterface) =
        this.contextConfigurationInterface = contextConfigurationInterface

when defined(jStaticCheck):
    proc jStaticCheckStoreFront() {.used.} =
        discard StoreFront.RESOURCES


when defined(jClinits):
    proc jclinitStoreFront*() =
        discard StoreFront.RESOURCES


