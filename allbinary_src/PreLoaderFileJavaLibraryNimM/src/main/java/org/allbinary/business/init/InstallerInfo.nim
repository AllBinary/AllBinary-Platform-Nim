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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    InstallerInfo* = ref object of JObject
        logUtil*: LogUtil

proc newInstallerInfo*(): InstallerInfo
proc initInstallerInfo*(this: InstallerInfo)
method write*(this: InstallerInfo) {.base.}
method read*(this: InstallerInfo) {.base.}
proc setHasRead*(t: typedesc[InstallerInfo], value: bool)
method setUserName*(this: InstallerInfo, userName: string) {.base.}
method setPassword*(this: InstallerInfo, password: string) {.base.}
method updateIfNeeded*(this: InstallerInfo) {.base.}
method getUserName*(this: InstallerInfo): string {.base, discardable.}
method getPassword*(this: InstallerInfo): string {.base, discardable.}
method isValid*(this: InstallerInfo, userName: string, password: string): bool {.base, discardable.}

var InstallerInfo_INITFILENAMEValue: string
var InstallerInfo_INITFILENAMESet = false
var InstallerInfo_INITFILENAMEFailed = false
proc INITFILENAME*(t: typedesc[InstallerInfo]): string =
    if not InstallerInfo_INITFILENAMESet:
        InstallerInfo_INITFILENAMESet = true
        try:
            InstallerInfo_INITFILENAMEValue = "installerdata.dat"
        except JException:
            InstallerInfo_INITFILENAMEFailed = true
            raise
    elif InstallerInfo_INITFILENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_INITFILENAMEValue

var InstallerInfo_hasReadValue: bool
var InstallerInfo_hasReadSet = false
var InstallerInfo_hasReadFailed = false
proc hasRead*(t: typedesc[InstallerInfo]): bool =
    if not InstallerInfo_hasReadSet:
        InstallerInfo_hasReadSet = true
        try:
            InstallerInfo_hasReadValue = false
        except JException:
            InstallerInfo_hasReadFailed = true
            raise
    elif InstallerInfo_hasReadFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_hasReadValue
proc `hasRead=`*(t: typedesc[InstallerInfo], value: bool) =
    InstallerInfo_hasReadSet = true
    InstallerInfo_hasReadValue = value

import org/allbinary/globals/PATH_GLOBALS as PATH_GLOBALSModule
export PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/AbDataInputStream as AbDataInputStreamModule
export AbDataInputStreamModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/AbFileLocalInputStream as AbFileLocalInputStreamModule
export AbFileLocalInputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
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
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var InstallerInfo_instanceValue: InstallerInfo
var InstallerInfo_instanceSet = false
var InstallerInfo_instanceFailed = false
proc instance*(t: typedesc[InstallerInfo]): InstallerInfo =
    if not InstallerInfo_instanceSet:
        InstallerInfo_instanceSet = true
        try:
            InstallerInfo_instanceValue = newInstallerInfo()
        except JException:
            InstallerInfo_instanceFailed = true
            raise
    elif InstallerInfo_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_instanceValue

var InstallerInfo_PACKAGEValue: string
var InstallerInfo_PACKAGESet = false
var InstallerInfo_PACKAGEFailed = false
proc PACKAGE*(t: typedesc[InstallerInfo]): string =
    if not InstallerInfo_PACKAGESet:
        InstallerInfo_PACKAGESet = true
        try:
            InstallerInfo_PACKAGEValue = PATH_GLOBALS.getInstance().INIT_PATH
        except JException:
            InstallerInfo_PACKAGEFailed = true
            raise
    elif InstallerInfo_PACKAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_PACKAGEValue

var InstallerInfo_userNameValue: string
var InstallerInfo_userNameSet = false
var InstallerInfo_userNameFailed = false
proc userName*(t: typedesc[InstallerInfo]): string =
    if not InstallerInfo_userNameSet:
        InstallerInfo_userNameSet = true
        try:
            InstallerInfo_userNameValue = StringUtil.getInstance().EMPTY_STRING
        except JException:
            InstallerInfo_userNameFailed = true
            raise
    elif InstallerInfo_userNameFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_userNameValue
proc `userName=`*(t: typedesc[InstallerInfo], value: string) =
    InstallerInfo_userNameSet = true
    InstallerInfo_userNameValue = value

