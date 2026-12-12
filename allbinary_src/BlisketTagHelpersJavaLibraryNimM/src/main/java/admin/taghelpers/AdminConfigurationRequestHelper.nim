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
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    AdminConfigurationRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        request*: HttpServletRequest

proc newAdminConfigurationRequestHelper*(hashMap: HashMap, pageContext: PageContext): AdminConfigurationRequestHelper
proc initAdminConfigurationRequestHelper*(this: AdminConfigurationRequestHelper, hashMap: HashMap, pageContext: PageContext)
method insert*(this: AdminConfigurationRequestHelper): string {.discardable.}
method delete*(this: AdminConfigurationRequestHelper): string {.discardable.}
method update*(this: AdminConfigurationRequestHelper): string {.discardable.}

import org/allbinary/business/user/modules/admin/configuration/AdminConfiguration as AdminConfigurationModule
export AdminConfigurationModule
import org/allbinary/business/user/modules/admin/configuration/AdminConfigurationInterface as AdminConfigurationInterfaceModule
export AdminConfigurationInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAdminConfigurationRequestHelper(this: AdminConfigurationRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initAdminConfigurationRequestHelper*(this: AdminConfigurationRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsAdminConfigurationRequestHelper()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))

proc newAdminConfigurationRequestHelper*(hashMap: HashMap, pageContext: PageContext): AdminConfigurationRequestHelper =
    result = jnewNamed(AdminConfigurationRequestHelper(), "admin.taghelpers.AdminConfigurationRequestHelper")
    initAdminConfigurationRequestHelper(result, hashMap, pageContext)

method insert*(this: AdminConfigurationRequestHelper): string {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(this.commonStrings.START, this, "insert()")
            var success: string = "Successfully inserted AdminConfiguration"
            var adminConfigurationInterface: AdminConfigurationInterface = AdminConfigurationInterface(JObject(newAdminConfiguration(this.request)))
            adminConfigurationInterface.write()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to created AdminConfiguration"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: AdminConfigurationRequestHelper): string {.discardable.} =
        try:
            var success: string = "Successfully deleted AdminConfiguration"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: AdminConfigurationRequestHelper): string {.discardable.} =
        try:
            var success: string = "Updated AdminConfiguration Successful"
            var adminConfigurationInterface: AdminConfigurationInterface = AdminConfigurationInterface(JObject(newAdminConfiguration(this.request)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newAdminConfigurationRequestHelperHook2):
    newAdminConfigurationRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newAdminConfigurationRequestHelper(hashMap, pageContext)

