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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import admin/taghelpers/TagHelper as TagHelperModule
export TagHelperModule

type
    AuthenticationRequestHelper* = ref object of TagHelper
        logUtil*: LogUtil
        abeClientInformation*: AbeClientInformationInterface
        weblisketSession*: WeblisketSession
        request*: HttpServletRequest

proc newAuthenticationRequestHelper*(hashMap: HashMap, pageContext: PageContext): AuthenticationRequestHelper
proc newAuthenticationRequestHelper*(hashMap: HashMap, httpServletRequest: HttpServletRequest): AuthenticationRequestHelper
proc initAuthenticationRequestHelper*(this: AuthenticationRequestHelper, hashMap: HashMap, pageContext: PageContext)
proc initAuthenticationRequestHelper*(this: AuthenticationRequestHelper, hashMap: HashMap, httpServletRequest: HttpServletRequest)
method generateNewPassword*(this: AuthenticationRequestHelper): string {.base, discardable.}
method newPassword*(this: AuthenticationRequestHelper): bool {.base, discardable.}
method changePassword*(this: AuthenticationRequestHelper): bool {.base, discardable.}
method isRoleValid*(this: AuthenticationRequestHelper, userName: string, password: string, roles: BasicArrayList): bool {.base, discardable.}

import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/password/Password as PasswordModule
export PasswordModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/data/tables/user/UserEntityInterface as UserEntityInterfaceModule
export UserEntityInterfaceModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/communication/smtp/email/NewPasswordEmail as NewPasswordEmailModule
export NewPasswordEmailModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAuthenticationRequestHelper(this: AuthenticationRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    
    
    discard

proc initAuthenticationRequestHelper*(this: AuthenticationRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initTagHelper(this)
        this.initFieldsAuthenticationRequestHelper()
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))

proc newAuthenticationRequestHelper*(hashMap: HashMap, pageContext: PageContext): AuthenticationRequestHelper =
    result = jnewNamed(AuthenticationRequestHelper(), "admin.taghelpers.AuthenticationRequestHelper")
    initAuthenticationRequestHelper(result, hashMap, pageContext)

proc initAuthenticationRequestHelper*(this: AuthenticationRequestHelper, hashMap: HashMap, httpServletRequest: HttpServletRequest) =
        initTagHelper(this)
        this.initFieldsAuthenticationRequestHelper()
        this.weblisketSession = newWeblisketSession(hashMap, httpServletRequest)
        this.request = httpServletRequest

proc newAuthenticationRequestHelper*(hashMap: HashMap, httpServletRequest: HttpServletRequest): AuthenticationRequestHelper =
    result = jnewNamed(AuthenticationRequestHelper(), "admin.taghelpers.AuthenticationRequestHelper")
    initAuthenticationRequestHelper(result, hashMap, httpServletRequest)

method generateNewPassword*(this: AuthenticationRequestHelper): string {.base, discardable.} =
        if (not jIsNil(this.weblisketSession)) and (not jIsNil(this.weblisketSession.getId())):
            var startIndex: int32 = this.weblisketSession.getId().length()
            if startIndex >= 8:
                return jSubstring(this.weblisketSession.getId(), startIndex -% 8)
            else:
                raise newJException("Exception", "Error Generating New Password")
        else:
            raise newJException("Exception", "No Session Available For Generating New Password")

method newPassword*(this: AuthenticationRequestHelper): bool {.base, discardable.} =
        try:
            var userName: string = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
            var email: string = this.request.getParameter(UserData.MAINEMAIL)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(jstr("Generating New Password For: ") & jstr(userName), this, "newPassword()")
            var userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
            var userInterface: UserInterface = userEntityInterface.getUser(userName)
            if userInterface.getMainEmail().compareTo(email) != 0:
                if (not jIsNil(userInterface.getSecondaryEmail())) and userInterface.getSecondaryEmail().compareTo(email) != 0:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                        this.logUtil.putF("Requested Email Is Not In User Profile", this, "newPassword()")
                    return false
            var newPassword: string = this.generateNewPassword()
            userInterface.setPassword(newPassword)
            var newPasswordHashMap: HashMap = userInterface.toPasswordHashMap()
            UserEntityFactory.getInstance().update(userName, newPasswordHashMap)
            newNewPasswordEmail(this.abeClientInformation, userInterface, newPassword).process()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(jstr("Generated New Password For: ") & jstr(userName), this, "newPassword()")
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "newPassword()", e)
            return false

