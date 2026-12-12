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
# package org.allbinary.data.tables.context.module.storefronts

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFront as StoreFrontModule
export StoreFrontModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityInterface as StoreFrontsEntityInterfaceModule
export StoreFrontsEntityInterfaceModule

type
    StoreFrontsEntity* = ref object of AbSqlBean
        logUtilOfStoreFrontsEntity*: LogUtil
        tableNameOfStoreFrontsEntity*: string

converter jAsStoreFrontsEntityInterface*(value: StoreFrontsEntity): StoreFrontsEntityInterface = cast[StoreFrontsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: StoreFrontsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newStoreFrontsEntity*(): StoreFrontsEntity
proc initStoreFrontsEntity*(this: StoreFrontsEntity)
method insert*(this: StoreFrontsEntity, values: BasicArrayList)
method delete*(this: StoreFrontsEntity, value: string) {.base.}
method getStoreFrontInterface*(this: StoreFrontsEntity, name: string): StoreFront {.base, discardable.}
method getStoreFrontNames*(this: StoreFrontsEntity): BasicArrayList {.base, discardable.}
method update*(this: StoreFrontsEntity, updatedValues: HashMap) {.base.}
method createTableStatement*(this: StoreFrontsEntity): string {.base, discardable.}
method createTable*(this: StoreFrontsEntity): string {.base, discardable.}
method dropTable*(this: StoreFrontsEntity): string {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFrontsEntity(this: StoreFrontsEntity) =
    this.logUtilOfStoreFrontsEntity = LogUtil.getInstance()
    this.tableNameOfStoreFrontsEntity = "storefronts"
    discard

proc initStoreFrontsEntity*(this: StoreFrontsEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsStoreFrontsEntity()
        this.setTableName(this.tableNameOfStoreFrontsEntity)

proc newStoreFrontsEntity*(): StoreFrontsEntity =
    result = jnewNamed(StoreFrontsEntity(), "org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity")
    initStoreFrontsEntity(result)

method insert*(this: StoreFrontsEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStoreFrontsEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStoreFrontsEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: StoreFrontsEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(StoreFrontData.getInstance().NAME, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStoreFrontsEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStoreFrontsEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method getStoreFrontInterface*(this: StoreFrontsEntity, name: string): StoreFront {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        keysAndValues.put(StoreFrontData.getInstance().NAME, name)
        var storeHashMap: HashMap = procCall(AbSqlBean(this).getRow(keysAndValues))
        if (not jIsNil(storeHashMap)):
            return newStoreFront(storeHashMap)
        else:
            return newStoreFront()

method getStoreFrontNames*(this: StoreFrontsEntity): BasicArrayList {.base, discardable.} =
        var storeFrontNames: BasicArrayList = procCall(AbSqlBean(this).getColumn(StoreFrontData.getInstance().NAME))
        return storeFrontNames

method update*(this: StoreFrontsEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(StoreFrontData.getInstance().NAME, jCastString(updatedValues.get(StoreFrontData.getInstance().NAME)), updatedValues)))

method createTableStatement*(this: StoreFrontsEntity): string {.base, discardable.} =
        var storeFrontData: StoreFrontData = StoreFrontData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfStoreFrontsEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(storeFrontData.NAME)
        stringBuffer.append(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.HOMEHOSTNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.HOMEHOSTNAMEPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.HOSTNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.HOSTNAMEPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTHOMEHOSTNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTHOMEHOSTNAMEPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTHOSTNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTHOSTNAMEPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.IMAGEPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.STATICPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.CATEGORYPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.INVENTORYCONTROL)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.CONFIGURATION)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(storeFrontData.SUBSTORES)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TAGLOCATION)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.PACKAGELOCATION)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.FTP)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.FTPPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.FTPUSERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.FTPPASSWORD)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTFTP)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTFTPPATH)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTFTPUSERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(storeFrontData.TESTFTPPASSWORD)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().TIMECREATED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().getInstance().LASTMODIFIED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(storeFrontData.NAME)
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: StoreFrontsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: StoreFrontsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newStoreFrontsEntityHook0):
    newStoreFrontsEntityHook0 = proc (): AbSqlBean = newStoreFrontsEntity()

