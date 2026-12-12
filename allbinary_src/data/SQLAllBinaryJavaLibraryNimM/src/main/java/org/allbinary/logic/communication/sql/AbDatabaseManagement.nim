#[
  
  To change this license header, choose License Headers in Project Properties. 
  To change this template file, choose Tools | Templates 
  and open the template in the editor.  
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/net/InetAddress as InetAddressModule
export InetAddressModule
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule

type
    AbDatabaseManagement* = ref object of AbSqlBean
        logUtilOfAbDatabaseManagement*: LogUtil
        commonStringsOfAbDatabaseManagement*: CommonStrings
        sqlCommandLog*: StringMaker
        GRANT_ALL*: string
        DOT_STAR*: string
        TO*: string
        AT_LOCALHOST*: string
        IDENTIFIED_BY*: string
        WITH_GRANT_OPTION*: string
        FAILED*: string
        GET_HOST_NAME*: string
        METHOD_ADD_USER*: string
        METHOD_ADD_USERS*: string
        METHOD_ADD_DB*: string
        METHOD_ADD_DATABASES*: string
        METHOD_ADD_TABLES*: string
        UNABLE_TO_CREATE_USER*: string
        UNABLE_TO_CREATE_DATABASE*: string
        UNABLE_TO_CREATE_TABLES*: string
        ADD_TABLES_RESULTS_LABEL*: string

proc newAbDatabaseManagement*(databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): AbDatabaseManagement
proc newAbDatabaseManagement*(connectionInfo: DbConnectionInfo): AbDatabaseManagement
proc initAbDatabaseManagement*(this: AbDatabaseManagement, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface)
proc initAbDatabaseManagement*(this: AbDatabaseManagement, connectionInfo: DbConnectionInfo)
method getHostName*(this: AbDatabaseManagement): string {.base, discardable.}
method addDbUser*(this: AbDatabaseManagement, hostName: string, db: string, userName: string, password: string): bool {.base, discardable.}
method addDbUser*(this: AbDatabaseManagement, db: string, userName: string, password: string): bool {.base, discardable.}
method addDb*(this: AbDatabaseManagement, db: string): bool {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsAbDatabaseManagement(this: AbDatabaseManagement) =
    this.logUtilOfAbDatabaseManagement = LogUtil.getInstance()
    this.commonStringsOfAbDatabaseManagement = CommonStrings.getInstance()
    this.sqlCommandLog = newStringMaker()
    this.GRANT_ALL = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "
    this.DOT_STAR = ".*"
    this.TO = " TO "
    this.AT_LOCALHOST = "@localhost"
    this.IDENTIFIED_BY = " IDENTIFIED BY '"
    this.WITH_GRANT_OPTION = "' WITH GRANT OPTION"
    this.FAILED = "Failed"
    this.GET_HOST_NAME = "getHostName()"
    this.METHOD_ADD_USER = "addUser()"
    this.METHOD_ADD_USERS = "addUsers()"
    this.METHOD_ADD_DB = "addDb()"
    this.METHOD_ADD_DATABASES = "addDatabases()"
    this.METHOD_ADD_TABLES = "addTables()"
    this.UNABLE_TO_CREATE_USER = "Unable to Create User: "
    this.UNABLE_TO_CREATE_DATABASE = "Unable to Create Database: "
    this.UNABLE_TO_CREATE_TABLES = "Unable to Create Tables"
    this.ADD_TABLES_RESULTS_LABEL = "Add Table Results: "
    discard

proc initAbDatabaseManagement*(this: AbDatabaseManagement, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface) =
        initAbSqlBean(this, DbConnectionInfo(JObject(databaseConnectionInfoInterface)))
        this.initFieldsAbDatabaseManagement()

proc newAbDatabaseManagement*(databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): AbDatabaseManagement =
    result = jnewNamed(AbDatabaseManagement(), "org.allbinary.logic.communication.sql.AbDatabaseManagement")
    initAbDatabaseManagement(result, databaseConnectionInfoInterface)

proc initAbDatabaseManagement*(this: AbDatabaseManagement, connectionInfo: DbConnectionInfo) =
        initAbSqlBean(this, connectionInfo)
        this.initFieldsAbDatabaseManagement()

proc newAbDatabaseManagement*(connectionInfo: DbConnectionInfo): AbDatabaseManagement =
    result = jnewNamed(AbDatabaseManagement(), "org.allbinary.logic.communication.sql.AbDatabaseManagement")
    initAbDatabaseManagement(result, connectionInfo)

method getHostName*(this: AbDatabaseManagement): string {.base, discardable.} =
        try:
            var `addr`: InetAddress = InetAddress.getLocalHost()
            return `addr`.getHostName()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfAbDatabaseManagement.put(this.FAILED, this, this.GET_HOST_NAME, e)
            return ""

method addDbUser*(this: AbDatabaseManagement, hostName: string, db: string, userName: string, password: string): bool {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.GRANT_ALL)
        stringBuffer.append(db)
        stringBuffer.append(this.DOT_STAR)
        stringBuffer.append(this.TO)
        stringBuffer.append(userName)
        stringBuffer.append(hostName)
        stringBuffer.append(this.IDENTIFIED_BY)
        stringBuffer.append(password)
        stringBuffer.append(this.WITH_GRANT_OPTION)
        var sqlStatement: string = stringBuffer.toString()
        this.sqlCommandLog.append(sqlStatement)
        this.sqlCommandLog.append(this.commonSeps.NEW_LINE)
        jSuperStatement(procCall(AbSqlBean(this).executeSQLStatement(sqlStatement)))
        return true

method addDbUser*(this: AbDatabaseManagement, db: string, userName: string, password: string): bool {.base, discardable.} =
        try:
            this.addDbUser(this.AT_LOCALHOST, db, userName, password)
            var hostName: string = this.getHostName()
            if (not jIsNil(hostName)):
                this.addDbUser(hostName, db, userName, password)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfAbDatabaseManagement.put(jstr(this.UNABLE_TO_CREATE_USER) & jstr(userName), this, this.METHOD_ADD_USER, e)
            return false

method addDb*(this: AbDatabaseManagement, db: string): bool {.base, discardable.} =
        try:
            var sqlStatement: string = jstr(this.sqlStrings.CREATE_DATABASE) & jstr(db)
            this.sqlCommandLog.append(sqlStatement)
            this.sqlCommandLog.append(this.commonSeps.NEW_LINE)
            jSuperStatement(procCall(AbSqlBean(this).executeSQLStatement(sqlStatement)))
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfAbDatabaseManagement.put(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(db), this, this.METHOD_ADD_DB, e)
            return false

when declared(newAbDatabaseManagementHook1):
    newAbDatabaseManagementHook1 = proc (databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): AbSqlBean = newAbDatabaseManagement(databaseConnectionInfoInterface)

when declared(newAbDatabaseManagementHook1):
    newAbDatabaseManagementHook1 = proc (connectionInfo: DbConnectionInfo): AbSqlBean = newAbDatabaseManagement(connectionInfo)

