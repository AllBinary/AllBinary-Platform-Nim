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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule
import org/allbinary/logic/communication/http/request/session/BasicWeblisketSession as BasicWeblisketSessionModule
export BasicWeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    FileAuthenticationTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        attemptsInteger*: int32
        weblisketSession*: BasicWeblisketSession
        request*: HttpServletRequest
        command*: string
        userName*: string
        password*: string
        newPassword*: string
        authenticated*: string
        sessionUserName*: string
        role*: BasicUserRole
        timeout*: string
        roles*: BasicArrayList

proc newFileAuthenticationTag*(): FileAuthenticationTag
proc initFileAuthenticationTag*(this: FileAuthenticationTag)
method setCommand*(this: FileAuthenticationTag, command: string)
method setUserName*(this: FileAuthenticationTag, userName: string)
method setPassword*(this: FileAuthenticationTag, value: string)
method setNewPassword*(this: FileAuthenticationTag, value: string)
method setRoles*(this: FileAuthenticationTag, values: BasicArrayList)
method makeSessionValid*(this: FileAuthenticationTag, storedRole: BasicUserRole, userName: string)
method getFormData*(this: FileAuthenticationTag)
method nextAttempt*(this: FileAuthenticationTag)
method changePassword*(this: FileAuthenticationTag): bool {.discardable.}
method invalidateSession*(this: FileAuthenticationTag): int32 {.discardable.}
method isSessionOld*(this: FileAuthenticationTag): bool {.discardable.}
method isRarelyUsedSession*(this: FileAuthenticationTag): bool {.discardable.}
method isRoleValid*(this: FileAuthenticationTag): bool {.discardable.}
method validRole*(this: FileAuthenticationTag): string {.discardable.}
method invalidRole*(this: FileAuthenticationTag): string {.discardable.}
method isAuthenticationSessionValid*(this: FileAuthenticationTag): bool {.discardable.}
method processIfNewLogin*(this: FileAuthenticationTag): bool {.discardable.}
method processInvalidation*(this: FileAuthenticationTag): bool {.discardable.}
method doStartTag*(this: FileAuthenticationTag): int32 {.discardable.}

import org/allbinary/business/init/InstallerInfo as InstallerInfoModule
export InstallerInfoModule
import org/allbinary/business/user/role/BasicUserRoleFactory as BasicUserRoleFactoryModule
export BasicUserRoleFactoryModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/java/bool/BooleanUtil as BooleanUtilModule
export BooleanUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsFileAuthenticationTag(this: FileAuthenticationTag) =
    this.logUtil = LogUtil.getInstance()
    this.attemptsInteger = 0
    
    
    this.command = ""
    this.userName = ""
    this.password = ""
    this.newPassword = ""
    this.authenticated = ""
    this.sessionUserName = ""
    
    this.timeout = ""
    
    discard

proc initFileAuthenticationTag*(this: FileAuthenticationTag) =
        initCustomTagSupport(this)
        this.initFieldsFileAuthenticationTag()
        discard

proc newFileAuthenticationTag*(): FileAuthenticationTag =
    result = jnewNamed(FileAuthenticationTag(), "admin.tags.FileAuthenticationTag")
    initFileAuthenticationTag(result)

method setCommand*(this: FileAuthenticationTag, command: string) =
        this.command = command

method setUserName*(this: FileAuthenticationTag, userName: string) =
        this.userName = userName

method setPassword*(this: FileAuthenticationTag, value: string) =
        this.password = value

method setNewPassword*(this: FileAuthenticationTag, value: string) =
        this.newPassword = value

method setRoles*(this: FileAuthenticationTag, values: BasicArrayList) =
        this.roles = values

method makeSessionValid*(this: FileAuthenticationTag, storedRole: BasicUserRole, userName: string) =
        this.weblisketSession.setAuthenticated()
        this.weblisketSession.setRole(storedRole)
        this.weblisketSession.setUserName(userName)
        this.request.removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME)
        this.request.removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD)

method getFormData*(this: FileAuthenticationTag) =
        this.authenticated = this.weblisketSession.getAuthentication()
        this.sessionUserName = this.weblisketSession.getUserName()
        this.role = this.weblisketSession.getRole()
        this.attemptsInteger = this.weblisketSession.getAttempts()
        this.timeout = this.weblisketSession.getTimeout()

method nextAttempt*(this: FileAuthenticationTag) =
        if (not jIsNil(this.attemptsInteger)) and this.attemptsInteger.intValue() > 0:
            this.weblisketSession.setAttempts(this.attemptsInteger.intValue() +% 1)
            discard
        else:
            this.weblisketSession.setAttempts(1)

