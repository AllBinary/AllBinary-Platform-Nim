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
    WorkFlowHelper* = ref object of BasicTable
        logUtil*: LogUtil
        hashMap*: HashMap
        pageContext*: PageContext
        portion*: Portion

proc newWorkFlowHelper*(hashMap: HashMap, pageContext: PageContext): WorkFlowHelper
proc initWorkFlowHelper*(this: WorkFlowHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: WorkFlowHelper): string {.discardable.}
method create*(this: WorkFlowHelper): string {.discardable.}
method restore*(this: WorkFlowHelper): string {.discardable.}
method backup*(this: WorkFlowHelper): string {.discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsWorkFlowHelper(this: WorkFlowHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initWorkFlowHelper*(this: WorkFlowHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsWorkFlowHelper()
        this.hashMap = hashMap
        this.pageContext = pageContext
        this.portion = newPortion(hashMap)

proc newWorkFlowHelper*(hashMap: HashMap, pageContext: PageContext): WorkFlowHelper =
    result = jnewNamed(WorkFlowHelper(), "admin.taghelpers.WorkFlowHelper")
    initWorkFlowHelper(result, hashMap, pageContext)

method drop*(this: WorkFlowHelper): string {.discardable.} =
        try:
            return WorkFlowEntityFactory.getInstance().create2().dropTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop view info table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: WorkFlowHelper): string {.discardable.} =
        try:
            return WorkFlowEntityFactory.getInstance().create2().createTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create workflow table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: WorkFlowHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(WorkFlowEntityFactory.getInstance().create2(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: WorkFlowHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(WorkFlowEntityFactory.getInstance().create2())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newWorkFlowHelperHook2):
    newWorkFlowHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newWorkFlowHelper(hashMap, pageContext)

