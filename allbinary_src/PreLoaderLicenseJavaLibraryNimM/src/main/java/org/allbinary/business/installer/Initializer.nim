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

type
    Initializer* = ref object of JObject
        logUtil*: LogUtil
        userJdbcDriver*: string
        userName*: string
        userUserName*: string
        userPassword*: string
        userSchema*: string
        userServer*: string
        userPort*: string
        historyJdbcDriver*: string
        historyName*: string
        historyUserName*: string
        historyPassword*: string
        historySchema*: string
        historyServer*: string
        historyPort*: string
        logJdbcDriver*: string
        logName*: string
        logUserName*: string
        logPassword*: string
        logSchema*: string
        logServer*: string
        logPort*: string
        inventoryJdbcDriver*: string
        inventoryName*: string
        inventoryUserName*: string
        inventoryPassword*: string
        inventorySchema*: string
        inventoryServer*: string
        inventoryPort*: string
        staticPagesJdbcDriver*: string
        staticPagesName*: string
        staticPagesUserName*: string
        staticPagesPassword*: string
        staticPagesSchema*: string
        staticPagesServer*: string
        staticPagesPort*: string

proc newInitializer*(map: Map): Initializer
proc newInitializer*(initHashMap: HashMap): Initializer
proc initInitializer*(this: Initializer, map: Map)
proc initInitializer*(this: Initializer, initHashMap: HashMap)
method getFormData*(this: Initializer, hashMap: HashMap) {.base.}
method isJdbcDriverValid*(this: Initializer, jdbcDriverClassPathString: string): bool {.base, discardable.}
method isValid*(this: Initializer): bool {.base, discardable.}
method getJdbcDriverValidationInfo*(this: Initializer, jdbcDriver: string): string {.base, discardable.}
method getJdbcDriverSolutionInfo*(this: Initializer): string {.base, discardable.}
method getInvalidInfo*(this: Initializer): string {.base, discardable.}
method set*(this: Initializer) {.base.}

var Initializer_MAXDBValue: int32
var Initializer_MAXDBSet = false
var Initializer_MAXDBFailed = false
proc MAXDB*(t: typedesc[Initializer]): int32 =
    if not Initializer_MAXDBSet:
        Initializer_MAXDBSet = true
        try:
            Initializer_MAXDBValue = 30
        except JException:
            Initializer_MAXDBFailed = true
            raise
    elif Initializer_MAXDBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Initializer")
    Initializer_MAXDBValue

var Initializer_MAXValue: int32
var Initializer_MAXSet = false
var Initializer_MAXFailed = false
proc MAX*(t: typedesc[Initializer]): int32 =
    if not Initializer_MAXSet:
        Initializer_MAXSet = true
        try:
            Initializer_MAXValue = 16
        except JException:
            Initializer_MAXFailed = true
            raise
    elif Initializer_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Initializer")
    Initializer_MAXValue

var Initializer_MINValue: int32
var Initializer_MINSet = false
var Initializer_MINFailed = false
proc MIN*(t: typedesc[Initializer]): int32 =
    if not Initializer_MINSet:
        Initializer_MINSet = true
        try:
            Initializer_MINValue = 4
        except JException:
            Initializer_MINFailed = true
            raise
    elif Initializer_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Initializer")
    Initializer_MINValue

var Initializer_MINPASSWORDValue: int32
var Initializer_MINPASSWORDSet = false
var Initializer_MINPASSWORDFailed = false
proc MINPASSWORD*(t: typedesc[Initializer]): int32 =
    if not Initializer_MINPASSWORDSet:
        Initializer_MINPASSWORDSet = true
        try:
            Initializer_MINPASSWORDValue = 0
        except JException:
            Initializer_MINPASSWORDFailed = true
            raise
    elif Initializer_MINPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Initializer")
    Initializer_MINPASSWORDValue

import org/allbinary/business/init/db/HistoryDbInitInfo as HistoryDbInitInfoModule
export HistoryDbInitInfoModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/init/db/LogDbInitInfo as LogDbInitInfoModule
export LogDbInitInfoModule
import org/allbinary/business/init/db/StaticPagesDbInitInfo as StaticPagesDbInitInfoModule
export StaticPagesDbInitInfoModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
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
proc initFieldsInitializer(this: Initializer) =
    this.logUtil = LogUtil.getInstance()
    this.userJdbcDriver = ""
    this.userName = ""
    this.userUserName = ""
    this.userPassword = ""
    this.userSchema = ""
    this.userServer = ""
    this.userPort = ""
    this.historyJdbcDriver = ""
    this.historyName = ""
    this.historyUserName = ""
    this.historyPassword = ""
    this.historySchema = ""
    this.historyServer = ""
    this.historyPort = ""
    this.logJdbcDriver = ""
    this.logName = ""
    this.logUserName = ""
    this.logPassword = ""
    this.logSchema = ""
    this.logServer = ""
    this.logPort = ""
    this.inventoryJdbcDriver = ""
    this.inventoryName = ""
    this.inventoryUserName = ""
    this.inventoryPassword = ""
    this.inventorySchema = ""
    this.inventoryServer = ""
    this.inventoryPort = ""
    this.staticPagesJdbcDriver = ""
    this.staticPagesName = ""
    this.staticPagesUserName = ""
    this.staticPagesPassword = ""
    this.staticPagesSchema = ""
    this.staticPagesServer = ""
    this.staticPagesPort = ""
    discard

