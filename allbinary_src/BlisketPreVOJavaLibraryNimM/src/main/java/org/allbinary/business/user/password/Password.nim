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
# package org.allbinary.business.user.password

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Random as RandomModule
export RandomModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    Password* = ref object of JObject
        logUtil*: LogUtil
        password*: string

proc newPassword*(password: string): Password
proc initPassword*(this: Password, password: string)
method set*(this: Password, value: string) {.base.}
method get*(this: Password): string {.base, discardable.}
method isValid*(this: Password): bool {.base, discardable.}
method getValidationInfo*(this: Password): string {.base, discardable.}
method toVector*(this: Password, secret: string): BasicArrayList {.base, discardable.}
method toHashMap*(this: Password, secret: string): HashMap {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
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


# Java field initializers run after the base initializer
proc initFieldsPassword(this: Password) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPassword*(this: Password, password: string) =
        this.initFieldsPassword()
        this.password = password

proc newPassword*(password: string): Password =
    result = jnewNamed(Password(), "org.allbinary.business.user.password.Password")
    initPassword(result, password)

method set*(this: Password, value: string) {.base.} =
        this.password = value

method get*(this: Password): string {.base, discardable.} =
        return this.password

method isValid*(this: Password): bool {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            var valid: bool = true
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION):
                this.logUtil.putF(jstr("Password: ") & jstr(this.password), this, commonStrings.IS_VALID)
            if (not StringValidationUtil.getInstance().isValidRequired(this.password, 6, UserData.MAXLEN)):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATION):
                    this.logUtil.putF("Password is invalid", this, commonStrings.IS_VALID)
                valid = false
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR):
                this.logUtil.put("Failed to validate form", "Password", commonStrings.IS_VALID, e)
            return false

method getValidationInfo*(this: Password): string {.base, discardable.} =
        if (not StringValidationUtil.getInstance().isValidRequired(this.password, 6, UserData.MAXLEN)):
            return "Please enter a Password with more than 6 characters.<br />"
        let stringUtil: StringUtil = StringUtil.getInstance()
        return stringUtil.EMPTY_STRING

method toVector*(this: Password, secret: string): BasicArrayList {.base, discardable.} =
        this.password = StringUtil.getInstance().getNonNull(this.password)
        var random: int32 = newRandom().nextInt(SuperCrypt.KEYMAX)
        var vector: BasicArrayList = newBasicArrayListD()
        vector.add(random.toString())
        vector.add(secret)
        vector.add(newSuperCrypt(random).encrypt(this.password))
        return vector

method toHashMap*(this: Password, secret: string): HashMap {.base, discardable.} =
        this.password = StringUtil.getInstance().getNonNull(this.password)
        var values: HashMap = StdUtil.getInstance().createHashMap()
        var random: int32 = newRandom().nextInt(SuperCrypt.KEYMAX)
        values.put(EntryData.getInstance().ENCRYPTION, random.toString())
        values.put(UserData.SECRET, secret)
        values.put(UserData.PASSWORD, newSuperCrypt(random).encrypt(this.password))
        return values

