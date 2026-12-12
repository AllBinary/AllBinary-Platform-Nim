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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/AuthenticationHelper as AuthenticationHelperModule
export AuthenticationHelperModule

type
    AuthenticationHelperUtil* = ref object of JObject
        logUtil*: LogUtil

proc newAuthenticationHelperUtil*(): AuthenticationHelperUtil
proc getInstance*(t: typedesc[AuthenticationHelperUtil]): AuthenticationHelperUtil {.discardable.}
method isAuthorized*(this: AuthenticationHelperUtil, authenticationHelper: AuthenticationHelper, filePath: string): bool {.base, discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/role/BasicUserRole as BasicUserRoleModule
export BasicUserRoleModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/file/upload/HttpFilePermissions as HttpFilePermissionsModule
export HttpFilePermissionsModule
import org/allbinary/logic/communication/http/request/HttpRequestUtil as HttpRequestUtilModule
export HttpRequestUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var AuthenticationHelperUtil_instanceValue: AuthenticationHelperUtil
var AuthenticationHelperUtil_instanceSet = false
var AuthenticationHelperUtil_instanceFailed = false
proc instance*(t: typedesc[AuthenticationHelperUtil]): AuthenticationHelperUtil =
    if not AuthenticationHelperUtil_instanceSet:
        AuthenticationHelperUtil_instanceSet = true
        try:
            AuthenticationHelperUtil_instanceValue = newAuthenticationHelperUtil()
        except JException:
            AuthenticationHelperUtil_instanceFailed = true
            raise
    elif AuthenticationHelperUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AuthenticationHelperUtil")
    AuthenticationHelperUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsAuthenticationHelperUtil(this: AuthenticationHelperUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initAuthenticationHelperUtil*(this: AuthenticationHelperUtil) =
    this.initFieldsAuthenticationHelperUtil()

proc newAuthenticationHelperUtil*(): AuthenticationHelperUtil =
    result = jnewNamed(AuthenticationHelperUtil(), "admin.taghelpers.AuthenticationHelperUtil")
    initAuthenticationHelperUtil(result)

proc getInstance*(t: typedesc[AuthenticationHelperUtil]): AuthenticationHelperUtil {.discardable.} =
        return AuthenticationHelperUtil.instance

method isAuthorized*(this: AuthenticationHelperUtil, authenticationHelper: AuthenticationHelper, filePath: string): bool {.base, discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
            this.logUtil.putF(jstr(CommonLabels.getInstance().START) & jstr(filePath), this, "isAuthorized()")
        var endIndex: int32 = HttpRequestUtil.getInstance().getLastSeparatorIndex(filePath)
        var fullPath: AbPath = newAbPath(jstr(URLGLOBALS.getWebappPath()) & jstr(jSubstring(filePath, 0, endIndex)), StringUtil.getInstance().EMPTY_STRING)
        var downloadFilePermissions: HttpFilePermissions = newHttpFilePermissions(fullPath)
        var userRoles: BasicArrayList = downloadFilePermissions.getUserRoles()
        var userRole: UserRole = authenticationHelper.getRole()
        var basicUserRole: BasicUserRole = userRole.getBasicUserRole()
        if userRoles.contains(basicUserRole):
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF("Authorized", this, "isAuthorized()")
            return true
        else:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("Not Authorized: ") & jstr(basicUserRole.toString()), this, "isAuthorized()")
            return false

when defined(jStaticCheck):
    proc jStaticCheckAuthenticationHelperUtil() {.used.} =
        discard AuthenticationHelperUtil.getInstance()
        discard AuthenticationHelperUtil.instance


when defined(jClinits):
    proc jclinitAuthenticationHelperUtil*() =
        discard AuthenticationHelperUtil.instance


