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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigInterface as TransformInfoObjectConfigInterfaceModule
export TransformInfoObjectConfigInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule

type
    TransformInfo* = ref object of TransformInfoInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        abeClientInformation*: AbeClientInformationInterface
        isChild*: bool
        name*: string
        storeName*: string
        objectFileName*: string
        anyType*: JObject
        objectConfigFileName*: string
        objectConfigInterface*: TransformInfoObjectConfigInterface
        `template`*: string
        templateFileName*: string
        dataFileName*: string
        data*: string

proc newTransformInfo*(): TransformInfo
proc newTransformInfo*(name: string): TransformInfo
proc newTransformInfo*(name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string): TransformInfo
proc initTransformInfo*(this: TransformInfo)
proc initTransformInfo*(this: TransformInfo, name: string)
proc initTransformInfo*(this: TransformInfo, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string)
method override*(this: TransformInfo, hashMap: HashMap)
method log*(this: TransformInfo): string {.discardable.}
method setName*(this: TransformInfo, value: string)
method setStoreName*(this: TransformInfo, value: string)
method getStoreName*(this: TransformInfo): string {.discardable.}
method setObject*(this: TransformInfo, anyType: JObject)
method setObjectFile*(this: TransformInfo, value: string)
method setTemplate*(this: TransformInfo, value: string)
method setTemplateFile*(this: TransformInfo, value: string)
method setObjectConfigFileName*(this: TransformInfo, value: string) {.base.}
method setObjectConfigFile*(this: TransformInfo, value: string) {.base.}
method setObjectConfig*(this: TransformInfo, value: string) {.base.}
method setDataFile*(this: TransformInfo, value: string)
method setData*(this: TransformInfo, value: string)
method getName*(this: TransformInfo): string {.discardable.}
method getObject*(this: TransformInfo): JObject {.discardable.}
method getObjectFile*(this: TransformInfo): string {.discardable.}
method getTemplate*(this: TransformInfo): string {.discardable.}
method getTemplateFile*(this: TransformInfo): string {.discardable.}
method getTemplateFilePath*(this: TransformInfo): AbPath {.discardable.}
method getObjectConfigFilePath*(this: TransformInfo): AbPath {.base, discardable.}
method getDataFilePath*(this: TransformInfo): AbPath {.discardable.}
method getObjectConfigFile*(this: TransformInfo): string {.base, discardable.}
method getData*(this: TransformInfo): string {.base, discardable.}
method getDataDocument*(this: TransformInfo): Document {.discardable.}
method getDataFile*(this: TransformInfo): string {.discardable.}
method toHashMap*(this: TransformInfo): HashMap {.discardable.}
method toVector*(this: TransformInfo): BasicArrayList {.discardable.}
method getKey*(this: TransformInfo): JObject {.discardable.}
method setChild*(this: TransformInfo)
method isChild*(this: TransformInfo): bool {.discardable.}
method getObjectConfigInterface*(this: TransformInfo): TransformInfoObjectConfigInterface {.discardable.}
method setObjectConfigInterface*(this: TransformInfo, objectConfigInterface: TransformInfoObjectConfigInterface)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/data/tree/dom/document/XmlDocumentHelper as XmlDocumentHelperModule
export XmlDocumentHelperModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/Encoder as EncoderModule
export EncoderModule
import org/allbinary/logic/control/crypt/file/CryptFileReader as CryptFileReaderModule
export CryptFileReaderModule
import org/allbinary/logic/io/OutputTypeData as OutputTypeDataModule
export OutputTypeDataModule
import org/allbinary/logic/io/path/AbFilePath as AbFilePathModule
export AbFilePathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/visual/transform/info/data/TransformInfoDataData as TransformInfoDataDataModule
export TransformInfoDataDataModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfigAndManipulatorFactory as TransformInfoObjectConfigAndManipulatorFactoryModule
export TransformInfoObjectConfigAndManipulatorFactoryModule
import org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData as TransformInfoTemplateDataModule
export TransformInfoTemplateDataModule
import org/allbinary/logic/visual/transform/info/viewObject/TransformInfoObjectData as TransformInfoObjectDataModule
export TransformInfoObjectDataModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfo(this: TransformInfo) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    this.isChild = false
    this.name = ""
    this.storeName = ""
    this.objectFileName = ""
    
    this.objectConfigFileName = ""
    
    this.`template` = ""
    this.templateFileName = ""
    this.dataFileName = ""
    this.data = StringUtil.getInstance().EMPTY_STRING
    discard

