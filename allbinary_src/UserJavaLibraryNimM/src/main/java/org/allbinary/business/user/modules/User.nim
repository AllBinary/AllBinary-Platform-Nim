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
# package org.allbinary.business.user.modules

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterface as UserConfigurationInterfaceModule
export UserConfigurationInterfaceModule
import org/allbinary/business/user/password/Password as PasswordModule
export PasswordModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    User* = ref object of UserInterface
        logUtil*: LogUtil
        userName*: string
        prefixName*: string
        firstName*: string
        lastName*: string
        middleName*: string
        suffixName*: string
        company*: string
        positionAtCompany*: string
        mainEmail*: string
        secondaryEmail*: string
        homePhone*: string
        cellPhone*: string
        workPhone*: string
        otherContact*: string
        electronicDevice*: string
        fax*: string
        role*: UserRole
        encryption*: string
        secret*: string
        password*: Password
        enable*: string
        permissions*: string
        userConfigurationInterface*: UserConfigurationInterface

proc newUser*(): User
proc newUser*(request: HttpServletRequest): User
proc newUser*(userHashMap: HashMap): User
proc initUser*(this: User)
proc initUser*(this: User, request: HttpServletRequest)
proc initUser*(this: User, userHashMap: HashMap)
method getFormData*(this: User, userHashMap: HashMap) {.base.}
method isValid*(this: User): bool {.base, discardable.}
method validationInfo*(this: User): string {.base, discardable.}
method setUserName*(this: User, value: string)
method setPrefixName*(this: User, value: string)
method setFirstName*(this: User, value: string)
method setLastName*(this: User, value: string)
method setMiddleName*(this: User, value: string)
method setSuffixName*(this: User, value: string)
method setCompany*(this: User, value: string)
method setPositionAtCompany*(this: User, value: string)
method setMainEmail*(this: User, value: string)
method setSecondaryEmail*(this: User, value: string)
method setHomePhone*(this: User, value: string)
method setCellPhone*(this: User, value: string)
method setWorkPhone*(this: User, value: string)
method setOtherContact*(this: User, value: string)
method setElectronicContact*(this: User, value: string)
method setFax*(this: User, value: string)
method setRole*(this: User, role: UserRole)
method setPermissions*(this: User, value: string)
method setEncryption*(this: User, value: string)
method setSecret*(this: User, value: string)
method setPassword*(this: User, value: string)
method enable*(this: User)
method disable*(this: User) {.base.}
method setEnable*(this: User, enable: string)
method getUserName*(this: User): string {.discardable.}
method getPrefixName*(this: User): string {.discardable.}
method getFirstName*(this: User): string {.discardable.}
method getLastName*(this: User): string {.discardable.}
method getMiddleName*(this: User): string {.discardable.}
method getSuffixName*(this: User): string {.discardable.}
method getCompany*(this: User): string {.discardable.}
method getPositionAtCompany*(this: User): string {.discardable.}
method getMainEmail*(this: User): string {.discardable.}
method getSecondaryEmail*(this: User): string {.discardable.}
method getHomePhone*(this: User): string {.discardable.}
method getCellPhone*(this: User): string {.discardable.}
method getWorkPhone*(this: User): string {.discardable.}
method getOtherContact*(this: User): string {.discardable.}
method getElectronicContact*(this: User): string {.discardable.}
method getFax*(this: User): string {.discardable.}
method getRole*(this: User): UserRole {.discardable.}
method getPermissions*(this: User): string {.discardable.}
method getEncryption*(this: User): string {.discardable.}
method getSecret*(this: User): string {.discardable.}
method getPassword*(this: User): string {.discardable.}
method toVector*(this: User): BasicArrayList {.discardable.}
method toHashMap*(this: User): HashMap {.discardable.}
method toPasswordHashMap*(this: User): HashMap {.discardable.}
method validateSession*(this: User, weblisketSession: WeblisketSessionInterface)
method updateSession*(this: User, weblisketSession: WeblisketSessionInterface)
method isSessionValid*(this: User): bool {.discardable.}
method getKey*(this: User): JObject {.discardable.}
method toValidationInfoDoc*(this: User): Document {.base, discardable.}
method toValidationInfoNode*(this: User, document: Document): Node {.base, discardable.}
method getUserConfigurationInterface*(this: User): UserConfigurationInterface {.discardable.}
method setUserConfigurationInterface*(this: User, userConfigurationInterface: UserConfigurationInterface)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/modules/configuration/UserConfigurationDomDocumentMapping as UserConfigurationDomDocumentMappingModule
export UserConfigurationDomDocumentMappingModule
import org/allbinary/business/user/modules/configuration/UserConfigurationInterfaceFactory as UserConfigurationInterfaceFactoryModule
export UserConfigurationInterfaceFactoryModule
import org/allbinary/business/user/role/UserRoleB as UserRoleBModule
export UserRoleBModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/business/user/username/UserName as UserNameModule
export UserNameModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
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
proc initFieldsUser(this: User) =
    this.logUtil = LogUtil.getInstance()
    this.userName = ""
    this.prefixName = ""
    this.firstName = ""
    this.lastName = ""
    this.middleName = ""
    this.suffixName = ""
    this.company = ""
    this.positionAtCompany = ""
    this.mainEmail = ""
    this.secondaryEmail = ""
    this.homePhone = ""
    this.cellPhone = ""
    this.workPhone = ""
    this.otherContact = ""
    this.electronicDevice = ""
    this.fax = ""
    
    this.encryption = ""
    this.secret = ""
    
    this.enable = ""
    this.permissions = ""
    
    discard

