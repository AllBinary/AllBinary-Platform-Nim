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
# package org.allbinary.data.tables.user.address

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/address/StreetAddressesEntityInterface as StreetAddressesEntityInterfaceModule
export StreetAddressesEntityInterfaceModule

type
    StreetAddressesEntity* = ref object of AbSqlBean
        logUtilOfStreetAddressesEntity*: LogUtil
        userName*: string

converter jAsStreetAddressesEntityInterface*(value: StreetAddressesEntity): StreetAddressesEntityInterface = cast[StreetAddressesEntityInterface](value)
converter jAsBasicDataTableInterface*(value: StreetAddressesEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newStreetAddressesEntity*(): StreetAddressesEntity
proc newStreetAddressesEntity*(userName: string): StreetAddressesEntity
proc initStreetAddressesEntity*(this: StreetAddressesEntity)
proc initStreetAddressesEntity*(this: StreetAddressesEntity, userName: string)
method remove*(this: StreetAddressesEntity, index: int32) {.base.}
method add*(this: StreetAddressesEntity, address: StreetAddress) {.base.}
method add*(this: StreetAddressesEntity, address: StreetAddress, index: string) {.base.}
method update*(this: StreetAddressesEntity, address: StreetAddress) {.base.}
method getLastId*(this: StreetAddressesEntity): string {.base, discardable.}
method get*(this: StreetAddressesEntity): BasicArrayList {.base, discardable.}
method get*(this: StreetAddressesEntity, index: int32): StreetAddress {.base, discardable.}
method getDefault*(this: StreetAddressesEntity): StreetAddress {.base, discardable.}
method setDefault*(this: StreetAddressesEntity, value: string) {.base.}
method getUserName*(this: StreetAddressesEntity): string {.base, discardable.}
method createTableStatement*(this: StreetAddressesEntity): string {.base, discardable.}
method createTable*(this: StreetAddressesEntity): string {.base, discardable.}
method drop*(this: StreetAddressesEntity): string {.base, discardable.}
method dropTable*(this: StreetAddressesEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tables/TableDataFactory as TableDataFactoryModule
export TableDataFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStreetAddressesEntity(this: StreetAddressesEntity) =
    this.logUtilOfStreetAddressesEntity = LogUtil.getInstance()
    
    discard

proc initStreetAddressesEntity*(this: StreetAddressesEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsStreetAddressesEntity()

proc newStreetAddressesEntity*(): StreetAddressesEntity =
    result = jnewNamed(StreetAddressesEntity(), "org.allbinary.data.tables.user.address.StreetAddressesEntity")
    initStreetAddressesEntity(result)

proc initStreetAddressesEntity*(this: StreetAddressesEntity, userName: string) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsStreetAddressesEntity()
        this.userName = userName

proc newStreetAddressesEntity*(userName: string): StreetAddressesEntity =
    result = jnewNamed(StreetAddressesEntity(), "org.allbinary.data.tables.user.address.StreetAddressesEntity")
    initStreetAddressesEntity(result, userName)

method remove*(this: StreetAddressesEntity, index: int32) {.base.} =
        try:
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            whereHashMap.put(UserData.USERNAME, this.userName)
            whereHashMap.put(StreetAddressData.ID, jCastString(index.toString()))
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(whereHashMap)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "remove")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, "remove", e)

method add*(this: StreetAddressesEntity, address: StreetAddress) {.base.} =
        this.add(address, TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING)

method add*(this: StreetAddressesEntity, address: StreetAddress, index: string) {.base.} =
        try:
            var values: BasicArrayList = newBasicArrayListD()
            values.add(index)
            values.add(this.userName)
            values.add(StringUtil.getInstance().EMPTY_STRING)
            values.add(address.getName())
            values.add(address.getStreet())
            values.add(address.getCity())
            values.add(address.getState())
            values.add(address.getCode())
            values.add(address.getCountry())
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            values.add(time)
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            this.setDefault(this.getLastId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "add")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, "add", e)