proc initTransformInfo*(this: TransformInfo) =
        this.initFieldsTransformInfo()
        discard

proc newTransformInfo*(): TransformInfo =
    result = jnewNamed(TransformInfo(), "org.allbinary.logic.visual.transform.info.TransformInfo")
    initTransformInfo(result)

proc initTransformInfo*(this: TransformInfo, name: string) =
        this.initFieldsTransformInfo()
        this.setName(name)

proc newTransformInfo*(name: string): TransformInfo =
    result = jnewNamed(TransformInfo(), "org.allbinary.logic.visual.transform.info.TransformInfo")
    initTransformInfo(result, name)

proc initTransformInfo*(this: TransformInfo, name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string) =
        this.initFieldsTransformInfo()
        this.setName(name)
        this.setObjectFile(objectFileName)
        this.setObjectConfigFile(objectConfigFileName)
        this.setTemplateFile(templateFileName)
        this.setDataFile(dataFileName)

proc newTransformInfo*(name: string, objectFileName: string, objectConfigFileName: string, templateFileName: string, dataFileName: string): TransformInfo =
    result = jnewNamed(TransformInfo(), "org.allbinary.logic.visual.transform.info.TransformInfo")
    initTransformInfo(result, name, objectFileName, objectConfigFileName, templateFileName, dataFileName)

