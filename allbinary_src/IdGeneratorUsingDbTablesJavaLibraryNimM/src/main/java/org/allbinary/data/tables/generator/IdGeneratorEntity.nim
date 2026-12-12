#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/generator/IdGeneratorEntityInterface as IdGeneratorEntityInterfaceModule
export IdGeneratorEntityInterfaceModule

type
    IdGeneratorEntity* = ref object of AbSqlBean
        logUtilOfIdGeneratorEntity*: LogUtil
        tableNameOfIdGeneratorEntity*: string
        tableData*: string
        NAME*: string
        VALUE*: string

converter jAsIdGeneratorEntityInterface*(value: IdGeneratorEntity): IdGeneratorEntityInterface = cast[IdGeneratorEntityInterface](value)
converter jAsBasicDataTableInterface*(value: IdGeneratorEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newIdGeneratorEntity*(): IdGeneratorEntity
proc initIdGeneratorEntity*(this: IdGeneratorEntity)
method get*(this: IdGeneratorEntity, name: string): int64 {.base, discardable.}
method insert*(this: IdGeneratorEntity, values: BasicArrayList)
method delete*(this: IdGeneratorEntity, value: string) {.base.}
method update*(this: IdGeneratorEntity, name: string, value: int64) {.base.}
method update*(this: IdGeneratorEntity, hashMap: HashMap) {.base.}
method createTable*(this: IdGeneratorEntity): string {.base, discardable.}
method dropTable*(this: IdGeneratorEntity): string {.discardable.}
method deleteWhere*(this: IdGeneratorEntity, key: string, value: string)

import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsIdGeneratorEntity(this: IdGeneratorEntity) =
    this.logUtilOfIdGeneratorEntity = LogUtil.getInstance()
    this.tableNameOfIdGeneratorEntity = "idgenerator"
    
    this.NAME = "NAME"
    this.VALUE = "VALUE"
    discard

proc initIdGeneratorEntity*(this: IdGeneratorEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsIdGeneratorEntity()
        this.tableData = newStringMaker().append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfIdGeneratorEntity).append(this.sqlStrings.START).append(this.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(this.VALUE).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(this.NAME).append(this.sqlStrings.END).toString()
        jSuperStatement(procCall(AbSqlBean(this).setTableName(this.tableNameOfIdGeneratorEntity)))

proc newIdGeneratorEntity*(): IdGeneratorEntity =
    result = jnewNamed(IdGeneratorEntity(), "org.allbinary.data.tables.generator.IdGeneratorEntity")
    initIdGeneratorEntity(result)

method get*(this: IdGeneratorEntity, name: string): int64 {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(this.NAME, name)
        var hashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if jCompareTo((jCastString(hashMap.get(this.NAME))), name) != 0:
            raise newJException("Exception", "results do not match")
        var value: string = jCastString(hashMap.get(this.VALUE))
        return jParseLong(value)

method insert*(this: IdGeneratorEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            this.logUtilOfIdGeneratorEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfIdGeneratorEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: IdGeneratorEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.NAME, value)))
            this.logUtilOfIdGeneratorEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfIdGeneratorEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method update*(this: IdGeneratorEntity, name: string, value: int64) {.base.} =
        let map: HashMap = StdUtil.getInstance().createHashMap()
        map.put(this.NAME, name)
        map.put(this.VALUE, value.toString())
        this.update(map)

method update*(this: IdGeneratorEntity, hashMap: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.NAME, jCastString(hashMap.get(this.NAME)), hashMap)))

method createTable*(this: IdGeneratorEntity): string {.base, discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).createTable(this.tableData))
        return returnStr

method dropTable*(this: IdGeneratorEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method deleteWhere*(this: IdGeneratorEntity, key: string, value: string) =
        jSuperStatement(procCall(AbSqlBean(this).deleteWhere(key, value)))

when declared(newIdGeneratorEntityHook0):
    newIdGeneratorEntityHook0 = proc (): AbSqlBean = newIdGeneratorEntity()

