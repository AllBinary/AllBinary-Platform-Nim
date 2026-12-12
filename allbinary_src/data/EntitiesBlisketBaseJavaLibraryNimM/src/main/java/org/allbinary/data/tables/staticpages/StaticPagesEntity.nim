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
# package org.allbinary.data.tables.staticpages

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/staticpages/StaticPagesEntityInterface as StaticPagesEntityInterfaceModule
export StaticPagesEntityInterfaceModule

type
    StaticPagesEntity* = ref object of AbSqlBean
        logUtilOfStaticPagesEntity*: LogUtil
        basicItemData*: BasicItemData
        TABLENAME*: string

converter jAsStaticPagesEntityInterface*(value: StaticPagesEntity): StaticPagesEntityInterface = cast[StaticPagesEntityInterface](value)
converter jAsBasicDataTableInterface*(value: StaticPagesEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newStaticPagesEntity*(): StaticPagesEntity
proc initStaticPagesEntity*(this: StaticPagesEntity)
method insert*(this: StaticPagesEntity, values: BasicArrayList)
method getFile*(this: StaticPagesEntity, store: string, keywords: string): string {.base, discardable.}
method delete*(this: StaticPagesEntity, keywords: string) {.base.}
method dropTable*(this: StaticPagesEntity): string {.discardable.}
method update*(this: StaticPagesEntity, updatedValues: HashMap) {.base.}
method createTableStatement*(this: StaticPagesEntity): string {.base, discardable.}
method createTable*(this: StaticPagesEntity): string {.base, discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/init/db/StaticPagesDbInitInfo as StaticPagesDbInitInfoModule
export StaticPagesDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStaticPagesEntity(this: StaticPagesEntity) =
    this.logUtilOfStaticPagesEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.TABLENAME = "staticpages"
    discard

proc initStaticPagesEntity*(this: StaticPagesEntity) =
        initAbSqlBean(this, newStaticPagesDbInitInfo())
        this.initFieldsStaticPagesEntity()
        this.setTableName(this.TABLENAME)

proc newStaticPagesEntity*(): StaticPagesEntity =
    result = jnewNamed(StaticPagesEntity(), "org.allbinary.data.tables.staticpages.StaticPagesEntity")
    initStaticPagesEntity(result)

method insert*(this: StaticPagesEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStaticPagesEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStaticPagesEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method getFile*(this: StaticPagesEntity, store: string, keywords: string): string {.base, discardable.} =
        var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
        whereHashMap.put(StoreFrontData.getInstance().NAME, store)
        whereHashMap.put(this.basicItemData.KEYWORDS, keywords)
        var file: string = procCall(AbSqlBean(this).getField(whereHashMap, SearchData.PAGE))
        return file

method delete*(this: StaticPagesEntity, keywords: string) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).deleteWhere(this.basicItemData.KEYWORDS, keywords)))

method dropTable*(this: StaticPagesEntity): string {.discardable.} =
        var returnStr: string = procCall(AbSqlBean(this).dropTable())
        return returnStr

method update*(this: StaticPagesEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(this.basicItemData.KEYWORDS, jCastString(updatedValues.get(this.basicItemData.KEYWORDS)), updatedValues)))

method createTableStatement*(this: StaticPagesEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.TABLENAME).append(this.sqlStrings.START).append(StoreFrontData.getInstance().NAME).append(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append(this.basicItemData.KEYWORDS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(SearchData.PAGE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(StoreFrontData.getInstance().NAME).append(CommonSeps.getInstance().COMMA_SEP).append(this.basicItemData.KEYWORDS).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: StaticPagesEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

when declared(newStaticPagesEntityHook0):
    newStaticPagesEntityHook0 = proc (): AbSqlBean = newStaticPagesEntity()

