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
import java/lang/ClassLoader as ClassLoaderModule
import java/sql/Connection as ConnectionModule
export ConnectionModule
import java/sql/DriverManager as DriverManagerModule
export DriverManagerModule
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import java/sql/ResultSetMetaData as ResultSetMetaDataModule
export ResultSetMetaDataModule
import java/sql/SQLException as SQLExceptionModule
export SQLExceptionModule
import java/sql/Statement as StatementModule
export StatementModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/sql/SqlStrings as SqlStringsModule
export SqlStringsModule
import org/allbinary/logic/communication/sql/SqlTypeStrings as SqlTypeStringsModule
export SqlTypeStringsModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    InitSql* = ref object of JObject
        stringUtil*: StringUtil
        commonSeps*: CommonSeps
        sqlTypeStrings*: SqlTypeStrings
        sqlStrings*: SqlStrings
        stdUtil*: StdUtil
        INSERT*: string
        UPDATE*: string
        databaseConnectionInfoInterface*: DbConnectionInfo
        userid*: string
        password*: string
        tableName*: string
        conn*: Connection
        useridAndPassword*: bool
        SUCCESS_SQL_STATEMENT*: string
        FAILED_SQL_STATEMENT*: string
        INIT_SQL*: string
        commonStrings*: CommonStrings
        EQUAL_QUOTE*: string
        METHOD_GET_ROW*: string
        METHOD_UPDATE_WHERE*: string
        ROW_VALUE_LABEL*: string
        NO_RESULTS_IN_RESULT_SET*: string
        INSERT_END*: string

proc newInitSql*(databaseConnectionInfoInterface: DbConnectionInfo): InitSql
proc initInitSql*(this: InitSql, databaseConnectionInfoInterface: DbConnectionInfo)
method setTable*(this: InitSql, tableName: string) {.base.}
method setDatabaseConnectionInfoInterface*(this: InitSql, databaseConnectionInfoInterface: DbConnectionInfo) {.base.}
method createTable*(this: InitSql, tableData: string): bool {.base, discardable.}
method dropTable*(this: InitSql): bool {.base, discardable.}
method getRow*(this: InitSql, keysAndValues: HashMap): HashMap {.base, discardable.}
method updateWhere*(this: InitSql, key: string, value: string, updatedKeyValuePairs: HashMap) {.base.}
method insert*(this: InitSql, values: BasicArrayList) {.base.}
method getValue*(this: InitSql, value: string): string {.base, discardable.}
method executeSQLStatement*(this: InitSql, statement: string): ResultSet {.base, discardable.}
method createConnection*(this: InitSql) {.base.}
method initialize*(this: InitSql) {.base.}
method getDatabaseConnectionInfoInterface*(this: InitSql): DatabaseConnectionInfoInterface {.base, discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule


# Java field initializers run after the base initializer
proc initFieldsInitSql(this: InitSql) =
    this.stringUtil = StringUtil.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.sqlTypeStrings = SqlTypeStrings.getInstance()
    this.sqlStrings = SqlStrings.getInstance()
    this.stdUtil = StdUtil.getInstance()
    this.INSERT = "insert"
    this.UPDATE = "update"
    
    this.userid = ""
    this.password = ""
    this.tableName = ""
    
    this.useridAndPassword = false
    this.SUCCESS_SQL_STATEMENT = "Success\nSQL Statement: "
    this.FAILED_SQL_STATEMENT = "Failed\nSQL Statement: "
    this.INIT_SQL = "InitSql"
    this.commonStrings = CommonStrings.getInstance()
    this.EQUAL_QUOTE = "=\""
    this.METHOD_GET_ROW = "getRow()"
    this.METHOD_UPDATE_WHERE = "updateWhere()"
    this.ROW_VALUE_LABEL = "Row Value: "
    this.NO_RESULTS_IN_RESULT_SET = "No Results in ResultSet"
    this.INSERT_END = "')"
    discard

proc initInitSql*(this: InitSql, databaseConnectionInfoInterface: DbConnectionInfo) =
        this.initFieldsInitSql()
        this.setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface)

proc newInitSql*(databaseConnectionInfoInterface: DbConnectionInfo): InitSql =
    result = jnewNamed(InitSql(), "org.allbinary.business.init.InitSql")
    initInitSql(result, databaseConnectionInfoInterface)

method setTable*(this: InitSql, tableName: string) {.base.} =
        this.tableName = tableName

method setDatabaseConnectionInfoInterface*(this: InitSql, databaseConnectionInfoInterface: DbConnectionInfo) {.base.} =
        this.databaseConnectionInfoInterface = databaseConnectionInfoInterface

method createTable*(this: InitSql, tableData: string): bool {.base, discardable.} =
        try:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Creating Table: ")
            stringBuffer.append(tableData)
            PreLogUtil.put(stringBuffer.toString(), this.INIT_SQL, "createTable()")
            this.executeSQLStatement(tableData)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "createTable()", e)
            return false

method dropTable*(this: InitSql): bool {.base, discardable.} =
        var sqlStatement: string = jstr(this.sqlStrings.DROP_TABLE) & jstr(this.tableName)
        try:
            this.executeSQLStatement(sqlStatement)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "dropTables()", e)
            return false

