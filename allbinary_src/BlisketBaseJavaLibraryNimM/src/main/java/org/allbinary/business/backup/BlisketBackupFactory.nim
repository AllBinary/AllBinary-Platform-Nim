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
# package org.allbinary.business.backup

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BlisketBackupFactory* = ref object of JObject
        logUtil*: LogUtil
        stringUtil*: StringUtil
        commonStrings*: CommonStrings
        directory*: Directory

proc newBlisketBackupFactory*(): BlisketBackupFactory
proc getInstance*(t: typedesc[BlisketBackupFactory]): BlisketBackupFactory {.discardable.}
method getFileBasicArrayList*(this: BlisketBackupFactory, pathString: string): BasicArrayList {.base, discardable.}
method backup*(this: BlisketBackupFactory) {.base.}
method backupViews*(this: BlisketBackupFactory) {.base.}
method backupResources*(this: BlisketBackupFactory) {.base.}
method backupJsps*(this: BlisketBackupFactory) {.base.}
method backup*(this: BlisketBackupFactory, fileBasicArrayList: BasicArrayList, zipFile: string) {.base.}

import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntity as StoreFrontsEntityModule
export StoreFrontsEntityModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/zip/ZipFileUtil as ZipFileUtilModule
export ZipFileUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var BlisketBackupFactory_instanceValue: BlisketBackupFactory
var BlisketBackupFactory_instanceSet = false
var BlisketBackupFactory_instanceFailed = false
proc instance*(t: typedesc[BlisketBackupFactory]): BlisketBackupFactory =
    if not BlisketBackupFactory_instanceSet:
        BlisketBackupFactory_instanceSet = true
        try:
            BlisketBackupFactory_instanceValue = newBlisketBackupFactory()
        except JException:
            BlisketBackupFactory_instanceFailed = true
            raise
    elif BlisketBackupFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BlisketBackupFactory")
    BlisketBackupFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBlisketBackupFactory(this: BlisketBackupFactory) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.directory = Directory.getInstance()
    discard

proc initBlisketBackupFactory*(this: BlisketBackupFactory) =
    this.initFieldsBlisketBackupFactory()

proc newBlisketBackupFactory*(): BlisketBackupFactory =
    result = jnewNamed(BlisketBackupFactory(), "org.allbinary.business.backup.BlisketBackupFactory")
    initBlisketBackupFactory(result)

proc getInstance*(t: typedesc[BlisketBackupFactory]): BlisketBackupFactory {.discardable.} =
        return BlisketBackupFactory.instance

method getFileBasicArrayList*(this: BlisketBackupFactory, pathString: string): BasicArrayList {.base, discardable.} =
        var path: AbPath = newAbPath(pathString, this.stringUtil.EMPTY_STRING)
        var file: AbFile = AbFile.createAbFileFromAbPath(path)
        return this.directory.search(file, true)

method backup*(this: BlisketBackupFactory) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "backup()")
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(PATH_GLOBALS.getInstance().BACKUP_PATH)
            var backupPath: string = stringBuffer.toString()
            var path: AbPath = newAbPath(backupPath, this.stringUtil.EMPTY_STRING)
            var fileBasicArrayList: BasicArrayList = this.getFileBasicArrayList(backupPath)
            this.backup(fileBasicArrayList, jstr(path.toFileSystemString()) & jstr("backup.zip"))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)

method backupViews*(this: BlisketBackupFactory) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "backupViews()")
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(PATH_GLOBALS.getInstance().BACKUP_PATH)
            let backupPath: string = stringBuffer.toString()
            let path: AbPath = newAbPath(backupPath, this.stringUtil.EMPTY_STRING)
            let fileBasicArrayList: BasicArrayList = newBasicArrayListD()
            let storeFrontsEntity: StoreFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance()
            let storeFrontNamesBasicArrayList: BasicArrayList = storeFrontsEntity.getStoreFrontNames()
            let size: int32 = storeFrontNamesBasicArrayList.size()
            var nextStore: string = ""
            var viewsPath: string = ""
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    nextStore = jCastString(storeFrontNamesBasicArrayList.get(index))
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(URLGLOBALS.getWebappPath())
                    stringBuffer.append(PATH_GLOBALS.getInstance().VIEWS_PATH)
                    stringBuffer.append(nextStore)
                    viewsPath = stringBuffer.toString()
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Backup Store Views: ")
                    stringBuffer.append(nextStore)
                    stringBuffer.append(" from: ")
                    stringBuffer.append(viewsPath)
                    PreLogUtil.put(stringBuffer.toString(), this, "backupViews()")
                    fileBasicArrayList.addAllList(this.getFileBasicArrayList(viewsPath))
            this.backup(fileBasicArrayList, jstr(path.toFileSystemString()) & jstr("backupViews.zip"))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupViews()", e)

