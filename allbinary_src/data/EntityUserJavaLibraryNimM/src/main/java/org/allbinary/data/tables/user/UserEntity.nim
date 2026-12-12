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
# package org.allbinary.data.tables.user

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/UserInterface as UserInterfaceModule
export UserInterfaceModule
import org/allbinary/business/user/role/UserRole as UserRoleModule
export UserRoleModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/UserEntityInterface as UserEntityInterfaceModule
export UserEntityInterfaceModule

type
    UserEntity* = ref object of AbSqlBean
        logUtilOfUserEntity*: LogUtil
        tableNameOfUserEntity*: string
        COMMAND_SUCCESS_FOR_USER*: string
        PASSWORD_LABEL*: string
        EQUALS*: string
        COMMAND_SUCCESS_BUT_LOGIN_FAILED*: string
        INVALID_PASSWORD_LABEL*: string
        NOT_EQUAL*: string
        END_QUOTES*: string

converter jAsUserEntityInterface*(value: UserEntity): UserEntityInterface = cast[UserEntityInterface](value)
converter jAsBasicDataTableInterface*(value: UserEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newUserEntity*(): UserEntity
proc initUserEntity*(this: UserEntity)
method insert*(this: UserEntity, values: BasicArrayList)
method getAdministrators*(this: UserEntity): BasicArrayList {.base, discardable.}
method getStoreManagers*(this: UserEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.}
method getCustomers*(this: UserEntity): BasicArrayList {.base, discardable.}
method getUsersWithRole*(this: UserEntity, userRole: UserRole): BasicArrayList {.base, discardable.}
method getUsers*(this: UserEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.}
method getUser*(this: UserEntity, userName: string): UserInterface {.base, discardable.}
method deleteWhere*(this: UserEntity, key: string, value: string)
method login*(this: UserEntity, userName: string, password: string): string {.base, discardable.}
method update*(this: UserEntity, userName: string, updatedValues: HashMap) {.base.}
method dropTables*(this: UserEntity): string {.base, discardable.}
method createTableStatement*(this: UserEntity): string {.base, discardable.}
method createTable*(this: UserEntity): string {.base, discardable.}
method dropTable*(this: UserEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/CreateUserFactory as CreateUserFactoryModule
export CreateUserFactoryModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/modules/User as UserModule
export UserModule
import org/allbinary/business/user/role/UserRoleData as UserRoleDataModule
export UserRoleDataModule
import org/allbinary/business/user/role/UserRoleFactory as UserRoleFactoryModule
export UserRoleFactoryModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUserEntity(this: UserEntity) =
    this.logUtilOfUserEntity = LogUtil.getInstance()
    this.tableNameOfUserEntity = "user"
    this.COMMAND_SUCCESS_FOR_USER = "Command Success for user: "
    this.PASSWORD_LABEL = " Password: "
    this.EQUALS = "=="
    this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = "Command Success but login failed for user: "
    this.INVALID_PASSWORD_LABEL = " Password: \n\""
    this.NOT_EQUAL = "\"!=\""
    this.END_QUOTES = CommonSeps.getInstance().QUOTE
    discard

proc initUserEntity*(this: UserEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsUserEntity()
        this.setTableName(this.tableNameOfUserEntity)

proc newUserEntity*(): UserEntity =
    result = jnewNamed(UserEntity(), "org.allbinary.data.tables.user.UserEntity")
    initUserEntity(result)

method insert*(this: UserEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfUserEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfUserEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method getAdministrators*(this: UserEntity): BasicArrayList {.base, discardable.} =
        return this.getUsersWithRole(UserRoleFactory.getInstance().ADMINISTRATOR)

method getStoreManagers*(this: UserEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        var usersVector: BasicArrayList = newBasicArrayListD()
        keysAndValues.put(UserRoleData.NAME.toString(), UserRoleFactory.getInstance().STOREMANAGER.toString())
        keysAndValues.put(UserData.PERMISSIONS, storeFrontInterface.getName())
        var usersHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        var size: int32 = usersHashMapVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var userHashMap: HashMap = HashMap(JObject(usersHashMapVector.get(i)))
                if (not jIsNil(userHashMap)):
                    usersVector.add(newUser(userHashMap))
        return usersVector

method getCustomers*(this: UserEntity): BasicArrayList {.base, discardable.} =
        return this.getUsersWithRole(UserRoleFactory.getInstance().CUSTOMER)

method getUsersWithRole*(this: UserEntity, userRole: UserRole): BasicArrayList {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        var usersVector: BasicArrayList = newBasicArrayListD()
        keysAndValues.put(UserRoleData.NAME.toString(), userRole.toString())
        var usersHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        let size: int32 = usersHashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var userHashMap: HashMap = HashMap(JObject(usersHashMapVector.get(index)))
                if (not jIsNil(userHashMap)):
                    usersVector.add(newUser(userHashMap))
        return usersVector

method getUsers*(this: UserEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        var keysAndValues: HashMap = StdUtil.getInstance().createHashMap()
        var usersVector: BasicArrayList = newBasicArrayListD()
        keysAndValues.put(StoreFrontData.getInstance().NAME, storeFrontInterface.getName())
        var usersHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(keysAndValues))
        let size: int32 = usersHashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var userHashMap: HashMap = HashMap(JObject(usersHashMapVector.get(index)))
                if (not jIsNil(userHashMap)):
                    usersVector.add(newUser(userHashMap))
        return usersVector

method getUser*(this: UserEntity, userName: string): UserInterface {.base, discardable.} =
        var row: HashMap = StdUtil.getInstance().createHashMap()
        row.put(UserData.USERNAME, userName)
        var userHashMap: HashMap = procCall(AbSqlBean(this).getRow(row))
        if (not jIsNil(userHashMap)):
            return CreateUserFactory.getInstance(userHashMap)
        else:
            return nil

method deleteWhere*(this: UserEntity, key: string, value: string) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(key, value)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfUserEntity.putF(this.commonStrings.SUCCESS, this, "deleteWhere")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfUserEntity.put(this.commonStrings.FAILURE, this, "deleteWhere", e)

method login*(this: UserEntity, userName: string, password: string): string {.base, discardable.} =
        try:
            var isUserNameAndPasswordCorrect: int32 = 0
            var jresult: string = procCall(AbSqlBean(this).getField(UserData.USERNAME, userName, UserData.PASSWORD))
            var encryption: string = procCall(AbSqlBean(this).getField(UserData.USERNAME, userName, EntryData.getInstance().ENCRYPTION))
            if (not jIsNil(encryption)) and jCompareTo(encryption, this.stringUtil.EMPTY_STRING) != 0:
                isUserNameAndPasswordCorrect = jCompareTo(jresult, newSuperCrypt(jParseInt(encryption).intValue()).encrypt(password))
                discard
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfUserEntity.putF(jstr(jstr("Command Success but login failed for user: ") & jstr(userName)) & jstr(" because user did not exist"), this, "login")
                return GLOBALS2.LOGINFAILED
            if isUserNameAndPasswordCorrect == 0:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append(this.COMMAND_SUCCESS_FOR_USER)
                    stringBuffer.append(userName)
                    stringBuffer.append(this.PASSWORD_LABEL)
                    stringBuffer.append(password)
                    stringBuffer.append(this.EQUALS)
                    stringBuffer.append(jresult)
                    this.logUtilOfUserEntity.putF(stringBuffer.toString(), this, "login")
                return GLOBALS2.LOGINSUCCESS
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append(this.COMMAND_SUCCESS_BUT_LOGIN_FAILED)
                    stringBuffer.append(userName)
                    stringBuffer.append(this.INVALID_PASSWORD_LABEL)
                    stringBuffer.append(newSuperCrypt(jParseInt(encryption).intValue()).encrypt(password))
                    stringBuffer.append(this.NOT_EQUAL)
                    stringBuffer.append(jresult)
                    stringBuffer.append(this.END_QUOTES)
                    this.logUtilOfUserEntity.putF(stringBuffer.toString(), this, "login")
                return GLOBALS2.LOGINFAILED
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfUserEntity.put(this.commonStrings.FAILURE, this, "login", e)
            return "Error"

method update*(this: UserEntity, userName: string, updatedValues: HashMap) {.base.} =
        jSuperStatement(procCall(AbSqlBean(this).updateWhere(UserData.USERNAME, userName, updatedValues)))

method dropTables*(this: UserEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method createTableStatement*(this: UserEntity): string {.base, discardable.} =
        let entryData: EntryData = EntryData.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfUserEntity).append(this.sqlStrings.START).append(UserData.USERNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(UserData.PREFIXNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.FIRSTNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.LASTNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.MIDDLENAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.SUFFIXNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.COMPANY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.POSITIONATCOMPANY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.MAINEMAIL).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(UserData.SECONDARYEMAIL).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.HOMEPHONE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.CELLPHONE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.WORKPHONE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.OTHERCONTACT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.ELECTRONICDEVICE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.FAX).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserRoleData.NAME.toString()).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(UserData.CONFIGURATION).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(UserData.PERMISSIONS).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(entryData.ENCRYPTION).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(UserData.SECRET).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(UserData.PASSWORD).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(entryData.ENABLE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(entryData.TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(UserData.USERNAME).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: UserEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: UserEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newUserEntityHook0):
    newUserEntityHook0 = proc (): AbSqlBean = newUserEntity()

