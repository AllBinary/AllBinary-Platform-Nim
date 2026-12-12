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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/ClassLoader as ClassLoaderModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Map as MapModule
export MapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/business/installer/DynamicInitDb as DynamicInitDbModule
export DynamicInitDbModule

type
    InitializerDatabase* = ref object of JObject
        logUtil*: LogUtil
        adminDbUserName*: string
        adminDbPassword*: string
        adminJdbcDriver*: string
        adminSchema*: string
        adminServer*: string
        adminPort*: string
        initDb*: DynamicInitDb

proc newInitializerDatabase*(abeClientInformation: AbeClientInformationInterface, map: Map): InitializerDatabase
proc newInitializerDatabase*(abeClientInformation: AbeClientInformationInterface, initHashMap: HashMap): InitializerDatabase
proc initInitializerDatabase*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, map: Map)
proc initInitializerDatabase*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, initHashMap: HashMap)
method getFormData*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap) {.base.}
method isJdbcDriverValid*(this: InitializerDatabase, jdbcDriverClassPathString: string): bool {.base, discardable.}
method isValid*(this: InitializerDatabase): bool {.base, discardable.}
method getJdbcDriverValidationInfo*(this: InitializerDatabase, jdbcDriver: string): string {.base, discardable.}
method getInvalidInfo*(this: InitializerDatabase): string {.base, discardable.}
method createUsers*(this: InitializerDatabase): bool {.base, discardable.}
method createDatabases*(this: InitializerDatabase): bool {.base, discardable.}
method createTables*(this: InitializerDatabase): bool {.base, discardable.}
method getAdminDbUserName*(this: InitializerDatabase): string {.base, discardable.}
method setAdminDbUserName*(this: InitializerDatabase, adminDbUserName: string) {.base.}
method getAdminDbPassword*(this: InitializerDatabase): string {.base, discardable.}
method setAdminDbPassword*(this: InitializerDatabase, adminDbPassword: string) {.base.}
method getAdminJdbcDriver*(this: InitializerDatabase): string {.base, discardable.}
method setAdminJdbcDriver*(this: InitializerDatabase, adminJdbcDriver: string) {.base.}
method getAdminSchema*(this: InitializerDatabase): string {.base, discardable.}
method setAdminSchema*(this: InitializerDatabase, adminSchema: string) {.base.}
method getAdminServer*(this: InitializerDatabase): string {.base, discardable.}
method setAdminServer*(this: InitializerDatabase, adminServer: string) {.base.}
method getAdminPort*(this: InitializerDatabase): string {.base, discardable.}
method setAdminPort*(this: InitializerDatabase, adminPort: string) {.base.}

var InitializerDatabase_MAXDBValue: int32
var InitializerDatabase_MAXDBSet = false
var InitializerDatabase_MAXDBFailed = false
proc MAXDB*(t: typedesc[InitializerDatabase]): int32 =
    if not InitializerDatabase_MAXDBSet:
        InitializerDatabase_MAXDBSet = true
        try:
            InitializerDatabase_MAXDBValue = 30
        except JException:
            InitializerDatabase_MAXDBFailed = true
            raise
    elif InitializerDatabase_MAXDBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializerDatabase")
    InitializerDatabase_MAXDBValue

var InitializerDatabase_MAXValue: int32
var InitializerDatabase_MAXSet = false
var InitializerDatabase_MAXFailed = false
proc MAX*(t: typedesc[InitializerDatabase]): int32 =
    if not InitializerDatabase_MAXSet:
        InitializerDatabase_MAXSet = true
        try:
            InitializerDatabase_MAXValue = 16
        except JException:
            InitializerDatabase_MAXFailed = true
            raise
    elif InitializerDatabase_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializerDatabase")
    InitializerDatabase_MAXValue

