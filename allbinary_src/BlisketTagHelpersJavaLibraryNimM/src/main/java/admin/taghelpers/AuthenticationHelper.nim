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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    AuthenticationHelper* = ref object of TagHelper
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        authenticated*: string
        sessionUserName*: string
        role*: UserRole
        timeout*: string
        attemptsInteger*: int32

proc newAuthenticationHelper*(hashMap: HashMap, pageContext: PageContext): AuthenticationHelper
proc newAuthenticationHelper*(hashMap: HashMap, httpServletRequest: HttpServletRequest): AuthenticationHelper
proc initAuthenticationHelper*(this: AuthenticationHelper, hashMap: HashMap, pageContext: PageContext)
proc initAuthenticationHelper*(this: AuthenticationHelper, hashMap: HashMap, httpServletRequest: HttpServletRequest)
method getFormData*(this: AuthenticationHelper) {.base.}
method invalidateSession*(this: AuthenticationHelper): int32 {.base, discardable.}
method isSessionOld*(this: AuthenticationHelper): bool {.base, discardable.}
method isRarelyUsedSession*(this: AuthenticationHelper): bool {.base, discardable.}
method validRole*(this: AuthenticationHelper): string {.base, discardable.}
method invalidRole*(this: AuthenticationHelper): string {.base, discardable.}
method isAuthenticated*(this: AuthenticationHelper): bool {.base, discardable.}
method isAuthenticationSessionValid*(this: AuthenticationHelper, roles: BasicArrayList): bool {.base, discardable.}
method nextAttempt*(this: AuthenticationHelper) {.base.}
method processIfNewLogin*(this: AuthenticationHelper, userName: string, password: string): bool {.base, discardable.}
method processInvalidation*(this: AuthenticationHelper): bool {.base, discardable.}
method outputSessionInfo*(this: AuthenticationHelper): string {.base, discardable.}
method getRole*(this: AuthenticationHelper): UserRole {.base, discardable.}

import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule
import org/allbinary/business/user/role/UserRoleFactory as UserRoleFactoryModule
export UserRoleFactoryModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/data/tables/user/UserEntityInterface as UserEntityInterfaceModule
export UserEntityInterfaceModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/java/bool/BooleanUtil as BooleanUtilModule
export BooleanUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAuthenticationHelper(this: AuthenticationHelper) =
    this.logUtil = LogUtil.getInstance()
    
    this.authenticated = ""
    this.sessionUserName = ""
    
    this.timeout = ""
    this.attemptsInteger = 0
    discard

proc initAuthenticationHelper*(this: AuthenticationHelper, hashMap: HashMap, pageContext: PageContext) =
        initAuthenticationHelper(this, hashMap, HttpServletRequest(JObject(pageContext.getRequest())))

proc newAuthenticationHelper*(hashMap: HashMap, pageContext: PageContext): AuthenticationHelper =
    result = jnewNamed(AuthenticationHelper(), "admin.taghelpers.AuthenticationHelper")
    initAuthenticationHelper(result, hashMap, pageContext)

proc initAuthenticationHelper*(this: AuthenticationHelper, hashMap: HashMap, httpServletRequest: HttpServletRequest) =
        initTagHelper(this)
        this.initFieldsAuthenticationHelper()
        this.weblisketSession = newWeblisketSession(hashMap, httpServletRequest)
        this.getFormData()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
            this.logUtil.putF(this.outputSessionInfo(), this, this.commonStrings.CONSTRUCTOR)

proc newAuthenticationHelper*(hashMap: HashMap, httpServletRequest: HttpServletRequest): AuthenticationHelper =
    result = jnewNamed(AuthenticationHelper(), "admin.taghelpers.AuthenticationHelper")
    initAuthenticationHelper(result, hashMap, httpServletRequest)