method override*(this: TransformInfo, hashMap: HashMap) =
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        var aName: string = jCastString(hashMap.get(transformInfoData.NAME))
        if (not stringValidationUtil.isEmpty(aName)):
            this.name = aName
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("TransformInfo properties overridden for: ")
            stringBuffer.append(this.getName())
            stringBuffer.append("\n properties: ")
            stringBuffer.append(hashMap.toString())
            this.logUtil.putF(stringBuffer.toString(), this, "override(HashMap hashMap)")
        var aStoreName: string = jCastString(hashMap.get(StoreFrontData.getInstance().NAME))
        if (not stringValidationUtil.isEmpty(aStoreName)):
            this.storeName = aStoreName
        var aObjectFileName: string = jCastString(hashMap.get(transformInfoData.OBJECTFILENAME))
        if (not stringValidationUtil.isEmpty(aObjectFileName)):
            this.objectFileName = aObjectFileName
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(this.storeName)
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        var fileAbPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        var aObject: string = jCastString(hashMap.get(transformInfoData.OBJECT))
        if (not stringValidationUtil.isEmpty(aObject)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TransformInfo override view Object for: ") & jstr(this.getName()), this, "override(HashMap hashMap)")
            var fileDataString: string = newCryptFileReader(TransformInfoObjectData.getInstance().UNCRYPTED_EXTENSION, TransformInfoObjectData.getInstance().ENCRYPTED_EXTENSION).get(newAbPath(fileAbPath.toString(), aObject))
            if (not jIsNil(fileDataString)):
                this.anyType = fileDataString
        if (not stringValidationUtil.isEmpty(jCastString(hashMap.get(transformInfoData.OBJECTCONFIG)))):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TransformInfo override ObjectConfig for: ") & jstr(this.getName()), this, "override(HashMap hashMap)")
            this.setObjectConfig(jCastString(hashMap.get(transformInfoData.OBJECTCONFIG)))
        var objectConfigFileName: string = jCastString(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME))
        if (not stringValidationUtil.isEmpty(objectConfigFileName)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TransformInfo override ObjectConfig File for: ") & jstr(this.getName()), this, "override(HashMap hashMap)")
            this.setObjectConfigFile(objectConfigFileName)
        var `type`: string = jCastString(hashMap.get(OutputTypeData.getInstance().NAME))
        if (not stringValidationUtil.isEmpty(`type`)):
            if (jIsNil(this.getObjectConfigInterface())):
                this.setObjectConfigInterface(newTransformInfoObjectConfig(this))
            this.getObjectConfigInterface().setOutputTypeName(`type`)
        var aTemplateFileName: string = jCastString(hashMap.get(transformInfoData.TEMPLATEFILENAME))
        if (not stringValidationUtil.isEmpty(aTemplateFileName)):
            this.templateFileName = aTemplateFileName
        var aTemplate: string = jCastString(hashMap.get(transformInfoData.TEMPLATE))
        if (not stringValidationUtil.isEmpty(aTemplate)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TransformInfo override Template for: ") & jstr(this.getName()), this, "override(HashMap hashMap)")
            var fileDataString: string = newCryptFileReader(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION).get(newAbPath(fileAbPath.toString(), aTemplate))
            if (not stringValidationUtil.isEmpty(fileDataString)):
                this.`template` = fileDataString
        var aDataFileName: string = jCastString(hashMap.get(transformInfoData.DATAFILENAME))
        if (not stringValidationUtil.isEmpty(aDataFileName)):
            this.dataFileName = aDataFileName
        var aData: string = jCastString(hashMap.get(transformInfoData.DATA))
        if (not stringValidationUtil.isEmpty(aData)):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("TransformInfo override Data for: ") & jstr(this.getName()), this, "override(HashMap hashMap)")
            var fileDataString: string = newCryptFileReader(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION).get(newAbPath(fileAbPath.toString(), aData))
            if (not stringValidationUtil.isEmpty(fileDataString)):
                this.data = fileDataString
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            stringBuffer = newStringMaker()
            stringBuffer.append("Name: ")
            stringBuffer.append(aName)
            stringBuffer.append("\nTemp Object File: ")
            stringBuffer.append(aObject)
            stringBuffer.append("\nTemp Object Config File: ")
            stringBuffer.append(this.getObjectConfigFilePath().toString())
            stringBuffer.append("\nTemp Template File: ")
            stringBuffer.append(aTemplate)
            stringBuffer.append("\nTemp Data File: ")
            stringBuffer.append(aData)
            stringBuffer.append("\nStore Name: ")
            stringBuffer.append(aStoreName)
            stringBuffer.append("\nObjectFile: ")
            stringBuffer.append(this.getObjectFile())
            stringBuffer.append("->TransformInfo")
            this.logUtil.putF(stringBuffer.toString(), this, "TransformInfoInterface(HashMap)")
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
            this.logUtil.putF(this.log(), this, "override")

method log*(this: TransformInfo): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("Name: ")
        stringBuffer.append(this.name)
        stringBuffer.append("\nObject File: ")
        stringBuffer.append(this.objectFileName)
        stringBuffer.append("\nObject Config File Path: ")
        stringBuffer.append(this.getObjectConfigFile())
        stringBuffer.append("\nTemplate File: ")
        stringBuffer.append(this.templateFileName)
        stringBuffer.append("\nData File: ")
        stringBuffer.append(this.dataFileName)
        stringBuffer.append("\nStore Name: ")
        stringBuffer.append(this.storeName)
        stringBuffer.append(CommonSeps.getInstance().NEW_LINE)
        stringBuffer.append(this.getObjectFile())
        stringBuffer.append("->TransformInfo")
        stringBuffer.append("TransformInfoInterface(HashMap)")
        return stringBuffer.toString()

method setName*(this: TransformInfo, value: string) =
        this.name = value

method setStoreName*(this: TransformInfo, value: string) =
        this.storeName = value

method getStoreName*(this: TransformInfo): string {.discardable.} =
        return this.storeName

method setObject*(this: TransformInfo, anyType: JObject) =
        this.anyType = anyType

method setObjectFile*(this: TransformInfo, value: string) =
        this.objectFileName = value

method setTemplate*(this: TransformInfo, value: string) =
        this.`template` = value

method setTemplateFile*(this: TransformInfo, value: string) =
        this.templateFileName = value

method setObjectConfigFileName*(this: TransformInfo, value: string) {.base.} =
        this.objectConfigFileName = value

method setObjectConfigFile*(this: TransformInfo, value: string) {.base.} =
        this.objectConfigFileName = value
        this.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, this, this.getObjectConfigFilePath()))

method setObjectConfig*(this: TransformInfo, value: string) {.base.} =
        var document: Document = DomDocumentHelper.create(value)
        this.setObjectConfigInterface(TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, this, document))

method setDataFile*(this: TransformInfo, value: string) =
        this.dataFileName = value

method setData*(this: TransformInfo, value: string) =
        this.data = value

method getName*(this: TransformInfo): string {.discardable.} =
        return this.name

method getObject*(this: TransformInfo): JObject {.discardable.} =
        return this.anyType

method getObjectFile*(this: TransformInfo): string {.discardable.} =
        return this.objectFileName

method getTemplate*(this: TransformInfo): string {.discardable.} =
        return this.`template`

method getTemplateFile*(this: TransformInfo): string {.discardable.} =
        return this.templateFileName