method update*(this: StreetAddressesEntity, address: StreetAddress) {.base.} =
        try:
            var addressHashMap: HashMap = address.toHashMap()
            var whereKeyValuePairs: HashMap = StdUtil.getInstance().createHashMap()
            whereKeyValuePairs.put(StreetAddressData.ID, address.getId())
            whereKeyValuePairs.put(UserData.USERNAME, this.userName)
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyValuePairs, addressHashMap)))
            this.setDefault(address.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "update")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, "add", e)

method getLastId*(this: StreetAddressesEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).getLargestIntegerInColumnWhere(StreetAddressData.ID, UserData.USERNAME, this.userName))

method get*(this: StreetAddressesEntity): BasicArrayList {.base, discardable.} =
        try:
            var streetAddressVector: BasicArrayList = newBasicArrayListD()
            var keyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            keyAndValue.put(UserData.USERNAME, this.userName)
            var addressList: BasicArrayList = procCall(AbSqlBean(this).getRows(keyAndValue))
            let size: int32 = addressList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var addressHashMap: HashMap = HashMap(JObject(addressList.get(index)))
                    var streetAddress: StreetAddress = newStreetAddress(addressHashMap)
                    if (not jIsNil(streetAddress)):
                        streetAddressVector.add(streetAddress)
            return streetAddressVector
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method get*(this: StreetAddressesEntity, index: int32): StreetAddress {.base, discardable.} =
        try:
            var keyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            keyAndValue.put(UserData.USERNAME, this.userName)
            keyAndValue.put(StreetAddressData.ID, index.toString())
            var addressHashMap: HashMap = procCall(AbSqlBean(this).getRow(keyAndValue))
            if (not jIsNil(addressHashMap)):
                return newStreetAddress(addressHashMap)
            else:
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method getDefault*(this: StreetAddressesEntity): StreetAddress {.base, discardable.} =
        try:
            var addressHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var updateKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
            updateKeyAndValue.put(UserData.USERNAME, this.userName)
            addressHashMap = procCall(AbSqlBean(this).getRow(updateKeyAndValue))
            if (not jIsNil(addressHashMap)):
                var streetAddress: StreetAddress = newStreetAddress(addressHashMap)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfStreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "getDefault")
                return streetAddress
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfStreetAddressesEntity.putF("No Default Address Found", this, "getDefault")
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, "getDefault", e)
            return nil

method setDefault*(this: StreetAddressesEntity, value: string) {.base.} =
        try:
            var updateKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            var whereKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            whereKeyAndValue.put(UserData.USERNAME, this.userName)
            var streetAddress: StreetAddress = this.getDefault()
            if (not jIsNil(streetAddress)):
                updateKeyAndValue.put(StreetAddressData.DEFAULT, StringUtil.getInstance().EMPTY_STRING)
                whereKeyAndValue.put(StreetAddressData.ID, streetAddress.getId())
                jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyAndValue, updateKeyAndValue)))
            whereKeyAndValue.put(StreetAddressData.ID, value)
            updateKeyAndValue.put(StreetAddressData.DEFAULT, StreetAddressData.DEFAULT)
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyAndValue, updateKeyAndValue)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.putF(this.commonStrings.SUCCESS, this, "setDefault")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfStreetAddressesEntity.put(this.commonStrings.FAILURE, this, "setShippingAddress", e)

method getUserName*(this: StreetAddressesEntity): string {.base, discardable.} =
        return this.userName

method createTableStatement*(this: StreetAddressesEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.getTableName()).append(this.sqlStrings.START).append(StreetAddressData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append(UserData.USERNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.DEFAULT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(StreetAddressData.STREET).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.CITY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.STATE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.CODE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(StreetAddressData.COUNTRY).append(this.sqlTypeStrings.MAX_CHAR_COLUMN).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(StreetAddressData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: StreetAddressesEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method drop*(this: StreetAddressesEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method dropTable*(this: StreetAddressesEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newStreetAddressesEntityHook0):
    newStreetAddressesEntityHook0 = proc (): AbSqlBean = newStreetAddressesEntity()

when declared(newStreetAddressesEntityHook1):
    newStreetAddressesEntityHook1 = proc (userName: string): AbSqlBean = newStreetAddressesEntity(userName)