method changePassword*(this: AuthenticationRequestHelper): bool {.base, discardable.} =
        try:
            var userName: string = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
            var passwordString: string = this.request.getParameter(WeblisketSessionData.REMOVABLEPASSWORD)
            var newPassword: string = this.request.getParameter(WeblisketSessionData.REMOVABLENEWPASSWORD)
            var newReenteredPassword: string = this.request.getParameter(WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF(jstr("Changing Password For User: ") & jstr(userName), this, "changePassword()")
            var password: Password = newPassword(newPassword)
            if (not password.isValid().booleanValue()):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF("New Password Is Not Valid", this, "changePassword()")
                return false
            if jCompareTo(newPassword, newReenteredPassword) != 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF("New Password Fields Do Not Match", this, "changePassword()")
                return false
            var sessionPassword: string = this.weblisketSession.getPassword()
            var userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
            var userInterface: UserInterface = userEntityInterface.getUser(userName)
            var login: string = userEntityInterface.login(userName, passwordString)
            if jCompareTo(login, GLOBALS2.LOGINSUCCESS) == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF("Authentication Successful", this, "changePassword()")
                var newPasswordHashMap: HashMap = password.toHashMap(nil)
                UserEntityFactory.getInstance().update(userName, newPasswordHashMap)
                newNewPasswordEmail(this.abeClientInformation, userInterface, newPassword).process()
                return true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                this.logUtil.putF("Authentication Failed", this, "changePassword()")
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put("Authentication Failed", this, "changePassword()", e)
            return false

method isRoleValid*(this: AuthenticationRequestHelper, userName: string, password: string, roles: BasicArrayList): bool {.base, discardable.} =
        try:
            var userEntityInterface: UserEntityInterface = UserEntityFactory.getInstance()
            var userInterface: UserInterface = userEntityInterface.getUser(userName)
            if (jIsNil(userInterface.getRole())):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                    this.logUtil.putF(jstr(jstr(jstr("Role is null: ") & jstr(userInterface.getRole())) & jstr(" Valid Roles: ")) & jstr(roles.toString()), this, "isRoleValid()")
                return false
            let basicUserRoleArray: JArray[JObject] = roles.toArray()
            let size: int32 = basicUserRoleArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var nextRole: BasicUserRole = BasicUserRole(JObject(basicUserRoleArray[index]))
                    if userInterface.getRole().getBasicUserRole().equals(nextRole):
                        userInterface.validateSession(WeblisketSessionInterface(JObject(this.weblisketSession)))
                        this.request.removeAttribute(WeblisketSessionData.REMOVABLEUSERNAME)
                        this.request.removeAttribute(WeblisketSessionData.REMOVABLEPASSWORD)
                        return true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Role is not valid: ")
                stringBuffer.append(userInterface.getRole().toString())
                stringBuffer.append(" Valid Roles: ")
                stringBuffer.append(roles.toString())
                this.logUtil.putF(stringBuffer.toString(), this, "isRoleValid()")
            return false
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e)
            return false

when declared(newAuthenticationRequestHelperHook2):
    newAuthenticationRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): TagHelper = newAuthenticationRequestHelper(hashMap, pageContext)

when declared(newAuthenticationRequestHelperHook2):
    newAuthenticationRequestHelperHook2 = proc (hashMap: HashMap, httpServletRequest: HttpServletRequest): TagHelper = newAuthenticationRequestHelper(hashMap, httpServletRequest)

