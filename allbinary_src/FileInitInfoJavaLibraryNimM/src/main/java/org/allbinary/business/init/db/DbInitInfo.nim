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
# package org.allbinary.business.init.db

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/http/HttpData as HttpDataModule
export HttpDataModule
import org/allbinary/logic/io/file/directory/Directory as DirectoryModule
export DirectoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule

type
    DbInitInfo* = ref object of DbConnectionInfo
        commonStrings*: CommonStrings
        directory*: Directory
        httpData*: HttpData
        GET_URL*: string
        PACKAGE*: string
        initFileName*: string
        hasRead*: bool

proc newDbInitInfo*(initFileName: string, read: bool): DbInitInfo
proc initDbInitInfo*(this: DbInitInfo, initFileName: string, read: bool)
method getUrl*(this: DbInitInfo): string {.discardable.}
method write*(this: DbInitInfo) {.base.}
method load*(this: DbInitInfo) {.base.}
method setHasRead*(this: DbInitInfo, value: bool) {.base.}
method updateIfNeeded*(this: DbInitInfo) {.base.}
method getName*(this: DbInitInfo): string {.discardable.}
method getUserName*(this: DbInitInfo): string {.discardable.}
method getPassword*(this: DbInitInfo): string {.discardable.}
method getSchema*(this: DbInitInfo): string {.discardable.}
method getServer*(this: DbInitInfo): string {.discardable.}
method getPort*(this: DbInitInfo): string {.discardable.}

import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/io/AbDataInputStream as AbDataInputStreamModule
export AbDataInputStreamModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/system/security/crypt/DatabaseEncoder as DatabaseEncoderModule
export DatabaseEncoderModule
import org/allbinary/logic/system/security/crypt/WeakCrypt as WeakCryptModule
export WeakCryptModule


# Java field initializers run after the base initializer
proc initFieldsDbInitInfo(this: DbInitInfo) =
    this.commonStrings = CommonStrings.getInstance()
    this.directory = Directory.getInstance()
    this.httpData = HttpData.getInstance()
    this.GET_URL = "getUrl"
    this.PACKAGE = FREEBLISKET_PATH_GLOBALS.getInstance().DBINITPATH
    
    this.hasRead = false
    discard

proc initDbInitInfo*(this: DbInitInfo, initFileName: string, read: bool) =
        initDbConnectionInfo(this)
        this.initFieldsDbInitInfo()
        this.initFileName = initFileName
        if read:
            this.updateIfNeeded()
            discard
        else:
            this.setHasRead(true)

proc newDbInitInfo*(initFileName: string, read: bool): DbInitInfo =
    result = jnewNamed(DbInitInfo(), "org.allbinary.business.init.db.DbInitInfo")
    initDbInitInfo(result, initFileName, read)

method getUrl*(this: DbInitInfo): string {.discardable.} =
        var url: string = procCall(DbConnectionInfo(this).getUrl())
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
            PreLogUtil.put(jstr(this.httpData.URL_LABEL) & jstr(url), this, this.GET_URL)
        return url

method write*(this: DbInitInfo) {.base.} =
        let PATH: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(this.PACKAGE), StringUtil.getInstance().EMPTY_STRING)
        this.directory.create(PATH)
        let FILEABPATH: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(this.PACKAGE), this.initFileName)
        try:
            let newFile: AbFile = AbFile.createAbFileFromAbPath(FILEABPATH)
            newFile.createNewFile()
            let dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile)
            try:
                let cryptedJdbcDriver: JArray[int8] = newWeakCrypt(1).encrypt(this.getJdbcDriver()).getBytes()
                let cryptedName: JArray[int8] = newWeakCrypt(2).encrypt(this.getName()).getBytes()
                let cryptedUserName: JArray[int8] = newWeakCrypt(3).encrypt(this.getUserName()).getBytes()
                let cryptedPassword: JArray[int8] = newWeakCrypt(4).encrypt(this.getPassword()).getBytes()
                let cryptedSchema: JArray[int8] = newWeakCrypt(5).encrypt(this.getSchema()).getBytes()
                let cryptedServer: JArray[int8] = newWeakCrypt(6).encrypt(this.getServer()).getBytes()
                let cryptedPort: JArray[int8] = newWeakCrypt(7).encrypt(this.getPort()).getBytes()
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedJdbcDriver))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedName))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedUserName))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPassword))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedSchema))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedServer))
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPort))
                this.hasRead = false
            finally:
                StreamUtil.getInstance().close(dataOutputStream)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(jstr("Failed Write: ") & jstr(FILEABPATH.toString()), this, "write", e)

method load*(this: DbInitInfo) {.base.} =
        let FILEABPATH: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(this.PACKAGE), this.initFileName)
        try:
            let file: AbFile = AbFile.createAbFileFromAbPath(FILEABPATH)
            if file.isFile():
                let iFile: AbFileInputStream = AbFileInputStream.createFromAbFile(file)
                let iData: AbDataInputStream = newAbDataInputStream(iFile)
                try:
                    let decryptedJdbcDriver: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedName: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedUserName: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedPassword: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedSchema: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedServer: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    let decryptedPort: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                    this.setJdbcDriver(newWeakCrypt(1).decrypt(decryptedJdbcDriver))
                    this.setName(newWeakCrypt(2).decrypt(decryptedName))
                    this.setUserName(newWeakCrypt(3).decrypt(decryptedUserName))
                    this.setPassword(newWeakCrypt(4).decrypt(decryptedPassword))
                    this.setSchema(newWeakCrypt(5).decrypt(decryptedSchema))
                    this.setServer(newWeakCrypt(6).decrypt(decryptedServer))
                    this.setPort(newWeakCrypt(7).decrypt(decryptedPort))
                    let stringUtil: StringUtil = StringUtil.getInstance()
                finally:
                    StreamUtil.getInstance().close(iData)
            else:
                this.hasRead = false
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    PreLogUtil.put(jstr("Not a File - Failed Loading: ") & jstr(FILEABPATH.toString()), this, this.commonStrings.LOAD)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(jstr("Failed Loading: ") & jstr(FILEABPATH.toString()), this, this.commonStrings.LOAD, e)

method setHasRead*(this: DbInitInfo, value: bool) {.base.} =
        this.hasRead = value

method updateIfNeeded*(this: DbInitInfo) {.base.} =
        try:
            if (not this.hasRead):
                this.hasRead = true
                this.load()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "updateIfNeeded", e)

method getName*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
            PreLogUtil.put(jstr("Name: ") & jstr(procCall(DbConnectionInfo(this).getName())), this, "getName")
        return procCall(DbConnectionInfo(this).getName())

method getUserName*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
            PreLogUtil.put(jstr("Name: ") & jstr(procCall(DbConnectionInfo(this).getUserName())), this, "getUserName")
        return procCall(DbConnectionInfo(this).getUserName())

method getPassword*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        return procCall(DbConnectionInfo(this).getPassword())

method getSchema*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        return procCall(DbConnectionInfo(this).getSchema())

method getServer*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        return procCall(DbConnectionInfo(this).getServer())

method getPort*(this: DbInitInfo): string {.discardable.} =
        this.updateIfNeeded()
        return procCall(DbConnectionInfo(this).getPort())

when declared(newDbInitInfoHook2):
    newDbInitInfoHook2 = proc (initFileName: string, read: bool): DbConnectionInfo = newDbInitInfo(initFileName, read)

