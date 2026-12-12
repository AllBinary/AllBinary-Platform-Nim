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
    AdminConfigurationHelper* = ref object of BasicTable
        logUtil*: LogUtil

proc newAdminConfigurationHelper*(hashMap: HashMap, pageContext: PageContext): AdminConfigurationHelper
proc initAdminConfigurationHelper*(this: AdminConfigurationHelper, hashMap: HashMap, pageContext: PageContext)
method create*(this: AdminConfigurationHelper): string {.discardable.}
method drop*(this: AdminConfigurationHelper): string {.discardable.}
method restore*(this: AdminConfigurationHelper): string {.discardable.}
method backup*(this: AdminConfigurationHelper): string {.discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAdminConfigurationHelper(this: AdminConfigurationHelper) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initAdminConfigurationHelper*(this: AdminConfigurationHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsAdminConfigurationHelper()
        discard

proc newAdminConfigurationHelper*(hashMap: HashMap, pageContext: PageContext): AdminConfigurationHelper =
    result = jnewNamed(AdminConfigurationHelper(), "admin.taghelpers.AdminConfigurationHelper")
    initAdminConfigurationHelper(result, hashMap, pageContext)

method create*(this: AdminConfigurationHelper): string {.discardable.} =
        try:
            var success: string = "No Imp"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method drop*(this: AdminConfigurationHelper): string {.discardable.} =
        try:
            var success: string = "No Imp"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method restore*(this: AdminConfigurationHelper): string {.discardable.} =
        try:
            var success: string = "No Imp"
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: AdminConfigurationHelper): string {.discardable.} =
        try:
            var success: string = "Backup Successful"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newAdminConfigurationHelperHook2):
    newAdminConfigurationHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newAdminConfigurationHelper(hashMap, pageContext)

