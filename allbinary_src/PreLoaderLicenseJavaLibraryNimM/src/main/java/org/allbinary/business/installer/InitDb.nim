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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule

#Warning you must have sql root access
type
    InitDb* = ref object of JObject
        anyType*: JObject
        METHOD_CALL_GET_HOST_NAME*: string
        METHOD_CALL_ADD_USERS*: string
        METHOD_CALL_ADD_DATABASES*: string
        METHOD_CALL_ADD_TABLES*: string
        METHOD_CALL_TEMP_MAIN_PATH*: string
        METHOD_CALL_MAIN_PATH*: string

proc newInitDb*(): InitDb
proc newInitDb*(dbConnectionInfo: DbConnectionInfo): InitDb
proc initInitDb*(this: InitDb)
proc initInitDb*(this: InitDb, dbConnectionInfo: DbConnectionInfo)
method setHelper*(this: InitDb, anyType: JObject) {.base.}
method getHelper*(this: InitDb): JObject {.base, discardable.}
method getHostName*(this: InitDb): string {.base, discardable.}
method addUsers*(this: InitDb): bool {.base, discardable.}
method addDatabases*(this: InitDb): bool {.base, discardable.}
method addTables*(this: InitDb): bool {.base, discardable.}
method useTemporaryMainPath*(this: InitDb): bool {.base, discardable.}
method useNormalMainPath*(this: InitDb): bool {.base, discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


# Java field initializers run after the base initializer
proc initFieldsInitDb(this: InitDb) =
    
    this.METHOD_CALL_GET_HOST_NAME = "getHostName"
    this.METHOD_CALL_ADD_USERS = "addUsers"
    this.METHOD_CALL_ADD_DATABASES = "addDatabases"
    this.METHOD_CALL_ADD_TABLES = "addTables"
    this.METHOD_CALL_TEMP_MAIN_PATH = "useTemporaryMainPath"
    this.METHOD_CALL_MAIN_PATH = "useNormalMainPath"
    discard

proc initInitDb*(this: InitDb) =
        this.initFieldsInitDb()
        discard

proc newInitDb*(): InitDb =
    result = jnewNamed(InitDb(), "org.allbinary.business.installer.InitDb")
    initInitDb(result)

proc initInitDb*(this: InitDb, dbConnectionInfo: DbConnectionInfo) =
        this.initFieldsInitDb()
        discard

proc newInitDb*(dbConnectionInfo: DbConnectionInfo): InitDb =
    result = jnewNamed(InitDb(), "org.allbinary.business.installer.InitDb")
    initInitDb(result, dbConnectionInfo)

method setHelper*(this: InitDb, anyType: JObject) {.base.} =
        this.anyType = anyType

method getHelper*(this: InitDb): JObject {.base, discardable.} =
        return this.anyType

method getHostName*(this: InitDb): string {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_GET_HOST_NAME, nil)
            var jresult: string = jCastString(`method`.invoke(this.anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return ""

method addUsers*(this: InitDb): bool {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_ADD_USERS, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method addDatabases*(this: InitDb): bool {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_ADD_DATABASES, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method addTables*(this: InitDb): bool {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_ADD_TABLES, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method useTemporaryMainPath*(this: InitDb): bool {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_TEMP_MAIN_PATH, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

method useNormalMainPath*(this: InitDb): bool {.base, discardable.} =
        try:
            var dynamicClass: string = jClassName(this.anyType)
            var `method`: Method = dynamicClass.getMethod(this.METHOD_CALL_MAIN_PATH, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return false

