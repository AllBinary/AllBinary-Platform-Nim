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
    CustomItemsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newCustomItemsHelper*(hashMap: HashMap, pageContext: PageContext): CustomItemsHelper
proc initCustomItemsHelper*(this: CustomItemsHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: CustomItemsHelper): string {.discardable.}
method drop*(this: CustomItemsHelper): string {.discardable.}
method restore*(this: CustomItemsHelper): string {.discardable.}
method backup*(this: CustomItemsHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/item/customs/CustomItemsEntityFactory as CustomItemsEntityFactoryModule
export CustomItemsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomItemsHelper(this: CustomItemsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCustomItemsHelper*(this: CustomItemsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsCustomItemsHelper()
        this.portion = newPortion(hashMap)

proc newCustomItemsHelper*(hashMap: HashMap, pageContext: PageContext): CustomItemsHelper =
    result = jnewNamed(CustomItemsHelper(), "admin.taghelpers.CustomItemsHelper")
    initCustomItemsHelper(result, hashMap, pageContext)

method create*(this: CustomItemsHelper): string {.discardable.} =
        try:
            var success: string = CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: CustomItemsHelper): string {.discardable.} =
        try:
            var success: string = CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop pricing tables"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: CustomItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: CustomItemsHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(CustomItemsEntityFactory.getInstance().getCustomItemsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newCustomItemsHelperHook2):
    newCustomItemsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newCustomItemsHelper(hashMap, pageContext)

