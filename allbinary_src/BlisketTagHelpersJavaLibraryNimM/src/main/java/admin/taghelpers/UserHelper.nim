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
import admin/taghelpers/Table as TableModule
export TableModule

type
    UserHelper* = ref object of Table
        logUtil*: LogUtil
        hashMap*: HashMap
        pageContext*: PageContext
        request*: HttpServletRequest
        path*: string
        portion*: Portion

proc newUserHelper*(hashMap: HashMap, pageContext: PageContext): UserHelper
proc initUserHelper*(this: UserHelper, hashMap: HashMap, pageContext: PageContext)
method delete*(this: UserHelper): string {.discardable.}
method insert*(this: UserHelper): string {.discardable.}
method update*(this: UserHelper): string {.discardable.}
method drop*(this: UserHelper): string {.discardable.}
method create*(this: UserHelper): string {.discardable.}
method restore*(this: UserHelper): string {.discardable.}
method backup*(this: UserHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/NewUserFactory as NewUserFactoryModule
export NewUserFactoryModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/username/UserName as UserNameModule
export UserNameModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUserHelper(this: UserHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    discard

proc initUserHelper*(this: UserHelper, hashMap: HashMap, pageContext: PageContext) =
        initTable(this)
        this.initFieldsUserHelper()
        this.hashMap = hashMap
        this.pageContext = pageContext
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.path = jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        this.portion = newPortion(hashMap)

proc newUserHelper*(hashMap: HashMap, pageContext: PageContext): UserHelper =
    result = jnewNamed(UserHelper(), "admin.taghelpers.UserHelper")
    initUserHelper(result, hashMap, pageContext)

method delete*(this: UserHelper): string {.discardable.} =
        try:
            var requestHashMap: HashMap = newRequestParams(this.request).toHashMap()
            var userName: UserName = newUserName(requestHashMap)
            UserEntityFactory.getInstance().deleteWhere(UserData.USERNAME, userName.get())
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Successfully Removed the user with ")
            stringBuffer.append(UserData.USERNAME)
            stringBuffer.append("=")
            stringBuffer.append(userName.get())
            stringBuffer.append(" from to the user table")
            var success: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to remove user with ") & jstr(UserData.USERNAME)) & jstr(" from User table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method insert*(this: UserHelper): string {.discardable.} =
        try:
            var userInterface: UserInterface = NewUserFactory.getInstance(this.request, this.hashMap)
            var enable: string = jCastString(this.hashMap.get(EntryData.getInstance().ENABLE))
            if (not StringValidationUtil.getInstance().isEmpty(enable)):
                userInterface.setEnable(enable)
            var values: BasicArrayList = userInterface.toVector()
            UserEntityFactory.getInstance().insert(values)
            var success: string = "New User Successfully added to the Users Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "add()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add User"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e)
            return error

method update*(this: UserHelper): string {.discardable.} =
        try:
            var user: UserInterface = NewUserFactory.getInstance(this.request, this.hashMap)
            var values: HashMap = user.toHashMap()
            UserEntityFactory.getInstance().update(user.getUserName(), values)
            var success: string = "New User Successfully added to the Users Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add User"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method drop*(this: UserHelper): string {.discardable.} =
        try:
            var success: string = UserEntityFactory.getInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop user table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: UserHelper): string {.discardable.} =
        try:
            var success: string = UserEntityFactory.getInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create user table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: UserHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(UserEntityFactory.getInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: UserHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(UserEntityFactory.getInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newUserHelperHook2):
    newUserHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): Table = newUserHelper(hashMap, pageContext)

