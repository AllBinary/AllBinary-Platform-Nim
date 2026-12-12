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
# package org.allbinary.data.tables.category

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/Category as CategoryModule
export CategoryModule
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/category/CategoryEntityInterface as CategoryEntityInterfaceModule
export CategoryEntityInterfaceModule

type
    CategoryEntity* = ref object of AbSqlBean
        logUtilOfCategoryEntity*: LogUtil
        tableNameOfCategoryEntity*: string

converter jAsCategoryEntityInterface*(value: CategoryEntity): CategoryEntityInterface = cast[CategoryEntityInterface](value)
converter jAsBasicDataTableInterface*(value: CategoryEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newCategoryEntity*(categoryFactoryInterface: CategoryFactoryInterface): CategoryEntity
proc newCategoryEntity*(): CategoryEntity
proc initCategoryEntity*(this: CategoryEntity, categoryFactoryInterface: CategoryFactoryInterface)
proc initCategoryEntity*(this: CategoryEntity)
method insert*(this: CategoryEntity, category: Category)
method delete*(this: CategoryEntity, value: string) {.base.}
method createTableStatement*(this: CategoryEntity): string {.base, discardable.}
method createTable*(this: CategoryEntity): string {.base, discardable.}
method update*(this: CategoryEntity, updatedValues: HashMap) {.base.}
method dropTable*(this: CategoryEntity): string {.discardable.}
method insert*(this: CategoryEntity, values: BasicArrayList)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryEntity(this: CategoryEntity) =
    this.logUtilOfCategoryEntity = LogUtil.getInstance()
    this.tableNameOfCategoryEntity = "categories"
    discard

proc initCategoryEntity*(this: CategoryEntity, categoryFactoryInterface: CategoryFactoryInterface) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsCategoryEntity()
        this.setTableName(this.tableNameOfCategoryEntity)

proc newCategoryEntity*(categoryFactoryInterface: CategoryFactoryInterface): CategoryEntity =
    result = jnewNamed(CategoryEntity(), "org.allbinary.data.tables.category.CategoryEntity")
    initCategoryEntity(result, categoryFactoryInterface)

proc initCategoryEntity*(this: CategoryEntity) =
        initAbSqlBean(this, newInventoryDbInitInfo())
        this.initFieldsCategoryEntity()
        this.setTableName(this.tableNameOfCategoryEntity)

proc newCategoryEntity*(): CategoryEntity =
    result = jnewNamed(CategoryEntity(), "org.allbinary.data.tables.category.CategoryEntity")
    initCategoryEntity(result)

method insert*(this: CategoryEntity, category: Category) =
        try:
            var categoryVector: BasicArrayList = category.toVector()
            var values: BasicArrayList = newBasicArrayListD()
            values.add(categoryVector.get(0))
            values.add(categoryVector.get(1))
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method delete*(this: CategoryEntity, value: string) {.base.} =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(CategoryData.getInstance().NAME, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryEntity.putF(this.commonStrings.SUCCESS, this, this.commonStrings.delete)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfCategoryEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e)

method createTableStatement*(this: CategoryEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfCategoryEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(CategoryData.getInstance().NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(CategoryData.getInstance().LEVEL)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(CategoryData.getInstance().NAME)
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: CategoryEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method update*(this: CategoryEntity, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(CategoryData.getInstance().NAME, jCastString(updatedValues.get(CategoryData.getInstance().NAME)), updatedValues)))

method dropTable*(this: CategoryEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: CategoryEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newCategoryEntityHook1):
    newCategoryEntityHook1 = proc (categoryFactoryInterface: CategoryFactoryInterface): AbSqlBean = newCategoryEntity(categoryFactoryInterface)

when declared(newCategoryEntityHook0):
    newCategoryEntityHook0 = proc (): AbSqlBean = newCategoryEntity()

