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
    DownloadItemsHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newDownloadItemsHelper*(hashMap: HashMap, pageContext: PageContext): DownloadItemsHelper
proc initDownloadItemsHelper*(this: DownloadItemsHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: DownloadItemsHelper): string {.discardable.}
method drop*(this: DownloadItemsHelper): string {.discardable.}
method restore*(this: DownloadItemsHelper): string {.discardable.}
method backup*(this: DownloadItemsHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/item/downloads/DownloadItemsEntityFactory as DownloadItemsEntityFactoryModule
export DownloadItemsEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDownloadItemsHelper(this: DownloadItemsHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initDownloadItemsHelper*(this: DownloadItemsHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsDownloadItemsHelper()
        this.portion = newPortion(hashMap)

proc newDownloadItemsHelper*(hashMap: HashMap, pageContext: PageContext): DownloadItemsHelper =
    result = jnewNamed(DownloadItemsHelper(), "admin.taghelpers.DownloadItemsHelper")
    initDownloadItemsHelper(result, hashMap, pageContext)

method create*(this: DownloadItemsHelper): string {.discardable.} =
        try:
            var success: string = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: DownloadItemsHelper): string {.discardable.} =
        try:
            var success: string = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop pricing tables"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: DownloadItemsHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: DownloadItemsHelper): string {.discardable.} =
        try:
            var success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newDownloadItemsHelperHook2):
    newDownloadItemsHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newDownloadItemsHelper(hashMap, pageContext)