proc initUser*(this: User) =
        this.initFieldsUser()
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance()
        this.password = newPassword(StringUtil.getInstance().EMPTY_STRING)

proc newUser*(): User =
    result = jnewNamed(User(), "org.allbinary.business.user.modules.User")
    initUser(result)

proc initUser*(this: User, request: HttpServletRequest) =
        this.initFieldsUser()
        this.getFormData(newRequestParams(request).toHashMap())
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(this.getRole())

proc newUser*(request: HttpServletRequest): User =
    result = jnewNamed(User(), "org.allbinary.business.user.modules.User")
    initUser(result, request)

proc initUser*(this: User, userHashMap: HashMap) =
        this.initFieldsUser()
        this.getFormData(userHashMap)
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(this.getRole())

proc newUser*(userHashMap: HashMap): User =
    result = jnewNamed(User(), "org.allbinary.business.user.modules.User")
    initUser(result, userHashMap)

method getFormData*(this: User, userHashMap: HashMap) {.base.} =
        this.userName = newUserName(userHashMap).get()
        let stringUtil: StringUtil = StringUtil.getInstance()
        var passwordString: string = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.PASSWORD)))
        let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if stringValidationUtil.isEmpty(this.userName) and stringValidationUtil.isEmpty(passwordString):
            this.userName = stringUtil.getNonNull(jCastString(userHashMap.get(WeblisketSessionData.REMOVABLEUSERNAME)))
            passwordString = stringUtil.getNonNull(jCastString(userHashMap.get(WeblisketSessionData.REMOVABLEPASSWORD)))
        var encryption: string = stringUtil.getNonNull(jCastString(userHashMap.get(EntryData.getInstance().ENCRYPTION)))
        var secret: string = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.SECRET)))
        this.password = newPassword(passwordString)
        this.prefixName = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.PREFIXNAME)))
        this.firstName = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.FIRSTNAME)))
        this.lastName = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.LASTNAME)))
        this.middleName = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.MIDDLENAME)))
        this.suffixName = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.SUFFIXNAME)))
        this.company = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.COMPANY)))
        this.positionAtCompany = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.POSITIONATCOMPANY)))
        this.mainEmail = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.MAINEMAIL)))
        this.secondaryEmail = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.SECONDARYEMAIL)))
        this.homePhone = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.HOMEPHONE)))
        this.cellPhone = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.CELLPHONE)))
        this.workPhone = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.WORKPHONE)))
        this.otherContact = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.OTHERCONTACT)))
        this.electronicDevice = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.ELECTRONICDEVICE)))
        this.fax = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.FAX)))
        this.role = UserRoleB.getRole(jCastString(userHashMap.get(UserRoleData.NAME.toString())))
        this.permissions = stringUtil.getNonNull(jCastString(userHashMap.get(UserData.PERMISSIONS)))
        if (not stringValidationUtil.isEmpty(this.permissions)) and jCompareTo(this.permissions, StoreFrontData.getInstance().NAME) == 0:
            this.permissions = stringUtil.getNonNull(jCastString(userHashMap.get(StoreFrontData.getInstance().NAME)))
            discard
        elif (jIsNil(this.permissions)):
            this.permissions = "No Permissions"
        this.enable = stringUtil.getNonNull(jCastString(userHashMap.get(EntryData.getInstance().ENABLE)))

