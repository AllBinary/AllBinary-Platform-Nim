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
# package org.allbinary.business.user.username

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    UserName* = ref object of JObject
        logUtil*: LogUtil
        userName*: string

proc newUserName*(): UserName
proc newUserName*(hashMap: HashMap): UserName
proc initUserName*(this: UserName)
proc initUserName*(this: UserName, hashMap: HashMap)
proc getInstance*(t: typedesc[UserName]): UserName {.discardable.}
method isValid*(this: UserName): bool {.base, discardable.}
method get*(this: UserName): string {.base, discardable.}
method isValid*(this: UserName, aUserName: string): bool {.base, discardable.}
proc getValidationInfo*(t: typedesc[UserName], aUserName: string): string {.discardable.}

import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var UserName_instanceValue: UserName
var UserName_instanceSet = false
var UserName_instanceFailed = false
proc instance*(t: typedesc[UserName]): UserName =
    if not UserName_instanceSet:
        UserName_instanceSet = true
        try:
            UserName_instanceValue = newUserName()
        except JException:
            UserName_instanceFailed = true
            raise
    elif UserName_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserName")
    UserName_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUserName(this: UserName) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc getInstance*(t: typedesc[UserName]): UserName {.discardable.} =
        return UserName.instance

proc initUserName*(this: UserName) =
        this.initFieldsUserName()
        discard

proc newUserName*(): UserName =
    result = jnewNamed(UserName(), "org.allbinary.business.user.username.UserName")
    initUserName(result)

proc initUserName*(this: UserName, hashMap: HashMap) =
        this.initFieldsUserName()
        this.userName = jCastString(hashMap.get(UserData.USERNAME))

proc newUserName*(hashMap: HashMap): UserName =
    result = jnewNamed(UserName(), "org.allbinary.business.user.username.UserName")
    initUserName(result, hashMap)

method isValid*(this: UserName): bool {.base, discardable.} =
        try:
            return this.isValid(this.userName)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, "isUserNameValid()", e)
            return false

method get*(this: UserName): string {.base, discardable.} =
        return this.userName

method isValid*(this: UserName, aUserName: string): bool {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            let booleanFactory: BooleanFactory = BooleanFactory.getInstance()
            var valid: bool = booleanFactory.TRUE
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION):
                this.logUtil.putF(jstr("UserName: ") & jstr(aUserName), this, commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION):
                    this.logUtil.putF("UserName is invalid", this, commonStrings.IS_VALID)
                valid = booleanFactory.FALSE
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, commonStrings.IS_VALID, e)
            return false

proc getValidationInfo*(t: typedesc[UserName], aUserName: string): string {.discardable.} =
        if (not StringValidationUtil.getInstance().isValidRequired(aUserName, 5, UserData.MAXLEN)):
            return "Please enter a User Name with more than 5 characters.<br/>"
        return StringUtil.getInstance().EMPTY_STRING

when defined(jStaticCheck):
    proc jStaticCheckUserName() {.used.} =
        discard UserName.getInstance()
        discard UserName.getValidationInfo(default(string))
        discard UserName.instance


when defined(jClinits):
    proc jclinitUserName*() =
        discard UserName.instance