var InitializerDatabase_MINValue: int32
var InitializerDatabase_MINSet = false
var InitializerDatabase_MINFailed = false
proc MIN*(t: typedesc[InitializerDatabase]): int32 =
    if not InitializerDatabase_MINSet:
        InitializerDatabase_MINSet = true
        try:
            InitializerDatabase_MINValue = 4
        except JException:
            InitializerDatabase_MINFailed = true
            raise
    elif InitializerDatabase_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializerDatabase")
    InitializerDatabase_MINValue

var InitializerDatabase_MINPASSWORDValue: int32
var InitializerDatabase_MINPASSWORDSet = false
var InitializerDatabase_MINPASSWORDFailed = false
proc MINPASSWORD*(t: typedesc[InitializerDatabase]): int32 =
    if not InitializerDatabase_MINPASSWORDSet:
        InitializerDatabase_MINPASSWORDSet = true
        try:
            InitializerDatabase_MINPASSWORDValue = 0
        except JException:
            InitializerDatabase_MINPASSWORDFailed = true
            raise
    elif InitializerDatabase_MINPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InitializerDatabase")
    InitializerDatabase_MINPASSWORDValue

import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/installer/InitializerData as InitializerDataModule
export InitializerDataModule


# Java field initializers run after the base initializer
proc initFieldsInitializerDatabase(this: InitializerDatabase) =
    this.logUtil = LogUtil.getInstance()
    this.adminDbUserName = ""
    this.adminDbPassword = ""
    this.adminJdbcDriver = ""
    this.adminSchema = ""
    this.adminServer = ""
    this.adminPort = ""
    
    discard

proc initInitializerDatabase*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, map: Map) =
        this.initFieldsInitializerDatabase()
        let stringBuffer: StringMaker = newStringMaker()
        let hashMap: HashMap = StdUtil.getInstance().createHashMap()
        let keys: Set = map.keySet()
        let keyArray: JArray[JObject] = keys.toArray()
        let size: int32 = keyArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                let key: string = jCastString(keyArray[index])
                let values: JArray[string] = jObjectsToStrings(map.get(key))
                hashMap.put(jNewString(key), jNewString(values[0]))
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("key: ")
                stringBuffer.append(key)
                stringBuffer.append(" Value: ")
                stringBuffer.append(values[0])
                this.logUtil.putF(stringBuffer.toString(), this, "getFormData()")
        this.getFormData(abeClientInformation, hashMap)

proc newInitializerDatabase*(abeClientInformation: AbeClientInformationInterface, map: Map): InitializerDatabase =
    result = jnewNamed(InitializerDatabase(), "org.allbinary.business.installer.InitializerDatabase")
    initInitializerDatabase(result, abeClientInformation, map)

proc initInitializerDatabase*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, initHashMap: HashMap) =
        this.initFieldsInitializerDatabase()
        this.getFormData(abeClientInformation, initHashMap)

proc newInitializerDatabase*(abeClientInformation: AbeClientInformationInterface, initHashMap: HashMap): InitializerDatabase =
    result = jnewNamed(InitializerDatabase(), "org.allbinary.business.installer.InitializerDatabase")
    initInitializerDatabase(result, abeClientInformation, initHashMap)