method isValid*(this: User): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if (not UserName.getInstance().isValid(this.userName).booleanValue()):
                valid = false
            if (not this.password.isValid().booleanValue()):
                valid = false
            let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            if (not stringValidationUtil.isValidRequired(this.firstName, 1, UserData.MAXLEN)):
                valid = false
            if (not stringValidationUtil.isValidRequired(this.lastName, 1, UserData.MAXLEN)):
                valid = false
            if (not stringValidationUtil.isValidRequired(this.mainEmail, 1, UserData.MAXLEN)) or jIndexOf(this.mainEmail, "@") == -1:
                valid = false
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put("Failed to validate form", this, commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: User): string {.base, discardable.} =
        try:
            let stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(UserName.getValidationInfo(this.userName))
            stringBuffer.append(this.password.getValidationInfo())
            if (not stringValidationUtil.isValidRequired(this.firstName, 1, UserData.MAXLEN)):
                stringBuffer.append("Please enter a valid First Name.<br />")
            if (not stringValidationUtil.isValidRequired(this.lastName, 1, UserData.MAXLEN)):
                stringBuffer.append("Please enter a valid Last Name.<br />")
            if (not stringValidationUtil.isValidRequired(this.mainEmail, 1, UserData.MAXLEN)) or jIndexOf(this.mainEmail, "@") == -1:
                stringBuffer.append("Please enter a valid email address.<br />")
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method setUserName*(this: User, value: string) =
        this.userName = value

method setPrefixName*(this: User, value: string) =
        this.prefixName = value

method setFirstName*(this: User, value: string) =
        this.firstName = value

method setLastName*(this: User, value: string) =
        this.lastName = value

method setMiddleName*(this: User, value: string) =
        this.middleName = value

method setSuffixName*(this: User, value: string) =
        this.suffixName = value

method setCompany*(this: User, value: string) =
        this.company = value

method setPositionAtCompany*(this: User, value: string) =
        this.positionAtCompany = value

method setMainEmail*(this: User, value: string) =
        this.mainEmail = value

method setSecondaryEmail*(this: User, value: string) =
        this.secondaryEmail = value

method setHomePhone*(this: User, value: string) =
        this.homePhone = value

method setCellPhone*(this: User, value: string) =
        this.cellPhone = value

method setWorkPhone*(this: User, value: string) =
        this.workPhone = value

method setOtherContact*(this: User, value: string) =
        this.otherContact = value

method setElectronicContact*(this: User, value: string) =
        this.electronicDevice = value

method setFax*(this: User, value: string) =
        this.fax = value

method setRole*(this: User, role: UserRole) =
        this.role = role

method setPermissions*(this: User, value: string) =
        this.permissions = value

method setEncryption*(this: User, value: string) =
        this.encryption = value

method setSecret*(this: User, value: string) =
        this.secret = value

method setPassword*(this: User, value: string) =
        this.password.set(value)

method enable*(this: User) =
        this.setEnable("Yes")

method disable*(this: User) {.base.} =
        this.setEnable("No")

method setEnable*(this: User, enable: string) =
        this.enable = enable

method getUserName*(this: User): string {.discardable.} =
        return this.userName

method getPrefixName*(this: User): string {.discardable.} =
        return this.prefixName

method getFirstName*(this: User): string {.discardable.} =
        return this.firstName

method getLastName*(this: User): string {.discardable.} =
        return this.lastName

method getMiddleName*(this: User): string {.discardable.} =
        return this.middleName

method getSuffixName*(this: User): string {.discardable.} =
        return this.suffixName

method getCompany*(this: User): string {.discardable.} =
        return this.company

method getPositionAtCompany*(this: User): string {.discardable.} =
        return this.positionAtCompany

method getMainEmail*(this: User): string {.discardable.} =
        return this.mainEmail

method getSecondaryEmail*(this: User): string {.discardable.} =
        return this.secondaryEmail

method getHomePhone*(this: User): string {.discardable.} =
        return this.homePhone

method getCellPhone*(this: User): string {.discardable.} =
        return this.cellPhone

method getWorkPhone*(this: User): string {.discardable.} =
        return this.workPhone