method changePassword*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
            var userName: string = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
            var password: string = this.request.getParameter(WeblisketSessionData.REMOVABLEPASSWORD)
            var newPassword: string = this.request.getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD)
            var newReenteredPassword: string = this.request.getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
            if jCompareTo(newPassword, newReenteredPassword) != 0:
                return false
            var installerInfo: InstallerInfo = newInstallerInfo()
            if installerInfo.isValid(userName, password):
                installerInfo.setPassword(newPassword)
                installerInfo.write()
                this.weblisketSession.setUserName(userName)
                this.weblisketSession.setPassword(newPassword)
                return true
            return false
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e)
                return false

method invalidateSession*(this: FileAuthenticationTag): int32 {.discardable.} =
        try:
            this.weblisketSession.clear()
            return TagSupport.EVAL_BODY_INCLUDE.intValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e)
            return TagSupport.SKIP_BODY

method isSessionOld*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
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
                    return true.booleanValue()
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                    this.logUtil.putF("Role Is Not In Session", this, "isSessionOld()")
            return this.isRarelyUsedSession().booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSessionOld()", e)
            return false

method isRarelyUsedSession*(this: FileAuthenticationTag): bool {.discardable.} =
        if (not jIsNil(this.role)):
            var timeCreated: int64 = this.weblisketSession.getCreationTime()
            var lastAccess: int64 = this.weblisketSession.getLastAccessedTime()
            var timePassed: int64 = this.role.getSessionInactivityTimeout()
            var calendar: Calendar = Calendar.getInstance()
            var timeFirst: int64 = calendar.getTimeInMillis() -% lastAccess
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Session Is Rarely Used - Timeout: ")
                stringBuffer.appendlong(lastAccess)
                stringBuffer.append(" Eval: ")
                stringBuffer.appendlong(timeFirst)
                stringBuffer.append(" > ")
                stringBuffer.appendlong(timePassed)
                this.logUtil.putF(stringBuffer.toString(), this, "isRarelyUsedSession()")
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().AUTHENTICATION):
                this.logUtil.putF("Role Is Not In Session", this, "isRarelyUsedSession()")
        return false

method isRoleValid*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
            this.makeSessionValid(BasicUserRoleFactory.getInstance().INSTALLER, this.userName)
            return true.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e)
            return false

method validRole*(this: FileAuthenticationTag): string {.discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Trying New login<p>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set valid role"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "validRole()", e)
            return error

method invalidRole*(this: FileAuthenticationTag): string {.discardable.} =
        try:
            this.weblisketSession.setAuthenticated(false)
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Sorry your username and password is invalid on this page.")
            stringBuffer.append("Trying New login<p>")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set role invalid"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidRole()", e)
            return error

method isAuthenticationSessionValid*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
            if BooleanUtil.getInstance().getFromString(this.authenticated):
                let size: int32 = this.roles.size()
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        var mustBeOfRole: BasicUserRole = BasicUserRole(JObject(this.roles.get(index)))
                        if (not jIsNil(this.sessionUserName)) and this.role.equals(mustBeOfRole):
                            return true.booleanValue()
                return false.booleanValue()
            return false.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e)
            return false

method processIfNewLogin*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.putF(jstr(jstr(jstr("Starting for User: ") & jstr(this.userName)) & jstr(" Attempt: ")) & jstr(this.weblisketSession.getAttempts()), this, "processIfNewLogin()")
            if (not jIsNil(this.userName)) and jCompareTo(this.userName, StringUtil.getInstance().EMPTY_STRING) != 0 and (not jIsNil(this.password)) and jCompareTo(this.password, StringUtil.getInstance().EMPTY_STRING) != 0:
                var login: string = ""
                var installerInfo: InstallerInfo = newInstallerInfo()
                if installerInfo.isValid(this.userName, this.password):
                    login = GLOBALS2.LOGINSUCCESS
                    discard
                else:
                    login = GLOBALS2.LOGINFAILED
                if jCompareTo(login, GLOBALS2.LOGINSUCCESS) == 0:
                    this.weblisketSession.setAttempts(0)
                    return true.booleanValue()
                this.nextAttempt()
                return false.booleanValue()
            this.nextAttempt()
            return false.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e)
            return false

method processInvalidation*(this: FileAuthenticationTag): bool {.discardable.} =
        try:
            if BooleanUtil.getInstance().getFromString(this.timeout):
                this.invalidateSession()
                return true.booleanValue()
            block:
                this.weblisketSession.setTimeout(BooleanFactory.getInstance().TRUE_STRING)
                return false.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e)
            return false