method getRow*(this: InitSql, keysAndValues: HashMap): HashMap {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT_ALL_FROM)
        stringBuffer.append(this.tableName)
        stringBuffer.append(this.sqlStrings.WHERE)
        try:
            var jresult: HashMap = nil
            var set: Set = keysAndValues.keySet()
            var keyArray: JArray[JObject] = set.toArray()
            var size: int32 = keyArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var key: string = jCastString(keyArray[i])
                    var value: string = jNewString(jCastString(keysAndValues.get(key)))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(this.getValue(value))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.sqlStrings.AND)
            var sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                PreLogUtil.put(jstr(this.sqlStrings.SQL_STATEMENT_LABEL) & jstr(sqlStatement), this.INIT_SQL, this.METHOD_GET_ROW)
            var rset: ResultSet = this.executeSQLStatement(sqlStatement)
            var resultSetMetaData: ResultSetMetaData = rset.getMetaData()
            while rset.next():
                jresult = this.stdUtil.createHashMap()
                var columnCount: int32 = resultSetMetaData.getColumnCount()
                block:
                    var index: int32 = 1
                    while index <= columnCount:
                        defer: index = index +% 1
                        var columnName: string = resultSetMetaData.getColumnName(index)
                        var field: string = rset.getString(columnName)
                        jresult.put(columnName, field)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    PreLogUtil.put(jstr(this.ROW_VALUE_LABEL) & jstr(jresult.toString()), this.INIT_SQL, this.METHOD_GET_ROW)
                return jresult
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.put(this.NO_RESULTS_IN_RESULT_SET, this.INIT_SQL, this.METHOD_GET_ROW)
            return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this.INIT_SQL, this.METHOD_GET_ROW, e)
            return nil

method updateWhere*(this: InitSql, key: string, value: string, updatedKeyValuePairs: HashMap) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.UPDATE)
        stringBuffer.append(this.tableName)
        stringBuffer.append(this.sqlStrings.SET)
        try:
            var columnArray: JArray[JObject] = updatedKeyValuePairs.keySet().toArray()
            var size: int32 = columnArray.length
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    var columnName: string = columnArray[i].toString()
                    stringBuffer.append(this.commonSeps.SPACE)
                    stringBuffer.append(columnName)
                    stringBuffer.append(this.EQUAL_QUOTE)
                    var columnValue: string = jCastString(updatedKeyValuePairs.get(columnName))
                    if (jIsNil(columnValue)):
                        columnValue = this.stringUtil.EMPTY_STRING
                        discard
                    else:
                        discard
                    stringBuffer.append(this.getValue(columnValue))
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.commonSeps.COMMA)
            stringBuffer.append(this.sqlStrings.WHERE)
            stringBuffer.append(key)
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
            stringBuffer.append(this.getValue(value))
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            var sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                PreLogUtil.put(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this.INIT_SQL, this.METHOD_UPDATE_WHERE)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer), this.INIT_SQL, this.METHOD_UPDATE_WHERE, e)

method insert*(this: InitSql, values: BasicArrayList) {.base.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.INSERT_INTO)
        stringBuffer.append(this.tableName)
        stringBuffer.append(this.sqlStrings.VALUES)
        try:
            let size: int32 = values.size()
            block:
                var i: int32 = 0
                while i < size -% 1:
                    defer: i = i +% 1
                    var value: string = this.getValue(jCastString(values.get(i)))
                    stringBuffer.append(value)
                    stringBuffer.append(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
            let value: string = this.getValue(jCastString(values.get(values.size() -% 1)))
            stringBuffer.append(value)
            stringBuffer.append(this.INSERT_END)
            let sqlStatement: string = stringBuffer.toString()
            this.executeSQLStatement(sqlStatement)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                PreLogUtil.put(jstr(this.SUCCESS_SQL_STATEMENT) & jstr(sqlStatement), this.INIT_SQL, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(jstr(this.FAILED_SQL_STATEMENT) & jstr(stringBuffer.toString()), this.INIT_SQL, this.INSERT, e)

method getValue*(this: InitSql, value: string): string {.base, discardable.} =
        if StringValidationUtil.getInstance().isEmpty(value):
            return this.stringUtil.EMPTY_STRING
        else:
            return value

method executeSQLStatement*(this: InitSql, statement: string): ResultSet {.base, discardable.} =
        try:
            if (jIsNil(this.conn)):
                this.initialize()
            var stmt: Statement = this.conn.createStatement()
            stmt.execute(statement)
            var rset: ResultSet = stmt.getResultSet()
            stmt.close()
            return rset
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "SQLException"):
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                    PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "executeSQLStatement()", e)
                raise e

method createConnection*(this: InitSql) {.base.} =
        try:
            if this.useridAndPassword == true:
                this.conn = DriverManager.getConnection(this.databaseConnectionInfoInterface.getUrl(), this.userid, this.password)
                discard
            else:
                this.conn = DriverManager.getConnection(this.databaseConnectionInfoInterface.getUrl())
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "SQLException"):
                let se = jexception
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "createConnection()", se)
                raise se
            else:
                raise jcaught

method initialize*(this: InitSql) {.base.} =
        try:
            try:
                let jdbcDriver: string = this.databaseConnectionInfoInterface.getJdbcDriver()
                PreLogUtil.put(newStringMaker().append("Loading DbConnnectionInfo: ").append(jClassName(this.databaseConnectionInfoInterface)).append(" Driver: ").append(jdbcDriver).toString(), this.INIT_SQL, "initialize()")
                jClassForName(jdbcDriver).newInstance()
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                    PreLogUtil.putOE(jstr("LoadDriver Failed: ") & jstr(this.databaseConnectionInfoInterface.getJdbcDriver()), this.INIT_SQL, "initialize()", e)
                raise e
            if (jIsNil(this.userid)) and (jIsNil(this.password)):
                this.useridAndPassword = true
            this.createConnection()
        except CatchableError as jcaught:
            let se = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.INIT_SQL, "initialize()", se)
            raise se

method getDatabaseConnectionInfoInterface*(this: InitSql): DatabaseConnectionInfoInterface {.base, discardable.} =
        return this.databaseConnectionInfoInterface

