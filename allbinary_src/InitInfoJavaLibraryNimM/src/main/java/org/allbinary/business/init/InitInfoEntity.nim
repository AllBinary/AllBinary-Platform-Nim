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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/init/InitSql as InitSqlModule
export InitSqlModule

type
    InitInfoEntity* = ref object of InitSql
        NAME*: string
        NOTHING*: string
        tableNameOfInitInfoEntity*: string
        tableData*: string
        NOT_IN_DB*: string
        METHOD_GET*: string
        METHOD_IS*: string
        METHOD_ADD*: string
        CREATED_SUCCESS*: string
        FAILED_TO_CREATE*: string

proc newInitInfoEntity*(): InitInfoEntity
proc initInitInfoEntity*(this: InitInfoEntity)
method get*(this: InitInfoEntity): bool {.base, discardable.}
method `is`*(this: InitInfoEntity): bool {.base, discardable.}
method update*(this: InitInfoEntity) {.base.}
method add*(this: InitInfoEntity) {.base.}
method createTable*(this: InitInfoEntity): string {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/business/init/InitInfo as InitInfoModule
export InitInfoModule


# Java field initializers run after the base initializer
proc initFieldsInitInfoEntity(this: InitInfoEntity) =
    this.NAME = "InitInfoEntity"
    this.NOTHING = "NOTHING"
    this.tableNameOfInitInfoEntity = "initdata"
    
    this.NOT_IN_DB = "Not In DB"
    this.METHOD_GET = "get()"
    this.METHOD_IS = "is()"
    this.METHOD_ADD = "add()"
    this.CREATED_SUCCESS = " Created Successfully"
    this.FAILED_TO_CREATE = "Failed to create "
    discard

proc initInitInfoEntity*(this: InitInfoEntity) =
        initInitSql(this, newUserDbInitInfo())
        this.initFieldsInitInfoEntity()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfInitInfoEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(this.NOTHING)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo.getInstance().TESTING)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo.getInstance().TESTHTMLPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(InitInfo.getInstance().MAINPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(this.NOTHING)
        stringBuffer.append(this.sqlStrings.END)
        this.tableData = stringBuffer.toString()
        this.setTable(this.tableNameOfInitInfoEntity)

proc newInitInfoEntity*(): InitInfoEntity =
    result = jnewNamed(InitInfoEntity(), "org.allbinary.business.init.InitInfoEntity")
    initInitInfoEntity(result)

method get*(this: InitInfoEntity): bool {.base, discardable.} =
        try:
            var keyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            keyAndValue.put(this.NOTHING, this.NOTHING)
            var hashMap: HashMap = this.getRow(keyAndValue)
            if (not jIsNil(hashMap)):
                InitInfo.getInstance().set(hashMap)
                return true
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    PreLogUtil.put(this.NOT_IN_DB, this.NAME, this.METHOD_GET)
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_GET, e)
            return false

method `is`*(this: InitInfoEntity): bool {.base, discardable.} =
        try:
            var keyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            keyAndValue.put(this.NOTHING, this.NOTHING)
            var hashMap: HashMap = this.getRow(keyAndValue)
            if (not jIsNil(hashMap)):
                return true
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER):
                    PreLogUtil.put(this.NOT_IN_DB, this.NAME, this.METHOD_IS)
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_IS, e)
            return false

method update*(this: InitInfoEntity) {.base.} =
        this.updateWhere(this.NOTHING, this.NOTHING, InitInfo.getInstance().toHashMap())

method add*(this: InitInfoEntity) {.base.} =
        try:
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.NOTHING)
            values.add(InitInfo.getInstance().getTesting())
            values.add(InitInfo.getInstance().getTestHtmlPath())
            values.add(InitInfo.getInstance().getMainPath())
            this.insert(values)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR):
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this.NAME, this.METHOD_ADD, e)

method createTable*(this: InitInfoEntity): string {.base, discardable.} =
        if procCall(InitSql(this).createTable(this.tableData)):
            return jstr(this.tableNameOfInitInfoEntity) & jstr(this.CREATED_SUCCESS)
        else:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(this.FAILED_TO_CREATE)
            stringBuffer.append(this.tableData)
            stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
            return stringBuffer.toString()

when declared(newInitInfoEntityHook0):
    newInitInfoEntityHook0 = proc (): InitSql = newInitInfoEntity()