method getOtherContact*(this: User): string {.discardable.} =
        return this.otherContact

method getElectronicContact*(this: User): string {.discardable.} =
        return this.electronicDevice

method getFax*(this: User): string {.discardable.} =
        return this.fax

method getRole*(this: User): UserRole {.discardable.} =
        return this.role

method getPermissions*(this: User): string {.discardable.} =
        return this.permissions

method getEncryption*(this: User): string {.discardable.} =
        return this.encryption

method getSecret*(this: User): string {.discardable.} =
        return this.secret

method getPassword*(this: User): string {.discardable.} =
        return this.password.get()

method toVector*(this: User): BasicArrayList {.discardable.} =
        var values: BasicArrayList = newBasicArrayListD()
        values.add(this.userName)
        values.add(this.prefixName)
        values.add(this.firstName)
        values.add(this.lastName)
        values.add(this.middleName)
        values.add(this.suffixName)
        values.add(this.company)
        values.add(this.positionAtCompany)
        values.add(this.mainEmail)
        values.add(this.secondaryEmail)
        values.add(this.homePhone)
        values.add(this.cellPhone)
        values.add(this.workPhone)
        values.add(this.otherContact)
        values.add(this.electronicDevice)
        values.add(this.fax)
        values.add(this.getRole().toString())
        var userConfigurationDomDocumentMapping: UserConfigurationDomDocumentMapping = newUserConfigurationDomDocumentMapping(this.getUserConfigurationInterface())
        values.add(userConfigurationDomDocumentMapping.toDomDocumentString())
        values.add(this.permissions)
        values.addAllList(this.password.toVector(this.secret))
        values.add(this.enable)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.add(time)
        values.add(time)
        return values

method toHashMap*(this: User): HashMap {.discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(UserData.USERNAME, this.userName)
        values.put(UserData.PREFIXNAME, this.prefixName)
        values.put(UserData.FIRSTNAME, this.firstName)
        values.put(UserData.LASTNAME, this.lastName)
        values.put(UserData.MIDDLENAME, this.middleName)
        values.put(UserData.SUFFIXNAME, this.suffixName)
        values.put(UserData.COMPANY, this.company)
        values.put(UserData.POSITIONATCOMPANY, this.positionAtCompany)
        values.put(UserData.MAINEMAIL, this.mainEmail)
        values.put(UserData.SECONDARYEMAIL, this.secondaryEmail)
        values.put(UserData.HOMEPHONE, this.homePhone)
        values.put(UserData.CELLPHONE, this.cellPhone)
        values.put(UserData.WORKPHONE, this.workPhone)
        values.put(UserData.OTHERCONTACT, this.otherContact)
        values.put(UserData.ELECTRONICDEVICE, this.electronicDevice)
        values.put(UserData.FAX, this.fax)
        if (not jIsNil(this.getRole())):
            values.put(UserRoleData.NAME.toString(), this.getRole().toString())
        var userConfigurationDomDocumentMapping: UserConfigurationDomDocumentMapping = newUserConfigurationDomDocumentMapping(this.getUserConfigurationInterface())
        values.put(UserData.CONFIGURATION, userConfigurationDomDocumentMapping.toDomDocumentString())
        values.put(UserData.PERMISSIONS, this.permissions)
        values.putAll(this.password.toHashMap(this.secret))
        values.put(EntryData.getInstance().ENABLE, this.enable)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method toPasswordHashMap*(this: User): HashMap {.discardable.} =
        return this.password.toHashMap(this.secret)

method validateSession*(this: User, weblisketSession: WeblisketSessionInterface) =
        weblisketSession.setAuthenticated()
        weblisketSession.setRole(this.getRole())
        weblisketSession.setUserName(this.getUserName())

method updateSession*(this: User, weblisketSession: WeblisketSessionInterface) =
        discard

method isSessionValid*(this: User): bool {.discardable.} =
        return true

method getKey*(this: User): JObject {.discardable.} =
        return JObject(JObject(this.userName))

method toValidationInfoDoc*(this: User): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: User, document: Document): Node {.base, discardable.} =
        return nil

method getUserConfigurationInterface*(this: User): UserConfigurationInterface {.discardable.} =
        return this.userConfigurationInterface

method setUserConfigurationInterface*(this: User, userConfigurationInterface: UserConfigurationInterface) =
        this.userConfigurationInterface = userConfigurationInterface