method backupResources*(this: BlisketBackupFactory) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "backupResources()")
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(PATH_GLOBALS.getInstance().BACKUP_PATH)
            let backupPath: string = stringBuffer.toString()
            let path: AbPath = newAbPath(backupPath, this.stringUtil.EMPTY_STRING)
            let fileBasicArrayList: BasicArrayList = newBasicArrayListD()
            let storeFrontsEntity: StoreFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance()
            let storeFrontNamesBasicArrayList: BasicArrayList = storeFrontsEntity.getStoreFrontNames()
            let size: int32 = storeFrontNamesBasicArrayList.size()
            var nextStore: string = ""
            var storeFrontInterface: StoreFrontInterface = nil
            var resourcesPath: string = ""
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    nextStore = jCastString(storeFrontNamesBasicArrayList.get(index))
                    storeFrontInterface = storeFrontsEntity.getStoreFrontInterface(nextStore)
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(URLGLOBALS.getWebappPath())
                    stringBuffer.append(storeFrontInterface.getCurrentHostNamePath())
                    stringBuffer.append(storeFrontInterface.getCategoryPath())
                    resourcesPath = stringBuffer.toString()
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append("Backup Store Resrouces: ")
                    stringBuffer.append(nextStore)
                    stringBuffer.append(" from: ")
                    stringBuffer.append(resourcesPath)
                    PreLogUtil.put(stringBuffer.toString(), this, "backupResources()")
                    fileBasicArrayList.addAllList(this.getFileBasicArrayList(resourcesPath))
            this.backup(fileBasicArrayList, jstr(path.toFileSystemString()) & jstr("backupResources.zip"))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupResources()", e)

method backupJsps*(this: BlisketBackupFactory) {.base.} =
        try:
            this.logUtil.putF(this.commonStrings.START, this, "backupJsps()")
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(URLGLOBALS.getWebappPath())
            stringBuffer.append(PATH_GLOBALS.getInstance().BACKUP_PATH)
            let backupPath: string = stringBuffer.toString()
            let path: AbPath = newAbPath(backupPath, this.stringUtil.EMPTY_STRING)
            let fileBasicArrayList: BasicArrayList = newBasicArrayListD()
            let storeFrontsEntity: StoreFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance()
            let storeFrontNamesBasicArrayList: BasicArrayList = storeFrontsEntity.getStoreFrontNames()
            let size: int32 = storeFrontNamesBasicArrayList.size()
            var nextStore: string = ""
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    nextStore = jCastString(storeFrontNamesBasicArrayList.get(index))
                    PreLogUtil.put(jstr("Backup Store Jsps: ") & jstr(nextStore), this, "backupJsps()")
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(URLGLOBALS.getWebappPath())
                    stringBuffer.append(nextStore)
                    fileBasicArrayList.addAllList(this.getFileBasicArrayList(stringBuffer.toString()))
            this.backup(fileBasicArrayList, jstr(path.toFileSystemString()) & jstr("backupJsps.zip"))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupJsps()", e)

method backup*(this: BlisketBackupFactory, fileBasicArrayList: BasicArrayList, zipFile: string) {.base.} =
        try:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append("ZipFile: ")
            stringBuffer.append(zipFile)
            stringBuffer.append(" BasicArrayList: ")
            stringBuffer.appendint(fileBasicArrayList.size())
            PreLogUtil.put(jstr("Creating Backup Zip File: ") & jstr(stringBuffer.toString()), this, "backup()")
            ZipFileUtil.getInstance().create(zipFile, fileBasicArrayList)
            this.logUtil.putF("Created Backup Zip File", this, "backup()")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)

when defined(jStaticCheck):
    proc jStaticCheckBlisketBackupFactory() {.used.} =
        discard BlisketBackupFactory.getInstance()
        discard BlisketBackupFactory.instance


when defined(jClinits):
    proc jclinitBlisketBackupFactory*() =
        discard BlisketBackupFactory.instance


