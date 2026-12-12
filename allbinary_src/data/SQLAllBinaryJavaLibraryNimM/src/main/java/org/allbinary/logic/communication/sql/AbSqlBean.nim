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
import java/sql/ResultSet as ResultSetModule
export ResultSetModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlRow as AbSqlRowModule
export AbSqlRowModule

type
    AbSqlBean* = ref object of AbSqlRow
        logUtilOfAbSqlBean*: LogUtil
        METHOD_GET_FIELD*: string
        METHOD_IS_SUBSET_OF_ENTRY*: string

proc newAbSqlBean*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBean
proc initAbSqlBean*(this: AbSqlBean, databaseConnectionInfoInterface: DbConnectionInfo)
method getField*(this: AbSqlBean, key: string, value: string, requestedField: string): string {.base, discardable.}
method getField*(this: AbSqlBean, keysAndValues: HashMap, requestedField: string): string {.base, discardable.}
method isSubsetOfEntry*(this: AbSqlBean, key: string, value: string, columnsAndValues: HashMap): string {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbSqlBean(this: AbSqlBean) =
    this.logUtilOfAbSqlBean = LogUtil.getInstance()
    this.METHOD_GET_FIELD = "getField"
    this.METHOD_IS_SUBSET_OF_ENTRY = "isSubsetOfEntry"
    discard

proc initAbSqlBean*(this: AbSqlBean, databaseConnectionInfoInterface: DbConnectionInfo) =
        initAbSqlRow(this, databaseConnectionInfoInterface)
        this.initFieldsAbSqlBean()

proc newAbSqlBean*(databaseConnectionInfoInterface: DbConnectionInfo): AbSqlBean =
    result = jnewNamed(AbSqlBean(), "org.allbinary.logic.communication.sql.AbSqlBean")
    initAbSqlBean(result, databaseConnectionInfoInterface)

method getField*(this: AbSqlBean, key: string, value: string, requestedField: string): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        stringBuffer.append(requestedField)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        stringBuffer.append(key)
        stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
        let sqlStatement: string = stringBuffer.toString()
        try:
            var field: string = this.stringUtil.EMPTY_STRING
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            while rset.next():
                field = rset.getString(requestedField)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL)
                    stringBuffer.append(sqlStatement)
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE)
                    stringBuffer.append(field)
                    this.logUtilOfAbSqlBean.putF(stringBuffer.toString(), this, this.METHOD_GET_FIELD)
                return field
            return ""
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlBean.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_GET_FIELD, e)
            return jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement)

method getField*(this: AbSqlBean, keysAndValues: HashMap, requestedField: string): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        stringBuffer.append(requestedField)
        stringBuffer.append(this.sqlStrings.FROM)
        stringBuffer.append(this.getTableName())
        stringBuffer.append(this.sqlStrings.WHERE)
        try:
            var field: string = this.stringUtil.EMPTY_STRING
            let set: Set = keysAndValues.keySet()
            let keyArray: JArray[JObject] = set.toArray()
            let size: int32 = keyArray.length
            var key: string = ""
            var value: string = ""
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    key = jCastString(keyArray[i])
                    value = jNewString(jCastString(keysAndValues.get(key)))
                    stringBuffer.append(key)
                    stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
                    stringBuffer.append(value)
                    stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
                    if i < size -% 1:
                        stringBuffer.append(this.sqlStrings.AND)
            let sqlStatement: string = stringBuffer.toString()
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            while rset.next():
                field = rset.getString(requestedField)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    stringBuffer.delete(0, stringBuffer.length())
                    stringBuffer.append(this.sqlStrings.SQL_STATEMENT_LABEL)
                    stringBuffer.append(sqlStatement)
                    stringBuffer.append(this.sqlStrings.FIELD_VALUE)
                    stringBuffer.append(field)
                    this.logUtilOfAbSqlBean.putF(stringBuffer.toString(), this, this.METHOD_GET_FIELD)
                return field
            return ""
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlBean.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_GET_FIELD, e)
            return jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement)

method isSubsetOfEntry*(this: AbSqlBean, key: string, value: string, columnsAndValues: HashMap): string {.base, discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.SELECT)
        try:
            let keyArray: JArray[JObject] = columnsAndValues.keySet().toArray()
            let size: int32 = keyArray.length
            stringBuffer.append(this.commonSeps.SPACE)
            stringBuffer.append(key)
            block:
                var i: int32 = 0
                while i < size:
                    defer: i = i +% 1
                    stringBuffer.append(this.commonSeps.SPACE)
                    stringBuffer.append(keyArray[i].toString())
            stringBuffer.append(this.sqlStrings.FROM)
            stringBuffer.append(this.getTableName())
            stringBuffer.append(this.sqlStrings.WHERE)
            stringBuffer.append(key)
            stringBuffer.append(this.sqlStrings.EQUAL_QUOTE)
            stringBuffer.append(value)
            stringBuffer.append(this.sqlStrings.CLOSE_QUOTE)
            let sqlStatement: string = stringBuffer.toString()
            let rset: ResultSet = this.executeSQLStatement(sqlStatement)
            var columnName: string = ""
            var field: string = ""
            while rset.next():
                var keyArray2: JArray[JObject] = columnsAndValues.keySet().toArray()
                var size2: int32 = keyArray2.length
                block:
                    var i: int32 = 0
                    while i < size2:
                        defer: i = i +% 1
                        columnName = keyArray2[i].toString()
                        field = rset.getObject(columnName).toString()
                        if jCompareTo(field, jCastString(columnsAndValues.get(columnName))) != 0:
                            return GLOBALS2.NOTASUBSET
            if rset.getRow() != 1:
                return GLOBALS2.NOTASUBSET
            else:
                return GLOBALS2.ISASUBSET
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let sqlStatement: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR):
                this.logUtilOfAbSqlBean.put(jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement), this, this.METHOD_IS_SUBSET_OF_ENTRY, e)
            return jstr(this.FAILED_SQL_STATEMENT) & jstr(sqlStatement)

when declared(newAbSqlBeanHook1):
    newAbSqlBeanHook1 = proc (databaseConnectionInfoInterface: DbConnectionInfo): AbSqlRow = newAbSqlBean(databaseConnectionInfoInterface)