method getFormData*(this: InitializerDatabase, abeClientInformation: AbeClientInformationInterface, hashMap: HashMap) {.base.} =
        try:
            var initializerData: InitializerData = InitializerData.getInstance()
            this.setAdminDbUserName(jCastString(hashMap.get(initializerData.DBUSER)))
            this.setAdminDbPassword(jCastString(hashMap.get(initializerData.DBPASSWORD)))
            this.setAdminJdbcDriver(jCastString(hashMap.get(initializerData.ADMINJDBCDRIVER)))
            this.setAdminSchema(jCastString(hashMap.get(initializerData.ADMINSCHEMA)))
            this.setAdminServer(jCastString(hashMap.get(initializerData.ADMINSERVER)))
            this.setAdminPort(jCastString(hashMap.get(initializerData.ADMINPORT)))
            var dbConnectionInfo: DbConnectionInfo = newDbConnectionInfo()
            var adminDbName: string = StringUtil.getInstance().EMPTY_STRING
            dbConnectionInfo.setJdbcDriver(this.getAdminJdbcDriver())
            dbConnectionInfo.setName(adminDbName)
            dbConnectionInfo.setUserName(this.getAdminDbUserName())
            dbConnectionInfo.setPassword(this.getAdminDbPassword())
            dbConnectionInfo.setSchema(this.getAdminSchema())
            dbConnectionInfo.setServer(this.getAdminServer())
            dbConnectionInfo.setPort(this.getAdminPort())
            this.initDb = newDynamicInitDb(abeClientInformation, DatabaseConnectionInfoInterface(JObject(dbConnectionInfo)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to get form data", this, "getFormData()", e)

method isJdbcDriverValid*(this: InitializerDatabase, jdbcDriverClassPathString: string): bool {.base, discardable.} =
        try:
            jClassForName(jdbcDriverClassPathString).newInstance()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.IS_VALID, e)
            return false

method isValid*(this: InitializerDatabase): bool {.base, discardable.} =
        var isValid: bool = true
        if (not this.isJdbcDriverValid(this.adminJdbcDriver)):
            isValid = false
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)):
            isValid = false
        return isValid

method getJdbcDriverValidationInfo*(this: InitializerDatabase, jdbcDriver: string): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("The JDBC driver (")
        stringBuffer.append(jdbcDriver)
        stringBuffer.append(") you have provided is not valid.<br/>")
        return stringBuffer.toString()

method getInvalidInfo*(this: InitializerDatabase): string {.base, discardable.} =
        var isValid: bool = true
        var isJdbcDriversValid: bool = true
        var stringBuffer: StringMaker = newStringMaker()
        if (not this.isJdbcDriverValid(this.adminJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.getAdminJdbcDriver()))
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.adminDbUserName, InitializerDatabase.MIN, InitializerDatabase.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Admin username should be < ") & jstr(InitializerDatabase.MAX)) & jstr(" and > ")) & jstr(InitializerDatabase.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.adminDbPassword, InitializerDatabase.MINPASSWORD, InitializerDatabase.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Admin password should be < ") & jstr(InitializerDatabase.MAX)) & jstr(" and > ")) & jstr(InitializerDatabase.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not isJdbcDriversValid):
            stringBuffer.append(InitializerData.getInstance().getJdbcDriverSolutionInfo())
        return stringBuffer.toString()

method createUsers*(this: InitializerDatabase): bool {.base, discardable.} =
        try:
            this.initDb.addUsers()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to Create Users", this, "createUsers()", e)
            return false

method createDatabases*(this: InitializerDatabase): bool {.base, discardable.} =
        try:
            this.initDb.addDatabases()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to Create Databases", this, "createDatabases()", e)
            return false

method createTables*(this: InitializerDatabase): bool {.base, discardable.} =
        try:
            this.initDb.addTables()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to Create Tables", this, "createTables()", e)
            return false

method getAdminDbUserName*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminDbUserName

method setAdminDbUserName*(this: InitializerDatabase, adminDbUserName: string) {.base.} =
        this.adminDbUserName = adminDbUserName

method getAdminDbPassword*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminDbPassword

method setAdminDbPassword*(this: InitializerDatabase, adminDbPassword: string) {.base.} =
        this.adminDbPassword = adminDbPassword

method getAdminJdbcDriver*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminJdbcDriver

method setAdminJdbcDriver*(this: InitializerDatabase, adminJdbcDriver: string) {.base.} =
        this.adminJdbcDriver = adminJdbcDriver

method getAdminSchema*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminSchema

method setAdminSchema*(this: InitializerDatabase, adminSchema: string) {.base.} =
        this.adminSchema = adminSchema

method getAdminServer*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminServer

method setAdminServer*(this: InitializerDatabase, adminServer: string) {.base.} =
        this.adminServer = adminServer

method getAdminPort*(this: InitializerDatabase): string {.base, discardable.} =
        return this.adminPort

method setAdminPort*(this: InitializerDatabase, adminPort: string) {.base.} =
        this.adminPort = adminPort