proc initInitializer*(this: Initializer, map: Map) =
        this.initFieldsInitializer()
        let stringBuffer: StringMaker = newStringMaker()
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        var keys: Set = map.keySet()
        let keyArray: JArray[JObject] = keys.toArray()
        let size: int32 = keyArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var key: string = jCastString(keyArray[index])
                var values: JArray[string] = jObjectsToStrings(map.get(key))
                hashMap.put(jNewString(key), jNewString(values[0]))
                stringBuffer.delete(0, stringBuffer.length())
                stringBuffer.append("key: ")
                stringBuffer.append(key)
                stringBuffer.append(" Value: ")
                stringBuffer.append(values[0])
                this.logUtil.putF(stringBuffer.toString(), this, "getFormData()")
        this.getFormData(hashMap)

proc newInitializer*(map: Map): Initializer =
    result = jnewNamed(Initializer(), "org.allbinary.business.installer.Initializer")
    initInitializer(result, map)

proc initInitializer*(this: Initializer, initHashMap: HashMap) =
        this.initFieldsInitializer()
        this.getFormData(initHashMap)

proc newInitializer*(initHashMap: HashMap): Initializer =
    result = jnewNamed(Initializer(), "org.allbinary.business.installer.Initializer")
    initInitializer(result, initHashMap)

method getFormData*(this: Initializer, hashMap: HashMap) {.base.} =
        try:
            var initializerData: InitializerData = InitializerData.getInstance()
            this.userJdbcDriver = jCastString(hashMap.get(initializerData.CUSTOMERJDBCDRIVER))
            this.userName = jCastString(hashMap.get(initializerData.CUSTOMERNAME))
            this.userUserName = jCastString(hashMap.get(initializerData.CUSTOMERUSERNAME))
            this.userPassword = jCastString(hashMap.get(initializerData.CUSTOMERPASSWORD))
            this.userSchema = jCastString(hashMap.get(initializerData.CUSTOMERSCHEMA))
            this.userServer = jCastString(hashMap.get(initializerData.CUSTOMERSERVER))
            this.userPort = jCastString(hashMap.get(initializerData.CUSTOMERPORT))
            this.historyJdbcDriver = jCastString(hashMap.get(initializerData.HISTORYJDBCDRIVER))
            this.historyName = jCastString(hashMap.get(initializerData.HISTORYNAME))
            this.historyUserName = jCastString(hashMap.get(initializerData.HISTORYUSERNAME))
            this.historyPassword = jCastString(hashMap.get(initializerData.HISTORYPASSWORD))
            this.historySchema = jCastString(hashMap.get(initializerData.HISTORYSCHEMA))
            this.historyServer = jCastString(hashMap.get(initializerData.HISTORYSERVER))
            this.historyPort = jCastString(hashMap.get(initializerData.HISTORYPORT))
            this.logJdbcDriver = jCastString(hashMap.get(initializerData.LOGJDBCDRIVER))
            this.logName = jCastString(hashMap.get(initializerData.LOGNAME))
            this.logUserName = jCastString(hashMap.get(initializerData.LOGUSERNAME))
            this.logPassword = jCastString(hashMap.get(initializerData.LOGPASSWORD))
            this.logSchema = jCastString(hashMap.get(initializerData.LOGSCHEMA))
            this.logServer = jCastString(hashMap.get(initializerData.LOGSERVER))
            this.logPort = jCastString(hashMap.get(initializerData.LOGPORT))
            this.inventoryJdbcDriver = jCastString(hashMap.get(initializerData.INVENTORYJDBCDRIVER))
            this.inventoryName = jCastString(hashMap.get(initializerData.INVENTORYNAME))
            this.inventoryUserName = jCastString(hashMap.get(initializerData.INVENTORYUSERNAME))
            this.inventoryPassword = jCastString(hashMap.get(initializerData.INVENTORYPASSWORD))
            this.inventorySchema = jCastString(hashMap.get(initializerData.INVENTORYSCHEMA))
            this.inventoryServer = jCastString(hashMap.get(initializerData.INVENTORYSERVER))
            this.inventoryPort = jCastString(hashMap.get(initializerData.INVENTORYPORT))
            this.staticPagesJdbcDriver = jCastString(hashMap.get(initializerData.STATICPAGESJDBCDRIVER))
            this.staticPagesName = jCastString(hashMap.get(initializerData.STATICPAGESNAME))
            this.staticPagesUserName = jCastString(hashMap.get(initializerData.STATICPAGESUSERNAME))
            this.staticPagesPassword = jCastString(hashMap.get(initializerData.STATICPAGESPASSWORD))
            this.staticPagesSchema = jCastString(hashMap.get(initializerData.STATICPAGESSCHEMA))
            this.staticPagesServer = jCastString(hashMap.get(initializerData.STATICPAGESSERVER))
            this.staticPagesPort = jCastString(hashMap.get(initializerData.STATICPAGESPORT))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put("Unable to get form data", this, "getFormData()", e)

