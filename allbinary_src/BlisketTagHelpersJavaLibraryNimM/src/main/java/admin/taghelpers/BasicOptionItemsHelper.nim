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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    BasicOptionItemsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newBasicOptionItemsHelper*(hashMap: HashMap, pageContext: PageContext): BasicOptionItemsHelper
proc initBasicOptionItemsHelper*(this: BasicOptionItemsHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: BasicOptionItemsHelper): string {.discardable.}
method drop*(this: BasicOptionItemsHelper): string {.discardable.}
method restore*(this: BasicOptionItemsHelper): string {.discardable.}
method backup*(this: BasicOptionItemsHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntity as BasicOptionItemsEntityModule
export BasicOptionItemsEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/options/BasicOptionItemsEntityFactory as BasicOptionItemsEntityFactoryModule
export BasicOptionItemsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicOptionItemsHelper(this: BasicOptionItemsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initBasicOptionItemsHelper*(this: BasicOptionItemsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsBasicOptionItemsHelper()
        this.portion = newPortion(hashMap)

proc newBasicOptionItemsHelper*(hashMap: HashMap, pageContext: PageContext): BasicOptionItemsHelper =
    result = jnewNamed(BasicOptionItemsHelper(), "admin.taghelpers.BasicOptionItemsHelper")
    initBasicOptionItemsHelper(result, hashMap, pageContext)

method create*(this: BasicOptionItemsHelper): string {.discardable.} =
        try:
            var success: string = BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: BasicOptionItemsHelper): string {.discardable.} =
        try:
            var success: string = BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop pricing tables"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: BasicOptionItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let basicOptionItemsEntity: BasicOptionItemsEntity = BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance()
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(basicOptionItemsEntity, this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: BasicOptionItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(BasicOptionItemsEntityFactory.getInstance().getBasicOptionItemsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newBasicOptionItemsHelperHook2):
    newBasicOptionItemsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newBasicOptionItemsHelper(hashMap, pageContext)

