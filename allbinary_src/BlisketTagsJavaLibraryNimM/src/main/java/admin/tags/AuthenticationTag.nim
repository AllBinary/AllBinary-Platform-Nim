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
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    AuthenticationTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        command*: string
        userName*: string
        password*: string
        newPassword*: string
        roles*: BasicArrayList
        propertiesHashMap*: HashMap

proc newAuthenticationTag*(): AuthenticationTag
proc initAuthenticationTag*(this: AuthenticationTag)
method setCommand*(this: AuthenticationTag, command: string)
method setUserName*(this: AuthenticationTag, userName: string)
method setPassword*(this: AuthenticationTag, value: string)
method setNewPassword*(this: AuthenticationTag, value: string)
method setRoles*(this: AuthenticationTag, values: BasicArrayList)
method changePassword*(this: AuthenticationTag): bool {.discardable.}
method newPassword*(this: AuthenticationTag): bool {.discardable.}
method invalidateSession*(this: AuthenticationTag): int32 {.discardable.}
method isSessionOld*(this: AuthenticationTag): bool {.discardable.}
method isRoleValid*(this: AuthenticationTag): bool {.discardable.}
method validRole*(this: AuthenticationTag): string {.discardable.}
method invalidRole*(this: AuthenticationTag): string {.discardable.}
method isAuthenticationSessionValid*(this: AuthenticationTag): bool {.discardable.}
method processIfNewLogin*(this: AuthenticationTag): bool {.discardable.}
method processInvalidation*(this: AuthenticationTag): bool {.discardable.}
method doStartTag*(this: AuthenticationTag): int32 {.discardable.}

import admin/taghelpers/AuthenticationHelperFactory as AuthenticationHelperFactoryModule
export AuthenticationHelperFactoryModule
import admin/taghelpers/AuthenticationRequestHelperFactory as AuthenticationRequestHelperFactoryModule
export AuthenticationRequestHelperFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule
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
proc initFieldsAuthenticationTag(this: AuthenticationTag) =
    this.logUtil = LogUtil.getInstance()
    this.command = ""
    
    
    this.newPassword = ""
    
    
    discard

proc initAuthenticationTag*(this: AuthenticationTag) =
        initCustomTagSupport(this)
        this.initFieldsAuthenticationTag()
        let stringUtil: StringUtil = StringUtil.getInstance()
        this.userName = stringUtil.EMPTY_STRING
        this.password = stringUtil.EMPTY_STRING

proc newAuthenticationTag*(): AuthenticationTag =
    result = jnewNamed(AuthenticationTag(), "admin.tags.AuthenticationTag")
    initAuthenticationTag(result)

method setCommand*(this: AuthenticationTag, command: string) =
        this.command = command

method setUserName*(this: AuthenticationTag, userName: string) =
        this.userName = userName

method setPassword*(this: AuthenticationTag, value: string) =
        this.password = value

method setNewPassword*(this: AuthenticationTag, value: string) =
        this.newPassword = value

method setRoles*(this: AuthenticationTag, values: BasicArrayList) =
        this.roles = values

method changePassword*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("changePassword", nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "changePassword()", e)
                return false

method newPassword*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("newPassword", nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "newPassword()", e)
                return false

method invalidateSession*(this: AuthenticationTag): int32 {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("invalidateSession", nil)
            var resultInteger: int32 = jUnboxInteger(`method`.invoke(anyType, nil))
            return resultInteger.intValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidateSession()", e)
                return TagSupport.SKIP_BODY

method isSessionOld*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("isSessionOld", nil)
            var resultBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return resultBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSessionOld()", e)
                return false

method isRoleValid*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationRequestHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var methodParams: JArray[string] = newJArrayFrom[string]([jClassName(this.userName), jClassName(this.password), jClassName(this.roles)])
            var `method`: Method = addressHelperClass.getMethod("isRoleValid", methodParams)
            var methodArgs: JArray[JObject] = newJArrayFromRefs[JObject](this.userName, this.password, this.roles)
            var resultBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, methodArgs))
            return resultBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "isRoleValid()", e)
                return false

method validRole*(this: AuthenticationTag): string {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("validRole", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to set valid role"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "validRole()", e)
                return error

method invalidRole*(this: AuthenticationTag): string {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("invalidRole", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to set role invalid"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "invalidRole()", e)
                return error

method isAuthenticationSessionValid*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var methodParams: JArray[string] = newJArrayFrom[string]([jClassName(this.roles)])
            var `method`: Method = addressHelperClass.getMethod("isAuthenticationSessionValid", methodParams)
            var methodArgs: JArray[JObject] = newJArrayFromRefs[JObject](this.roles)
            var resultBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, methodArgs))
            return resultBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "isAuthenticationSessionValid()", e)
                return false

method processIfNewLogin*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var helperClass: string = jClassName(anyType)
            var methodParams: JArray[string] = newJArrayFrom[string]([jClassName(this.userName), jClassName(this.password)])
            var `method`: Method = helperClass.getMethod("processIfNewLogin", methodParams)
            var methodArgs: JArray[JObject] = newJArrayFromRefs[JObject](this.userName, this.password)
            var resultBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, methodArgs))
            return resultBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "processIfNewLogin()", e)
                return false

method processInvalidation*(this: AuthenticationTag): bool {.discardable.} =
        try:
            var anyType: JObject = newAuthenticationHelperFactory().getInstance(this.propertiesHashMap, this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("processInvalidation", nil)
            var resultBoolean: bool = jUnboxBoolean(`method`.invoke(anyType, nil))
            return resultBoolean.booleanValue()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "isSetToInvalidate()", e)
                return false

method doStartTag*(this: AuthenticationTag): int32 {.discardable.} =
        try:
            let stringUtil: StringUtil = StringUtil.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                var request: HttpServletRequest = HttpServletRequest(JObject(this.pageContext.getRequest()))
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                this.logUtil.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
            if (not jIsNil(this.command)):
                this.propertiesHashMap = StdUtil.getInstance().createHashMap()
                if jCompareTo(this.command, GLOBALS2.NEWPASSWORD) == 0:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        this.logUtil.putF("New Password", this, this.tagStrings.DO_START_TAG)
                    if (not this.newPassword()):
                        this.pageContext.getOut().print("New Password Request Failed.<p/>")
                        return CustomTagSupport.EVAL_BODY_INCLUDE
                    else:
                        this.pageContext.getOut().print("New Password Was Sent.<p/>")
                        return CustomTagSupport.SKIP_BODY
                elif jCompareTo(this.command, GLOBALS2.CHANGEPASSWORD) == 0:
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        this.logUtil.putF("Change Password", this, this.tagStrings.DO_START_TAG)
                    if (not this.changePassword()):
                        this.pageContext.getOut().print("Password Change Attempt Failed.<p/>")
                        return CustomTagSupport.EVAL_BODY_INCLUDE
                    else:
                        this.pageContext.getOut().print("Password Changed Successfully.<p/>")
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
                        if (not jIsNil(this.userName)) and jCompareTo(this.userName, stringUtil.EMPTY_STRING) != 0 and (not jIsNil(this.password)) and jCompareTo(this.password, stringUtil.EMPTY_STRING) != 0:
                            this.pageContext.getOut().print("Sorry your username and/or password is invalid.<p/>")
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                        this.logUtil.putF(newStringMaker().append("Major authentication error - userName: ").append(this.userName).append(" Password: ").append(this.password).append(" Command: ").append(this.command).toString(), this, this.tagStrings.DO_START_TAG)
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

when declared(newAuthenticationTagHook0):
    newAuthenticationTagHook0 = proc (): CustomTagSupport = newAuthenticationTag()