method getFormData*(this: AuthenticationHelper) {.base.} =
        this.authenticated = this.weblisketSession.getAuthentication()
        this.sessionUserName = this.weblisketSession.getUserName()
        this.role = this.weblisketSession.getRole()
        this.attemptsInteger = this.weblisketSession.getAttempts()
        this.timeout = this.weblisketSession.getTimeout()

method invalidateSession*(this: AuthenticationHelper): int32 {.base, discardable.} =
        try:
            this.weblisketSession.clear()
            return TagSupport.EVAL_BODY_INCLUDE
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e)
            return nil

method isSessionOld*(this: AuthenticationHelper): bool {.base, discardable.} =
        if (not jIsNil(this.role)):
            var timeCreated: int64 = this.weblisketSession.getCreationTime()
            var sessionTimout: int64 = this.role.getSessionTimeout()
            var calendar: Calendar = Calendar.getInstance()
            var timeFirst: int64 = calendar.getTimeInMillis() -% sessionTimout
            if timeFirst > timeCreated:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Session Is Old - Timeout: ")
                    stringBuffer.appendlong(sessionTimout)
                    stringBuffer.append(" Eval: ")
                    stringBuffer.appendlong(timeFirst)
                    stringBuffer.append(" > ")
                    stringBuffer.appendlong(timeCreated)
                    this.logUtil.putF(stringBuffer.toString(), this, "isSessionOld()")
                return true
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                this.logUtil.putF("Role Is Not In Session", this, "isSessionOld()")
        return this.isRarelyUsedSession()

method isRarelyUsedSession*(this: AuthenticationHelper): bool {.base, discardable.} =
        if (not jIsNil(this.role)):
            var timeCreated: int64 = this.weblisketSession.getCreationTime()
            var lastAccess: int64 = this.weblisketSession.getLastAccessedTime()
            var inactivityAllowed: int64 = this.role.getSessionInactivityTimeout()
            var calendar: Calendar = Calendar.getInstance()
            var timeFirst: int64 = calendar.getTimeInMillis() -% lastAccess
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Session Is Rarely Used - Timeout: ")
                stringBuffer.appendlong(lastAccess)
                stringBuffer.append(" Eval: ")
                stringBuffer.appendlong(timeFirst)
                stringBuffer.append(" > ")
                stringBuffer.appendlong(inactivityAllowed)
                this.logUtil.putF(stringBuffer.toString(), this, "isRarelyUsedSession()")
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                this.logUtil.putF("Role Is Not In Session", this, "isRarelyUsedSession()")
        return false

method validRole*(this: AuthenticationHelper): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Trying New login<p/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set valid role"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validRole()", e)
            return error

