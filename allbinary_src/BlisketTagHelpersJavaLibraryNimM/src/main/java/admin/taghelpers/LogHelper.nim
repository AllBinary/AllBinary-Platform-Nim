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
    LogHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newLogHelper*(hashMap: HashMap, pageContext: PageContext): LogHelper
proc initLogHelper*(this: LogHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: LogHelper): string {.discardable.}
method create*(this: LogHelper): string {.discardable.}
method restore*(this: LogHelper): string {.discardable.}
method backup*(this: LogHelper): string {.discardable.}

import org/allbinary/data/tables/log/LogTableEntity as LogTableEntityModule
export LogTableEntityModule
import org/allbinary/data/tables/log/LogTableEntityFactory as LogTableEntityFactoryModule
export LogTableEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsLogHelper(this: LogHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initLogHelper*(this: LogHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsLogHelper()
        this.portion = newPortion(hashMap)

proc newLogHelper*(hashMap: HashMap, pageContext: PageContext): LogHelper =
    result = jnewNamed(LogHelper(), "admin.taghelpers.LogHelper")
    initLogHelper(result, hashMap, pageContext)

method drop*(this: LogHelper): string {.discardable.} =
        try:
            return LogTableEntityFactory.getInstance().getLogTableEntityInstance().dropTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop log table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: LogHelper): string {.discardable.} =
        try:
            return LogTableEntityFactory.getInstance().getLogTableEntityInstance().createTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create new log table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: LogHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let logTableEntity: LogTableEntity = LogTableEntityFactory.getInstance().getLogTableEntityInstance()
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(logTableEntity, this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: LogHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(LogTableEntityFactory.getInstance().getLogTableEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newLogHelperHook2):
    newLogHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newLogHelper(hashMap, pageContext)

