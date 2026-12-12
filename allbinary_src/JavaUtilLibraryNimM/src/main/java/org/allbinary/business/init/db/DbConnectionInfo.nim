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
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule

type
    DbConnectionInfo* = ref object of DatabaseConnectionInfoInterface
        jdbcDriver*: string
        name*: string
        userName*: string
        password*: string
        schema*: string
        server*: string
        port*: string
        url*: string
        host*: string
        SCHEMA_SEP*: string
        USER_NAME_KEY*: string
        PASSWORD_KEY*: string

proc newDbConnectionInfo*(): DbConnectionInfo
proc initDbConnectionInfo*(this: DbConnectionInfo)
method updateUrl*(this: DbConnectionInfo) {.base.}
method getUrl*(this: DbConnectionInfo): string {.discardable.}
method getJdbcDriver*(this: DbConnectionInfo): string {.discardable.}
method getName*(this: DbConnectionInfo): string {.discardable.}
method getUserName*(this: DbConnectionInfo): string {.discardable.}
method getPassword*(this: DbConnectionInfo): string {.discardable.}
method updateHost*(this: DbConnectionInfo) {.base.}
method getHost*(this: DbConnectionInfo): string {.discardable.}
method getSchema*(this: DbConnectionInfo): string {.discardable.}
method getServer*(this: DbConnectionInfo): string {.discardable.}
method getPort*(this: DbConnectionInfo): string {.discardable.}
method setJdbcDriver*(this: DbConnectionInfo, value: string)
method setName*(this: DbConnectionInfo, value: string)
method setUserName*(this: DbConnectionInfo, value: string)
method setPassword*(this: DbConnectionInfo, value: string)
method setSchema*(this: DbConnectionInfo, value: string)
method setServer*(this: DbConnectionInfo, value: string)
method setPort*(this: DbConnectionInfo, value: string)
method getUserNameKey*(this: DbConnectionInfo): string {.discardable.}
method getPasswordKey*(this: DbConnectionInfo): string {.discardable.}

import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule


# Java field initializers run after the base initializer
proc initFieldsDbConnectionInfo(this: DbConnectionInfo) =
    this.jdbcDriver = ""
    this.name = ""
    this.userName = ""
    this.password = ""
    this.schema = ""
    this.server = ""
    this.port = ""
    this.url = ""
    this.host = ""
    this.SCHEMA_SEP = "://"
    this.USER_NAME_KEY = "?user="
    this.PASSWORD_KEY = "&password="
    discard

proc initDbConnectionInfo*(this: DbConnectionInfo) =
        this.initFieldsDbConnectionInfo()
        discard

proc newDbConnectionInfo*(): DbConnectionInfo =
    result = jnewNamed(DbConnectionInfo(), "org.allbinary.business.init.db.DbConnectionInfo")
    initDbConnectionInfo(result)

method updateUrl*(this: DbConnectionInfo) {.base.} =
        this.updateHost()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.getHost())
        stringBuffer.append(this.getName())
        stringBuffer.append(this.getUserNameKey())
        stringBuffer.append(this.getUserName())
        stringBuffer.append(this.getPasswordKey())
        stringBuffer.append(this.getPassword())
        this.url = stringBuffer.toString()

method getUrl*(this: DbConnectionInfo): string {.discardable.} =
        return this.url

method getJdbcDriver*(this: DbConnectionInfo): string {.discardable.} =
        return this.jdbcDriver

method getName*(this: DbConnectionInfo): string {.discardable.} =
        return this.name

method getUserName*(this: DbConnectionInfo): string {.discardable.} =
        return this.userName

method getPassword*(this: DbConnectionInfo): string {.discardable.} =
        return this.password

method updateHost*(this: DbConnectionInfo) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.getSchema())
        stringBuffer.append(this.SCHEMA_SEP)
        stringBuffer.append(this.getServer())
        if (not jIsNil(this.getPort())) and jLength(this.getPort()) > 1:
            stringBuffer.append(CommonSeps.getInstance().COLON)
            stringBuffer.append(this.getPort())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        this.host = stringBuffer.toString()

method getHost*(this: DbConnectionInfo): string {.discardable.} =
        return this.host

method getSchema*(this: DbConnectionInfo): string {.discardable.} =
        return this.schema

method getServer*(this: DbConnectionInfo): string {.discardable.} =
        return this.server

method getPort*(this: DbConnectionInfo): string {.discardable.} =
        return this.port

method setJdbcDriver*(this: DbConnectionInfo, value: string) =
        this.jdbcDriver = value

method setName*(this: DbConnectionInfo, value: string) =
        this.name = value
        this.updateUrl()

method setUserName*(this: DbConnectionInfo, value: string) =
        this.userName = value
        this.updateUrl()

method setPassword*(this: DbConnectionInfo, value: string) =
        this.password = value
        this.updateUrl()

method setSchema*(this: DbConnectionInfo, value: string) =
        this.schema = value
        this.updateUrl()

method setServer*(this: DbConnectionInfo, value: string) =
        this.server = value
        this.updateUrl()

method setPort*(this: DbConnectionInfo, value: string) =
        this.port = value
        this.updateUrl()

method getUserNameKey*(this: DbConnectionInfo): string {.discardable.} =
        return this.USER_NAME_KEY

method getPasswordKey*(this: DbConnectionInfo): string {.discardable.} =
        return this.PASSWORD_KEY