method invalidRole*(this: AuthenticationHelper): string {.base, discardable.} =
        try:
            this.weblisketSession.setAuthenticated(false)
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Sorry your username and password is invalid on this page. ")
            stringBuffer.append("Trying New login<p/>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set role invalid"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidRole()", e)
            return error

method isAuthenticated*(this: AuthenticationHelper): bool {.base, discardable.} =
        if BooleanUtil.getInstance().getFromString(this.authenticated):
            return true
        else:
            return false

method isAuthenticationSessionValid*(this: AuthenticationHelper, roles: BasicArrayList): bool {.base, discardable.} =
        try:
            if (not jIsNil(this.role)):
                if this.isAuthenticated():
                    if (not jIsNil(this.sessionUserName)):
                        var basicUserRole: BasicUserRole = this.role.getBasicUserRole()
                        let basicUserRoleArray: JArray[JObject] = roles.toArray()
                        let size: int32 = basicUserRoleArray.length
                        block:
                            var index: int32 = 0
                            while index < size:
                                defer: index = index +% 1
                                var mustBeOfRole: BasicUserRole = BasicUserRole(JObject(basicUserRoleArray[index]))
                                if basicUserRole.equals(mustBeOfRole):
                                    if basicUserRole.equals(UserRoleFactory.getInstance().CUSTOMER):
                                        var userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
                                        var userInterface: UserInterface = userEntityInterface.getUser(this.sessionUserName)
                                        if (not userInterface.isSessionValid().booleanValue()):
                                            return false
                                    return true
                    return false
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                    this.logUtil.putF("Role Is Not In Session", this, "isAuthenticationSessionValid()")
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticatedSessionValid()", e)
            return false

method nextAttempt*(this: AuthenticationHelper) {.base.} =
        if (not jIsNil(this.attemptsInteger)) and this.attemptsInteger.intValue() > 0:
            this.weblisketSession.setAttempts(this.attemptsInteger.intValue() +% 1)
            discard
        else:
            this.weblisketSession.setAttempts(1)

method processIfNewLogin*(this: AuthenticationHelper, userName: string, password: string): bool {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.putF(jstr("Starting: ") & jstr(userName), this, "processIfNewLogin()")
            if (not jIsNil(userName)) and jCompareTo(userName, StringUtil.getInstance().EMPTY_STRING) != 0 and (not jIsNil(password)) and jCompareTo(password, StringUtil.getInstance().EMPTY_STRING) != 0:
                var login: string = ""
                var userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
                login = userEntityInterface.login(userName, password)
                if jCompareTo(login, GLOBALS2.LOGINSUCCESS) == 0:
                    var userInterface: UserInterface = userEntityInterface.getUser(userName)
                    if userInterface.isSessionValid().booleanValue():
                        this.weblisketSession.setAttempts(0)
                        return true
                this.nextAttempt()
                return false
            this.nextAttempt()
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e)
            return false

method processInvalidation*(this: AuthenticationHelper): bool {.base, discardable.} =
        try:
            if BooleanUtil.getInstance().getFromString(this.timeout):
                this.invalidateSession()
                return true
            block:
                this.weblisketSession.setTimeout(BooleanFactory.getInstance().TRUE_STRING)
                return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATIONERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processInvalidation()", e)
            return false

method outputSessionInfo*(this: AuthenticationHelper): string {.base, discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var timeCreated: int64 = this.weblisketSession.getCreationTime()
            var stringBuffer: StringMaker = newStringMaker()
            var lastAccess: int64 = this.weblisketSession.getLastAccessedTime()
            stringBuffer.append(jstr(jstr("Time Since Last Access: ") & jstr((calendar.getTimeInMillis() -% lastAccess))) & jstr("<br/>\n"))
            if (not jIsNil(this.role)):
                stringBuffer.append("Auth: ")
                stringBuffer.append(this.authenticated)
                stringBuffer.append(" UserName: ")
                stringBuffer.append(this.sessionUserName)
                stringBuffer.append(" Role: ")
                stringBuffer.append(this.role.toString())
                stringBuffer.append("<br/>\n")
                stringBuffer.append("Time Left: ")
                stringBuffer.appendlong(int64((this.role.getSessionTimeout() -% (calendar.getTimeInMillis() -% timeCreated))))
                stringBuffer.append("<br/>\n")
                stringBuffer.append("Inactivity Time Allowed: ")
                stringBuffer.appendlong(this.role.getSessionTimeout())
                stringBuffer.append("<br/>\n")
                stringBuffer.append("Inactivity Time Allowed: ")
                stringBuffer.appendlong(this.role.getSessionInactivityTimeout())
                stringBuffer.append("<br/>\n")
                discard
            else:
                stringBuffer.append("Role Is Not Set<br/>\n")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return "Error"

method getRole*(this: AuthenticationHelper): UserRole {.base, discardable.} =
        return this.role

when declared(newAuthenticationHelperHook2):
    newAuthenticationHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newAuthenticationHelper(hashMap, pageContext)

when declared(newAuthenticationHelperHook2):
    newAuthenticationHelperHook2 = proc (hashMap: HashMap, httpServletRequest: HttpServletRequest): TagHelper = newAuthenticationHelper(hashMap, httpServletRequest)

