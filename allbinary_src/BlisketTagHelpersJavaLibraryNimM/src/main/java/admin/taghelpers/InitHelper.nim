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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    InitHelper* = ref object of BasicTable
        logUtil*: LogUtil

proc newInitHelper*(hashMap: HashMap, pageContext: PageContext): InitHelper
proc initInitHelper*(this: InitHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: InitHelper): string {.discardable.}
method create*(this: InitHelper): string {.discardable.}
method view*(this: InitHelper): string {.base, discardable.}
method restore*(this: InitHelper): string {.discardable.}
method backup*(this: InitHelper): string {.discardable.}

import org/allbinary/business/init/InitInfoEntity as InitInfoEntityModule
export InitInfoEntityModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsInitHelper(this: InitHelper) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initInitHelper*(this: InitHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsInitHelper()
        discard

proc newInitHelper*(hashMap: HashMap, pageContext: PageContext): InitHelper =
    result = jnewNamed(InitHelper(), "admin.taghelpers.InitHelper")
    initInitHelper(result, hashMap, pageContext)

method drop*(this: InitHelper): string {.discardable.} =
        try:
            if newInitInfoEntity().dropTable():
                return "Table Dropped Successfully"
            else:
                return "Failed To Drop Table"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop log table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: InitHelper): string {.discardable.} =
        try:
            return newInitInfoEntity().createTable()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create new log table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method view*(this: InitHelper): string {.base, discardable.} =
        try:
            var success: string = "Fix Me"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "view()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to view Log table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e)
            return error

method restore*(this: InitHelper): string {.discardable.} =
        try:
            var success: string = "Restore Successful"
            var jresult: string = "Fix Me"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: InitHelper): string {.discardable.} =
        try:
            var success: string = "Restore Successful"
            var jresult: string = "Fix Me"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newInitHelperHook2):
    newInitHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newInitHelper(hashMap, pageContext)

