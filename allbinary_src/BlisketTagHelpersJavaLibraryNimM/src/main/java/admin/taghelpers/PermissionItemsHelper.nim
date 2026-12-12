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
    PermissionItemsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newPermissionItemsHelper*(hashMap: HashMap, pageContext: PageContext): PermissionItemsHelper
proc initPermissionItemsHelper*(this: PermissionItemsHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: PermissionItemsHelper): string {.discardable.}
method drop*(this: PermissionItemsHelper): string {.discardable.}
method restore*(this: PermissionItemsHelper): string {.discardable.}
method backup*(this: PermissionItemsHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/item/permissions/PermissionItemsEntityFactory as PermissionItemsEntityFactoryModule
export PermissionItemsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPermissionItemsHelper(this: PermissionItemsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPermissionItemsHelper*(this: PermissionItemsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsPermissionItemsHelper()
        this.portion = newPortion(hashMap)

proc newPermissionItemsHelper*(hashMap: HashMap, pageContext: PageContext): PermissionItemsHelper =
    result = jnewNamed(PermissionItemsHelper(), "admin.taghelpers.PermissionItemsHelper")
    initPermissionItemsHelper(result, hashMap, pageContext)

method create*(this: PermissionItemsHelper): string {.discardable.} =
        try:
            var success: string = PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: PermissionItemsHelper): string {.discardable.} =
        try:
            var success: string = PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop pricing tables"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: PermissionItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: PermissionItemsHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(PermissionItemsEntityFactory.getInstance().getPermissionItemsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newPermissionItemsHelperHook2):
    newPermissionItemsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newPermissionItemsHelper(hashMap, pageContext)

