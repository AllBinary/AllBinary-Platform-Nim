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
# package org.allbinary.logic.communication.sql

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import java/lang/ClassLoader as ClassLoaderModule
export ClassLoaderModule
import java/sql/Connection as ConnectionModule
export ConnectionModule
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import java/sql/SQLException as SQLExceptionModule
export SQLExceptionModule
import java/sql/Statement as StatementModule
export StatementModule
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/connection/pool/SqlConnectionPool as SqlConnectionPoolModule
export SqlConnectionPoolModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/sql/SqlTypeStrings as SqlTypeStringsModule
export SqlTypeStringsModule
import org/allbinary/logic/communication/sql/SqlStrings as SqlStringsModule
export SqlStringsModule

type
    AbSqlBasic* = ref object of JObject
        logUtil*: LogUtil
        sqlConnectionPool*: SqlConnectionPool
        databaseConnectionInfoInterface*: DbConnectionInfo
        connectAttemptCounter*: int32
        conn*: Connection
        stringUtil*: StringUtil
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        stdUtil*: StdUtil
        sqlTypeStrings*: SqlTypeStrings
        sqlStrings*: SqlStrings
        INSERT*: string
        UPDATE*: string
        FAILED_SQL_STATEMENT*: string
        SUCCESS_SQL_STATEMENT*: string
        METHOD_EXECUTED_SQL_STATEMENT*: string
        METHOD_CREATE*: string
        DATABASE_CREATED_LABEL*: string
        DATABASE_CREATION_FAILED_LABEL*: string
        SQL_CONNECTION_FAILED*: string
        SQL_CONNECTION_RETRYING*: string
        SQL_CONNECTION_RETRY*: string
        METHOD_CREATE_CONNECTION*: string
        METHOD_INITIALIZE*: string
        LOAD_JDBC_DRIVER_FAILED_LABEL*: string

proc newAbSqlBasic*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBasic
proc initAbSqlBasic*(this: AbSqlBasic, databaseConnectionInfoInterface: DbConnectionInfo)
method executeSQLStatement*(this: AbSqlBasic, statement: string): ResultSet {.base, discardable.}
method create*(this: AbSqlBasic, databaseName: string): string {.base, discardable.}
method createConnection*(this: AbSqlBasic) {.base.}
method initialize*(this: AbSqlBasic) {.base.}
method getDatabaseConnectionInfoInterface*(this: AbSqlBasic): DatabaseConnectionInfoInterface {.base, discardable.}
method setDatabaseConnectionInfoInterface*(this: AbSqlBasic, databaseConnectionInfoInterface: DbConnectionInfo) {.base.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbSqlBasic(this: AbSqlBasic) =
    this.logUtil = LogUtil.getInstance()
    this.sqlConnectionPool = SqlConnectionPool.getInstance()
    
    
    
    this.stringUtil = StringUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.stdUtil = StdUtil.getInstance()
    this.sqlTypeStrings = SqlTypeStrings.getInstance()
    this.sqlStrings = SqlStrings.getInstance()
    this.INSERT = "insert"
    this.UPDATE = "update"
    this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: "
    this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: "
    this.METHOD_EXECUTED_SQL_STATEMENT = "executedSQLStatement"
    this.METHOD_CREATE = "create"
    this.DATABASE_CREATED_LABEL = "Database Created: "
    this.DATABASE_CREATION_FAILED_LABEL = "Database Creation Failed: "
    this.SQL_CONNECTION_FAILED = "SQL Connection Failed"
    this.SQL_CONNECTION_RETRYING = "SQL Connection Retrying"
    this.SQL_CONNECTION_RETRY = "SQL Connection Retry"
    this.METHOD_CREATE_CONNECTION = "createConnection()"
    this.METHOD_INITIALIZE = "initialize"
    this.LOAD_JDBC_DRIVER_FAILED_LABEL = "Load JDBC Driver Failed: "
    discard

proc initAbSqlBasic*(this: AbSqlBasic, databaseConnectionInfoInterface: DbConnectionInfo) =
        this.initFieldsAbSqlBasic()
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface
        this.connectAttemptCounter = 0
        this.conn = nil

proc newAbSqlBasic*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBasic =
    result = jnewNamed(AbSqlBasic(), "org.allbinary.logic.communication.sql.AbSqlBasic")
    initAbSqlBasic(result, databaseConnectionInfoInterface)

method executeSQLStatement*(this: AbSqlBasic, statement: string): ResultSet {.base, discardable.} =
        try:
            this.initialize()
            var stmt: Statement = this.conn.createStatement()
            stmt.execute(statement)
            var rset: ResultSet = stmt.getResultSet()
            stmt.close()
            var tempConnection: Connection = this.conn
            this.conn = nil
            this.sqlConnectionPool.add(this.getDatabaseConnectionInfoInterface().getUrl(), tempConnection)
            return rset
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "SQLException"):
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                    this.logUtil.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(statement), this, this.METHOD_EXECUTED_SQL_STATEMENT, e)
                this.conn.close()
                this.conn = nil
                raise e
            else:
                raise jcaught

method create*(this: AbSqlBasic, databaseName: string): string {.base, discardable.} =
        try:
            this.executeSQLStatement(jstr(this.sqlStrings.CREATE_DATABASE) & jstr(databaseName))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtil.putF(jstr(this.DATABASE_CREATED_LABEL) & jstr(databaseName), this, this.METHOD_CREATE)
            return jstr(databaseName) & jstr(this.sqlStrings.CREATE_RETURN)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put(jstr(this.DATABASE_CREATION_FAILED_LABEL) & jstr(databaseName), this, this.METHOD_CREATE, e)
            return jstr(this.DATABASE_CREATION_FAILED_LABEL) & jstr(databaseName)

method createConnection*(this: AbSqlBasic) {.base.} =
        try:
            this.conn = this.sqlConnectionPool.get(this.getDatabaseConnectionInfoInterface().getUrl())
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "SQLException"):
                let se = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                    this.logUtil.put(this.SQL_CONNECTION_RETRYING, this, this.METHOD_CREATE_CONNECTION, se)
                try:
                    JThread.currentThread().sleep(2000)
                    if this.connectAttemptCounter < 10:
                        this.connectAttemptCounter = this.connectAttemptCounter +% 1
                        this.initialize()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                        this.logUtil.put(jstr(this.SQL_CONNECTION_RETRY) & jstr(se.getMessage()), this, this.METHOD_CREATE_CONNECTION, e)
            else:
                raise jcaught

method initialize*(this: AbSqlBasic) {.base.} =
        try:
            block:
                try:
                    var loader: ClassLoader = JThread.currentThread().getContextClassLoader()
                    var jdbcDriverClass: string = loader.loadClass(this.getDatabaseConnectionInfoInterface().getJdbcDriver())
                    jdbcDriverClass.newInstance()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                        this.logUtil.put(jstr(this.LOAD_JDBC_DRIVER_FAILED_LABEL) & jstr(this.getDatabaseConnectionInfoInterface().getJdbcDriver()), this, this.METHOD_INITIALIZE, e)
            this.createConnection()
        except CatchableError as jcaught:
            let se = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtil.put(this.SQL_CONNECTION_FAILED, this, this.METHOD_INITIALIZE, se)

method getDatabaseConnectionInfoInterface*(this: AbSqlBasic): DatabaseConnectionInfoInterface {.base, discardable.} =
        return this.databaseConnectionInfoInterface

method setDatabaseConnectionInfoInterface*(this: AbSqlBasic, databaseConnectionInfoInterface: DbConnectionInfo) {.base.} =
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface

