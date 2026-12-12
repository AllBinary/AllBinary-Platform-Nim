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
    BasicGroupItemsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newBasicGroupItemsHelper*(hashMap: HashMap, pageContext: PageContext): BasicGroupItemsHelper
proc initBasicGroupItemsHelper*(this: BasicGroupItemsHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: BasicGroupItemsHelper): string {.discardable.}
method drop*(this: BasicGroupItemsHelper): string {.discardable.}
method restore*(this: BasicGroupItemsHelper): string {.discardable.}
method backup*(this: BasicGroupItemsHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntity as BasicGroupItemsEntityModule
export BasicGroupItemsEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/groups/BasicGroupItemsEntityFactory as BasicGroupItemsEntityFactoryModule
export BasicGroupItemsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicGroupItemsHelper(this: BasicGroupItemsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initBasicGroupItemsHelper*(this: BasicGroupItemsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsBasicGroupItemsHelper()
        this.portion = newPortion(hashMap)

proc newBasicGroupItemsHelper*(hashMap: HashMap, pageContext: PageContext): BasicGroupItemsHelper =
    result = jnewNamed(BasicGroupItemsHelper(), "admin.taghelpers.BasicGroupItemsHelper")
    initBasicGroupItemsHelper(result, hashMap, pageContext)

method create*(this: BasicGroupItemsHelper): string {.discardable.} =
        try:
            var success: string = BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: BasicGroupItemsHelper): string {.discardable.} =
        try:
            var success: string = BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop pricing tables"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: BasicGroupItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let basicGroupItemsEntity: BasicGroupItemsEntity = BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance()
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(basicGroupItemsEntity, this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: BasicGroupItemsHelper): string {.discardable.} =
        try:
            var success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(BasicGroupItemsEntityFactory.getInstance().getBasicGroupItemsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newBasicGroupItemsHelperHook2):
    newBasicGroupItemsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newBasicGroupItemsHelper(hashMap, pageContext)

