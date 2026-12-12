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
# package org.allbinary.logic.communication.sql.connection.pool

{.warning[UnusedImport]: off.}
import allbinary_java
import java/sql/Connection as ConnectionModule
export ConnectionModule
import java/sql/DriverManager as DriverManagerModule
export DriverManagerModule
import java/sql/SQLException as SQLExceptionModule
export SQLExceptionModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    SqlConnectionPool* = ref object of JObject
        logUtil*: LogUtil
        stdUtil*: StdUtil
        connectionHashMap*: HashMap
        FIRST_NEW_CONNECTION_CREATED*: string
        FIRST*: string
        NEW_CONNECTION_FOR*: string
        CREATED*: string
        NUMBER_OF_SQL_CONNECTIONS_FOR*: string
        NUMBER_OF_SQL_CONNECTION_VECTORS*: string
        IS*: string
        CONNECTION_ALLREADY_CLOSED*: string
        METHOD_GET*: string
        METHOD_ADD*: string

proc newSqlConnectionPool*(): SqlConnectionPool
proc initSqlConnectionPool*(this: SqlConnectionPool)
proc getInstance*(t: typedesc[SqlConnectionPool]): SqlConnectionPool {.discardable.}
method get*(this: SqlConnectionPool, url: string): Connection {.base, discardable.}
method add*(this: SqlConnectionPool, url: string, sqlConnection: Connection) {.base.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var SqlConnectionPool_instanceValue: SqlConnectionPool
var SqlConnectionPool_instanceSet = false
var SqlConnectionPool_instanceFailed = false
proc instance*(t: typedesc[SqlConnectionPool]): SqlConnectionPool =
    if not SqlConnectionPool_instanceSet:
        SqlConnectionPool_instanceSet = true
        try:
            SqlConnectionPool_instanceValue = newSqlConnectionPool()
        except JException:
            SqlConnectionPool_instanceFailed = true
            raise
    elif SqlConnectionPool_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SqlConnectionPool")
    SqlConnectionPool_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSqlConnectionPool(this: SqlConnectionPool) =
    this.logUtil = LogUtil.getInstance()
    this.stdUtil = StdUtil.getInstance()
    this.connectionHashMap = nil
    this.FIRST_NEW_CONNECTION_CREATED = "First New Connection Created: "
    this.FIRST = "First "
    this.NEW_CONNECTION_FOR = "New Connection For "
    this.CREATED = " Created"
    this.NUMBER_OF_SQL_CONNECTIONS_FOR = "Number Of Sql Connections for: "
    this.NUMBER_OF_SQL_CONNECTION_VECTORS = "Number Of Sql Connection Vectors: "
    this.IS = " is "
    this.CONNECTION_ALLREADY_CLOSED = "Connection AllReady Closed"
    this.METHOD_GET = "get()"
    this.METHOD_ADD = "add()"
    discard

proc getInstance*(t: typedesc[SqlConnectionPool]): SqlConnectionPool {.discardable.} =
        return SqlConnectionPool.instance

proc initSqlConnectionPool*(this: SqlConnectionPool) =
        this.initFieldsSqlConnectionPool()
        discard

proc newSqlConnectionPool*(): SqlConnectionPool =
    result = jnewNamed(SqlConnectionPool(), "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool")
    initSqlConnectionPool(result)

method get*(this: SqlConnectionPool, url: string): Connection {.base, discardable.} =
        if (jIsNil(this.connectionHashMap)):
            this.connectionHashMap = this.stdUtil.createHashMap()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
                this.logUtil.putF(jstr(this.FIRST_NEW_CONNECTION_CREATED) & jstr(url), this, this.METHOD_GET)
            return DriverManager.getConnection(url)
        else:
            var connectionVector: BasicArrayList = BasicArrayList(JObject(this.connectionHashMap.get(url)))
            if (jIsNil(connectionVector)):
                connectionVector = newBasicArrayListD()
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append(this.FIRST)
                    stringBuffer.append(this.NEW_CONNECTION_FOR)
                    stringBuffer.append(url)
                    stringBuffer.append(this.CREATED)
                    this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET)
                return DriverManager.getConnection(url)
            elif connectionVector.size() == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
                    this.logUtil.putF(newStringMaker().append(this.NEW_CONNECTION_FOR).append(url).append(this.CREATED).toString(), this, this.METHOD_GET)
                return DriverManager.getConnection(url)
            else:
                var stringBuffer: StringMaker = newStringMaker()
                var size: int32 = connectionVector.size()
                block:
                    var i: int32 = 0
                    while i < size:
                        defer: i = i +% 1
                        var sqlConnection: Connection = Connection(JObject(connectionVector.get(i)))
                        if (not sqlConnection.isClosed()):
                            connectionVector.remove(sqlConnection)
                            this.connectionHashMap.put(url, connectionVector)
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
                                stringBuffer.delete(0, stringBuffer.length())
                                stringBuffer.append(this.NUMBER_OF_SQL_CONNECTIONS_FOR)
                                stringBuffer.append(url)
                                stringBuffer.append(this.IS)
                                stringBuffer.appendint(connectionVector.size())
                                this.logUtil.putF(jstr(this.NUMBER_OF_SQL_CONNECTION_VECTORS) & jstr(this.connectionHashMap.size()), this, this.METHOD_GET)
                                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET)
                            return Connection(JObject(sqlConnection))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.NEW_CONNECTION_FOR)
            stringBuffer.append(url)
            stringBuffer.append(this.CREATED)
            this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_GET)
        return DriverManager.getConnection(url)

method add*(this: SqlConnectionPool, url: string, sqlConnection: Connection) {.base.} =
        if (not sqlConnection.isClosed()):
            var connectionVector: BasicArrayList = nil
            if (jIsNil(this.connectionHashMap)):
                this.connectionHashMap = this.stdUtil.createHashMap()
                connectionVector = newBasicArrayListD()
                connectionVector.add(sqlConnection)
                discard
            else:
                connectionVector = BasicArrayList(JObject(this.connectionHashMap.get(url)))
                if (jIsNil(connectionVector)):
                    connectionVector = newBasicArrayListD()
                connectionVector.add(sqlConnection)
                this.connectionHashMap.put(url, connectionVector)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(this.NUMBER_OF_SQL_CONNECTIONS_FOR)
                stringBuffer.append(url)
                stringBuffer.append(this.IS)
                stringBuffer.appendint(connectionVector.size())
                this.logUtil.putF(jstr(this.NUMBER_OF_SQL_CONNECTION_VECTORS) & jstr(this.connectionHashMap.size()), this, this.METHOD_ADD)
                this.logUtil.putF(stringBuffer.toString(), this, this.METHOD_ADD)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGPOOL):
            this.logUtil.putF(this.CONNECTION_ALLREADY_CLOSED, this, this.METHOD_ADD)

when defined(jStaticCheck):
    proc jStaticCheckSqlConnectionPool() {.used.} =
        discard SqlConnectionPool.getInstance()
        discard SqlConnectionPool.instance


when defined(jClinits):
    proc jclinitSqlConnectionPool*() =
        discard SqlConnectionPool.instance