method isJdbcDriverValid*(this: Initializer, jdbcDriverClassPathString: string): bool {.base, discardable.} =
        try:
            jClassForName(jdbcDriverClassPathString).newInstance()
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.IS_VALID, e)
            return false

method isValid*(this: Initializer): bool {.base, discardable.} =
        var isValid: bool = true
        if (not this.isJdbcDriverValid(this.userJdbcDriver)):
            isValid = false
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.userName, Initializer.MIN, Initializer.MAXDB)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.userUserName, Initializer.MIN, Initializer.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.userPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            isValid = false
        if (not this.isJdbcDriverValid(this.historyJdbcDriver)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.historyName, Initializer.MIN, Initializer.MAXDB)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.historyUserName, Initializer.MIN, Initializer.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            isValid = false
        if (not this.isJdbcDriverValid(this.logJdbcDriver)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.logName, Initializer.MIN, Initializer.MAXDB)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.logUserName, Initializer.MIN, Initializer.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.logPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            isValid = false
        if (not this.isJdbcDriverValid(this.inventoryJdbcDriver)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.inventoryName, Initializer.MIN, Initializer.MAXDB)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer.MIN, Initializer.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            isValid = false
        if (not this.isJdbcDriverValid(this.staticPagesJdbcDriver)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.staticPagesName, Initializer.MIN, Initializer.MAXDB)):
            isValid = false
        if (not stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer.MIN, Initializer.MAX)):
            isValid = false
        if (not stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            isValid = false
        return isValid

method getJdbcDriverValidationInfo*(this: Initializer, jdbcDriver: string): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("The JDBC driver (")
        stringBuffer.append(jdbcDriver)
        stringBuffer.append(") you have provided is not valid.<br/>")
        return stringBuffer.toString()

method getJdbcDriverSolutionInfo*(this: Initializer): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>")
        stringBuffer.append("1. A JDBC driver you specified is not in your classpath.<br/>")
        stringBuffer.append("Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>")
        stringBuffer.append("Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>")
        stringBuffer.append("Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>")
        stringBuffer.append("2. The JDBC driver you specified does not exit.<br/>")
        stringBuffer.append("Solution: Get a JDBC driver. <br/>")
        stringBuffer.append("3. The JDBC driver you specified is not valid.<br/>")
        stringBuffer.append("Solution: Use a valid JDBC driver.<p/>")
        return stringBuffer.toString()

method getInvalidInfo*(this: Initializer): string {.base, discardable.} =
        var isJdbcDriversValid: bool = true
        var stringBuffer: StringMaker = newStringMaker()
        if (not this.isJdbcDriverValid(this.userJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.userJdbcDriver))
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if (not stringValidationUtil.isValidRequired(this.userName, Initializer.MIN, Initializer.MAXDB)):
            stringBuffer.append(jstr(jstr(jstr(jstr("User db name should be < ") & jstr(Initializer.MAXDB)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidRequired(this.userUserName, Initializer.MIN, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("User db username should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.userPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("User DB password should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not this.isJdbcDriverValid(this.historyJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.historyJdbcDriver))
        if (not stringValidationUtil.isValidRequired(this.historyName, Initializer.MIN, Initializer.MAXDB)):
            stringBuffer.append(jstr(jstr(jstr(jstr("History db should be < ") & jstr(Initializer.MAXDB)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidRequired(this.historyUserName, Initializer.MIN, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("History db username should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.historyPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("History db password should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not this.isJdbcDriverValid(this.logJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.logJdbcDriver))
        if (not stringValidationUtil.isValidRequired(this.logName, Initializer.MIN, Initializer.MAXDB)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Log db should be < ") & jstr(Initializer.MAXDB)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidRequired(this.logUserName, Initializer.MIN, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Log db username should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.logPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Log db password should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not this.isJdbcDriverValid(this.inventoryJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.inventoryJdbcDriver))
        if (not stringValidationUtil.isValidRequired(this.inventoryName, Initializer.MIN, Initializer.MAXDB)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Inventory db should be < ") & jstr(Initializer.MAXDB)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidRequired(this.inventoryUserName, Initializer.MIN, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Inventory db username should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.inventoryPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Inventory DB password should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not this.isJdbcDriverValid(this.staticPagesJdbcDriver)):
            isJdbcDriversValid = false
            stringBuffer.append(this.getJdbcDriverValidationInfo(this.staticPagesJdbcDriver))
        if (not stringValidationUtil.isValidRequired(this.staticPagesName, Initializer.MIN, Initializer.MAXDB)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Static Pages db should be < ") & jstr(Initializer.MAXDB)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidRequired(this.staticPagesUserName, Initializer.MIN, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Static Pages db username should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MIN)) & jstr(" characters in length.<br />"))
        if (not stringValidationUtil.isValidNotRequired(this.staticPagesPassword, Initializer.MINPASSWORD, Initializer.MAX)):
            stringBuffer.append(jstr(jstr(jstr(jstr("Static Pages DB password should be < ") & jstr(Initializer.MAX)) & jstr(" and > ")) & jstr(Initializer.MINPASSWORD)) & jstr(" characters in length.<br />"))
        if (not isJdbcDriversValid):
            stringBuffer.append(this.getJdbcDriverSolutionInfo())
        return stringBuffer.toString()

method set*(this: Initializer) {.base.} =
        this.logUtil.putF("Creating DB connection files", this, "set()")
        var userDbInitInfo: UserDbInitInfo = newUserDbInitInfo(false)
        userDbInitInfo.setJdbcDriver(this.userJdbcDriver)
        userDbInitInfo.setName(this.userName)
        userDbInitInfo.setUserName(this.userUserName)
        userDbInitInfo.setPassword(this.userPassword)
        userDbInitInfo.setSchema(this.userSchema)
        userDbInitInfo.setServer(this.userServer)
        userDbInitInfo.setPort(this.userPort)
        userDbInitInfo.setHasRead(true)
        userDbInitInfo.write()
        var historyDbInitInfo: HistoryDbInitInfo = newHistoryDbInitInfo(false)
        historyDbInitInfo.setJdbcDriver(this.historyJdbcDriver)
        historyDbInitInfo.setName(this.historyName)
        historyDbInitInfo.setUserName(this.historyUserName)
        historyDbInitInfo.setPassword(this.historyPassword)
        historyDbInitInfo.setSchema(this.historySchema)
        historyDbInitInfo.setServer(this.historyServer)
        historyDbInitInfo.setPort(this.historyPort)
        historyDbInitInfo.setHasRead(true)
        historyDbInitInfo.write()
        var logDbInitInfo: LogDbInitInfo = newLogDbInitInfo(false)
        logDbInitInfo.setJdbcDriver(this.logJdbcDriver)
        logDbInitInfo.setName(this.logName)
        logDbInitInfo.setUserName(this.logUserName)
        logDbInitInfo.setPassword(this.logPassword)
        logDbInitInfo.setSchema(this.logSchema)
        logDbInitInfo.setServer(this.logServer)
        logDbInitInfo.setPort(this.logPort)
        logDbInitInfo.setHasRead(true)
        logDbInitInfo.write()
        var staticPagesDbInitInfo: StaticPagesDbInitInfo = newStaticPagesDbInitInfo(false)
        staticPagesDbInitInfo.setJdbcDriver(this.staticPagesJdbcDriver)
        staticPagesDbInitInfo.setName(this.staticPagesName)
        staticPagesDbInitInfo.setUserName(this.staticPagesUserName)
        staticPagesDbInitInfo.setPassword(this.staticPagesPassword)
        staticPagesDbInitInfo.setSchema(this.staticPagesSchema)
        staticPagesDbInitInfo.setServer(this.staticPagesServer)
        staticPagesDbInitInfo.setPort(this.staticPagesPort)
        staticPagesDbInitInfo.setHasRead(true)
        staticPagesDbInitInfo.write()
        var inventoryDbInitInfo: InventoryDbInitInfo = newInventoryDbInitInfo(false)
        inventoryDbInitInfo.setJdbcDriver(this.inventoryJdbcDriver)
        inventoryDbInitInfo.setName(this.inventoryName)
        inventoryDbInitInfo.setUserName(this.inventoryUserName)
        inventoryDbInitInfo.setPassword(this.inventoryPassword)
        inventoryDbInitInfo.setSchema(this.inventorySchema)
        inventoryDbInitInfo.setServer(this.inventoryServer)
        inventoryDbInitInfo.setPort(this.inventoryPort)
        inventoryDbInitInfo.setHasRead(true)
        inventoryDbInitInfo.write()
        this.logUtil.putF("Created DB connection files", this, "set()")