method doStartTag*(this: FileAuthenticationTag): int32 {.discardable.} =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            this.request = HttpServletRequest(JObject(this.pageContext.getRequest()))
            this.weblisketSession = newBasicWeblisketSession(this.pageContext)
            this.getFormData()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtil.putF("Started", this, this.tagStrings.DO_START_TAG)
            if (not jIsNil(this.command)):
                if jCompareTo(this.command, GLOBALS2.CHANGEPASSWORD) == 0:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        this.logUtil.putF("Change Password", this, this.tagStrings.DO_START_TAG)
                    if (not this.changePassword()):
                        this.pageContext.getOut().print("Password Change Attempt Failed.<p>")
                        return CustomTagSupport.EVAL_BODY_INCLUDE
                    else:
                        this.pageContext.getOut().print("Password Changed Successfully.<p>")
                        return CustomTagSupport.SKIP_BODY
                elif jCompareTo(this.command, WeblisketSessionData.INVALIDATESESSION) == 0:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        this.logUtil.putF("INVALIDATESESSION", this, this.tagStrings.DO_START_TAG)
                    return this.invalidateSession()
                else:
                    if this.isSessionOld():
                        if this.processInvalidation():
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                                this.logUtil.putF("Processing Invalidation", this, this.tagStrings.DO_START_TAG)
                            this.pageContext.getOut().print("Please login again.<p>")
                            if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                                return TagSupport.SKIP_BODY
                            else:
                                return TagSupport.EVAL_BODY_INCLUDE
                        else:
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                                this.logUtil.putF("Preparing session for invalidation", this, this.tagStrings.DO_START_TAG)
                            if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                                return TagSupport.SKIP_BODY
                            else:
                                return TagSupport.EVAL_BODY_INCLUDE
                    if ((jIsNil(this.userName)) or jCompareTo(this.userName, stringUtil.EMPTY_STRING) == 0) and ((jIsNil(this.password)) or jCompareTo(this.password, stringUtil.EMPTY_STRING) == 0) and (not jIsNil(this.roles)) and this.isAuthenticationSessionValid():
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                            this.logUtil.putF("Authenticated session is valid", this, this.tagStrings.DO_START_TAG)
                        if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                            return TagSupport.EVAL_BODY_INCLUDE
                        else:
                            return TagSupport.SKIP_BODY
                    if (not jIsNil(this.userName)) and (not jIsNil(this.password)) and this.processIfNewLogin():
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                            this.logUtil.putF("Processing new login.", this, this.tagStrings.DO_START_TAG)
                        if this.isRoleValid():
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                                this.logUtil.putF("Role is valid - Processing new login", this, this.tagStrings.DO_START_TAG)
                            this.pageContext.getOut().print(this.validRole())
                            if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                                return CustomTagSupport.EVAL_BODY_INCLUDE
                            else:
                                return CustomTagSupport.SKIP_BODY
                        else:
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                                this.logUtil.putF("Role is not valid - Processing new login", this, this.tagStrings.DO_START_TAG)
                            this.pageContext.getOut().print(this.invalidRole())
                            if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                                return CustomTagSupport.SKIP_BODY
                            else:
                                return CustomTagSupport.EVAL_BODY_INCLUDE
                    else:
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                            this.logUtil.putF("Invalid Login", this, this.tagStrings.DO_START_TAG)
                        if (not jIsNil(this.userName)) and jCompareTo(this.userName, StringUtil.getInstance().EMPTY_STRING) != 0 and (not jIsNil(this.password)) and jCompareTo(this.password, StringUtil.getInstance().EMPTY_STRING) != 0:
                            this.pageContext.getOut().print("Sorry your username and/or password is invalid.<p>")
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        var stringBuffer: StringMaker = newStringMaker()
                        stringBuffer.append("Major authentication error - userName: ")
                        stringBuffer.append(this.userName)
                        stringBuffer.append(" Password: ")
                        stringBuffer.append(this.password)
                        stringBuffer.append(" Command: ")
                        stringBuffer.append(this.command)
                        this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
                    if jCompareTo(this.command, GLOBALS2.PROCESSBODYIFAUTHENTICATED) == 0:
                        return TagSupport.SKIP_BODY
                    else:
                        return TagSupport.EVAL_BODY_INCLUDE
            return CustomTagSupport.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return CustomTagSupport.SKIP_BODY

when declared(newFileAuthenticationTagHook0):
    newFileAuthenticationTagHook0 = proc (): CustomTagSupport = newFileAuthenticationTag()