var InstallerInfo_passwordValue: string
var InstallerInfo_passwordSet = false
var InstallerInfo_passwordFailed = false
proc password*(t: typedesc[InstallerInfo]): string =
    if not InstallerInfo_passwordSet:
        InstallerInfo_passwordSet = true
        try:
            InstallerInfo_passwordValue = StringUtil.getInstance().EMPTY_STRING
        except JException:
            InstallerInfo_passwordFailed = true
            raise
    elif InstallerInfo_passwordFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InstallerInfo")
    InstallerInfo_passwordValue
proc `password=`*(t: typedesc[InstallerInfo], value: string) =
    InstallerInfo_passwordSet = true
    InstallerInfo_passwordValue = value


# Java field initializers run after the base initializer
proc initFieldsInstallerInfo(this: InstallerInfo) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initInstallerInfo*(this: InstallerInfo) =
        this.initFieldsInstallerInfo()
        discard

proc newInstallerInfo*(): InstallerInfo =
    result = jnewNamed(InstallerInfo(), "org.allbinary.business.init.InstallerInfo")
    initInstallerInfo(result)

method write*(this: InstallerInfo) {.base.} =
        var FILEABPATH: AbPath = newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(InstallerInfo.PACKAGE), InstallerInfo.INITFILENAME)
        try:
            var newFile: AbFile = AbFile.createAbFileFromAbPath(FILEABPATH)
            newFile.createNewFile()
            var dataOutputStream: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile)
            var cryptedUserName: JArray[int8] = newWeakCrypt(1).encrypt(this.getUserName()).getBytes()
            var cryptedPassword: JArray[int8] = newWeakCrypt(2).encrypt(this.getPassword()).getBytes()
            dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedUserName))
            dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPassword))
            InstallerInfo.hasRead = false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                this.logUtil.putF("Failed", this, "write")
            raise e

method read*(this: InstallerInfo) {.base.} =
        var FILEABPATH: AbPath = newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(InstallerInfo.PACKAGE), InstallerInfo.INITFILENAME)
        try:
            var file: AbFile = AbFile.createAbFileFromAbPath(FILEABPATH)
            if file.isFile():
                var iFile: AbFileLocalInputStream = newAbFileLocalInputStream(file)
                var iData: AbDataInputStream = newAbDataInputStream(iFile)
                var decryptedUserName: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                var decryptedPassword: string = jNewString(DatabaseEncoder.decode(iData.readUTF()))
                this.setUserName(newWeakCrypt(1).decrypt(decryptedUserName))
                this.setPassword(newWeakCrypt(2).decrypt(decryptedPassword))
                discard
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    this.logUtil.putF(jstr("Not a File - Failed Loading: ") & jstr(FILEABPATH.toString()), this, "read")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                this.logUtil.putF("Failed", this, "read")

proc setHasRead*(t: typedesc[InstallerInfo], value: bool) =
        InstallerInfo.hasRead = value

method setUserName*(this: InstallerInfo, userName: string) {.base.} =
        InstallerInfo.userName = userName

method setPassword*(this: InstallerInfo, password: string) {.base.} =
        InstallerInfo.password = password

method updateIfNeeded*(this: InstallerInfo) {.base.} =
        if (not InstallerInfo.hasRead):
            InstallerInfo.hasRead = true
            this.read()
            if (jIsNil(InstallerInfo.userName)) or (jIsNil(InstallerInfo.password)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    this.logUtil.putF("Failed", this, "updateIfNeeded")

method getUserName*(this: InstallerInfo): string {.base, discardable.} =
        this.updateIfNeeded()
        return InstallerInfo.userName

method getPassword*(this: InstallerInfo): string {.base, discardable.} =
        this.updateIfNeeded()
        return InstallerInfo.password

method isValid*(this: InstallerInfo, userName: string, password: string): bool {.base, discardable.} =
        this.updateIfNeeded()
        if (not jIsNil(InstallerInfo.userName)) and jCompareTo(InstallerInfo.userName, userName) == 0 and (not jIsNil(InstallerInfo.password)) and jCompareTo(InstallerInfo.password, password) == 0:
            return true
        return false

when defined(jStaticCheck):
    proc jStaticCheckInstallerInfo() {.used.} =
        InstallerInfo.setHasRead(default(bool))
        discard InstallerInfo.instance
        discard InstallerInfo.PACKAGE
        discard InstallerInfo.userName
        discard InstallerInfo.password


when defined(jClinits):
    proc jclinitInstallerInfo*() =
        discard InstallerInfo.instance
        discard InstallerInfo.PACKAGE
        discard InstallerInfo.userName
        discard InstallerInfo.password