method getTemplateFilePath*(this: TransformInfo): AbPath {.discardable.} =
        return newAbFilePath(this.getTemplateFile())

method getObjectConfigFilePath*(this: TransformInfo): AbPath {.base, discardable.} =
        return newAbFilePath(this.getObjectConfigFile())

method getDataFilePath*(this: TransformInfo): AbPath {.discardable.} =
        return newAbFilePath(this.getDataFile())

method getObjectConfigFile*(this: TransformInfo): string {.base, discardable.} =
        return this.objectConfigFileName

method getData*(this: TransformInfo): string {.base, discardable.} =
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        var dataFileString: string = this.getDataFile()
        if (not stringValidationUtil.isEmpty(dataFileString)):
            try:
                var fileData: string = newCryptFileReader(TransformInfoDataData.getInstance().UNCRYPTED_EXTENSION, TransformInfoDataData.getInstance().ENCRYPTED_EXTENSION).get(this.getDataFilePath())
                if (not stringValidationUtil.isEmpty(this.data)):
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                        this.logUtil.putF(jstr("Data File overriding existing data: ") & jstr(this.getDataFilePath()), this, "getData()")
                this.data = fileData
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                    this.logUtil.put(jstr("Could Not Load Data from: ") & jstr(this.getDataFile()), this, "getData()", e)
        try:
            if (not stringValidationUtil.isEmpty(this.data)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                    this.logUtil.putF(jstr("Data: ") & jstr(XmlDocumentHelper.toString(DomDocumentHelper.create(this.data))), this, "getData()")
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Name: ")
                    stringBuffer.append(this.name)
                    stringBuffer.append("\nEmpty Data For: ")
                    stringBuffer.append(dataFileString)
                    stringBuffer.append("\nPath: ")
                    stringBuffer.append(this.getDataFilePath().toFileSystemString())
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                        this.logUtil.putF(stringBuffer.toString(), this, "getData()")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(jstr("Could Not Preview Data: ") & jstr(this.data), this, "getData()", e)
        return this.data

method getDataDocument*(this: TransformInfo): Document {.discardable.} =
        var localData: string = this.getData()
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if stringValidationUtil.isEmpty(localData):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.putF("No Data So Creating New Document", this, "getDataDocument()")
            return DomDocumentHelper.create()
        else:
            var document: Document = DomDocumentHelper.create(localData)
            return document

method getDataFile*(this: TransformInfo): string {.discardable.} =
        return this.dataFileName

method toHashMap*(this: TransformInfo): HashMap {.discardable.} =
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(transformInfoData.NAME, this.name)
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName)
        hashMap.put(transformInfoData.OBJECTFILENAME, this.objectFileName)
        hashMap.put(transformInfoData.OBJECT, this.anyType)
        hashMap.put(transformInfoData.OBJECTCONFIGFILENAME, this.getObjectConfigFile())
        hashMap.put(transformInfoData.OBJECTCONFIG, Encoder.encode(jGetBytes(this.getObjectConfigInterface().toString())))
        hashMap.put(transformInfoData.TEMPLATEFILENAME, this.templateFileName)
        hashMap.put(transformInfoData.TEMPLATE, this.`template`)
        hashMap.put(transformInfoData.DATAFILENAME, this.dataFileName)
        hashMap.put(transformInfoData.DATA, Encoder.encode(jGetBytes(this.data)))
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time)
        return hashMap

method toVector*(this: TransformInfo): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(this.name)
        vector.add(this.storeName)
        vector.add(this.objectFileName)
        vector.add(this.anyType)
        vector.add(this.getObjectConfigFile())
        vector.add(Encoder.encode(jGetBytes(this.getObjectConfigInterface().toString())))
        vector.add(this.templateFileName)
        vector.add(this.`template`)
        vector.add(this.dataFileName)
        vector.add(Encoder.encode(jGetBytes(this.data)))
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        vector.add(time)
        vector.add(time)
        return vector

method getKey*(this: TransformInfo): JObject {.discardable.} =
        return JObject(JObject(this.getName()))

method setChild*(this: TransformInfo) =
        this.isChild = true

method isChild*(this: TransformInfo): bool {.discardable.} =
        return this.isChild

method getObjectConfigInterface*(this: TransformInfo): TransformInfoObjectConfigInterface {.discardable.} =
        return this.objectConfigInterface

method setObjectConfigInterface*(this: TransformInfo, objectConfigInterface: TransformInfoObjectConfigInterface) =
        this.objectConfigInterface = objectConfigInterface

