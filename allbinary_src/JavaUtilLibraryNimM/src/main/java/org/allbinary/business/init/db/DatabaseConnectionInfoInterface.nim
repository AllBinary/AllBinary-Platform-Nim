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

type
    DatabaseConnectionInfoInterface* = ref object of JObject

proc newDatabaseConnectionInfoInterface*(): DatabaseConnectionInfoInterface = DatabaseConnectionInfoInterface()



method getUrl*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUrl")

method getJdbcDriver*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getJdbcDriver")

method getName*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method getUserName*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserName")

method getPassword*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPassword")

method getHost*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHost")

method getSchema*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSchema")

method getServer*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getServer")

method getPort*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPort")

method setJdbcDriver*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setJdbcDriver")

method setName*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setName")

method setUserName*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setUserName")

method setPassword*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPassword")

method setSchema*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setSchema")

method setServer*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setServer")

method setPort*(this: DatabaseConnectionInfoInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setPort")

method getUserNameKey*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getUserNameKey")

method getPasswordKey*(this: DatabaseConnectionInfoInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPasswordKey")

