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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentType as BasicPaymentTypeModule
export BasicPaymentTypeModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityInterface as PaymentGatewayEntityInterfaceModule
export PaymentGatewayEntityInterfaceModule

type
    PaymentGatewayEntity* = ref object of AbSqlBean
        logUtilOfPaymentGatewayEntity*: LogUtil
        tableNameOfPaymentGatewayEntity*: string

converter jAsPaymentGatewayEntityInterface*(value: PaymentGatewayEntity): PaymentGatewayEntityInterface = cast[PaymentGatewayEntityInterface](value)
converter jAsBasicDataTableInterface*(value: PaymentGatewayEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newPaymentGatewayEntity*(): PaymentGatewayEntity
proc initPaymentGatewayEntity*(this: PaymentGatewayEntity)
method add*(this: PaymentGatewayEntity, paymentGatewayInterface: PaymentGatewayInterface) {.base.}
method update*(this: PaymentGatewayEntity, paymentGatewayInterface: PaymentGatewayInterface) {.base.}
method getPaymentGatewayInterface*(this: PaymentGatewayEntity, storeName: string, paymentType: BasicPaymentType): PaymentGatewayInterface {.base, discardable.}
method findPaymentTypeVectorByStore*(this: PaymentGatewayEntity, storeName: string): BasicArrayList {.base, discardable.}
method remove*(this: PaymentGatewayEntity, storeName: string, paymentType: BasicPaymentType) {.base.}
method createTableStatement*(this: PaymentGatewayEntity): string {.base, discardable.}
method createTable*(this: PaymentGatewayEntity): string {.base, discardable.}
method dropTable*(this: PaymentGatewayEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayData as PaymentGatewayDataModule
export PaymentGatewayDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayEncryptedMapping as PaymentGatewayEncryptedMappingModule
export PaymentGatewayEncryptedMappingModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactory as PaymentGatewayInterfaceFactoryModule
export PaymentGatewayInterfaceFactoryModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
import org/allbinary/data/generator/PaymentGatewayIdGenerator as PaymentGatewayIdGeneratorModule
export PaymentGatewayIdGeneratorModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayEntity(this: PaymentGatewayEntity) =
    this.logUtilOfPaymentGatewayEntity = LogUtil.getInstance()
    this.tableNameOfPaymentGatewayEntity = "paymentgateways"
    discard

proc initPaymentGatewayEntity*(this: PaymentGatewayEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsPaymentGatewayEntity()
        this.setTableName(this.tableNameOfPaymentGatewayEntity)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
            this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)

proc newPaymentGatewayEntity*(): PaymentGatewayEntity =
    result = jnewNamed(PaymentGatewayEntity(), "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity")
    initPaymentGatewayEntity(result)

method add*(this: PaymentGatewayEntity, paymentGatewayInterface: PaymentGatewayInterface) {.base.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.START, this, "add")
            var vector: BasicArrayList = newBasicArrayListD()
            vector.add(newPaymentGatewayIdGenerator().getNext())
            vector.addAllList(newPaymentGatewayEncryptedMapping(paymentGatewayInterface).toVector())
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            vector.add(time)
            vector.add(time)
            jSuperStatement(procCall(AbSqlBean(this).insert(vector)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.END, this, "add")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.put(this.commonStrings.FAILURE, this, "add", e)

method update*(this: PaymentGatewayEntity, paymentGatewayInterface: PaymentGatewayInterface) {.base.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            paymentGatewayInterface.setLastModified(time)
            var whereKeyValuePairs: HashMap = StdUtil.getInstance().createHashMap()
            whereKeyValuePairs.put(StoreFrontData.getInstance().NAME.toString(), paymentGatewayInterface.getStoreName())
            whereKeyValuePairs.put(PaymentGatewayData.NAME.toString(), paymentGatewayInterface.getName())
            if (not jIsNil(whereKeyValuePairs.get(EntryData.getInstance().TIMECREATED))):
                raise newJException("Exception", "Don't update TimeCreated for update")
            var updateHashMap: HashMap = newPaymentGatewayEncryptedMapping(paymentGatewayInterface).toHashMap()
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyValuePairs, updateHashMap)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.SUCCESS, this, "update")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.put(this.commonStrings.FAILURE, this, "update", e)

method getPaymentGatewayInterface*(this: PaymentGatewayEntity, storeName: string, paymentType: BasicPaymentType): PaymentGatewayInterface {.base, discardable.} =
        try:
            var paymentGatewayHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var whereKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            whereKeyAndValue.put(StoreFrontData.getInstance().NAME.toString(), storeName)
            whereKeyAndValue.put(PaymentGatewayData.NAME.toString(), paymentType.getName())
            paymentGatewayHashMap = procCall(AbSqlBean(this).getRow(whereKeyAndValue))
            if (not jIsNil(paymentGatewayHashMap)):
                var userName: string = jCastString(paymentGatewayHashMap.get(UserData.USERNAME.toString()))
                var password: string = jCastString(paymentGatewayHashMap.get(UserData.PASSWORD.toString()))
                var special1: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL1.toString()))
                var special2: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL2.toString()))
                var special3: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL3.toString()))
                var special4: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL4.toString()))
                var special5: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL5.toString()))
                var special6: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL6.toString()))
                var special7: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL7.toString()))
                var special8: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL8.toString()))
                var special9: string = jCastString(paymentGatewayHashMap.get(PaymentGatewayData.SPECIAL9.toString()))
                var superCrypt: SuperCrypt = newSuperCrypt(PaymentGatewayData.CRYPTNUM)
                paymentGatewayHashMap.put(UserData.USERNAME.toString(), superCrypt.decrypt(userName))
                paymentGatewayHashMap.put(UserData.PASSWORD.toString(), superCrypt.decrypt(password))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL1.toString(), superCrypt.decrypt(special1))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL2.toString(), superCrypt.decrypt(special2))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL3.toString(), superCrypt.decrypt(special3))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL4.toString(), superCrypt.decrypt(special4))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL5.toString(), superCrypt.decrypt(special5))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL6.toString(), superCrypt.decrypt(special6))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL7.toString(), superCrypt.decrypt(special7))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL8.toString(), superCrypt.decrypt(special8))
                paymentGatewayHashMap.put(PaymentGatewayData.SPECIAL9.toString(), superCrypt.decrypt(special9))
                var paymentGatewayInterface: PaymentGatewayInterface = newPaymentGatewayInterfaceFactory().getInstance(paymentGatewayHashMap)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.SUCCESS, this, "getPaymentGatewayInterface()")
                return paymentGatewayInterface
            else:
                return newPaymentGatewayInterfaceFactory().getInstance(paymentType)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.put(jstr("Command Failed for paymentType: ") & jstr(paymentType.getName()), this, "getPaymentGatewayInterface", e)
            return nil

method findPaymentTypeVectorByStore*(this: PaymentGatewayEntity, storeName: string): BasicArrayList {.base, discardable.} =
        try:
            var paymentGatewayNameVector: BasicArrayList = newBasicArrayListD()
            paymentGatewayNameVector = procCall(AbSqlBean(this).getColumnWhere(PaymentGatewayData.NAME.toString(), StoreFrontData.getInstance().NAME.toString(), storeName))
            if (not jIsNil(paymentGatewayNameVector)):
                var paymentGatewayVector: BasicArrayList = newBasicArrayListD()
                var size: int32 = paymentGatewayNameVector.size()
                block:
                    var i: int32 = 0
                    while i < size:
                        defer: i = i +% 1
                        var paymentTypeString: string = jCastString(paymentGatewayNameVector.get(i))
                        var paymentType: BasicPaymentType = BasicPaymentTypeUtil.getInstance().get(paymentTypeString)
                        paymentGatewayVector.add(paymentType)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.SUCCESS, this, "findPaymentTypeVectorByStore()")
                return paymentGatewayVector
            else:
                return newBasicArrayListD()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.put(this.commonStrings.FAILURE, this, "findPaymentTypeVectorByStore", e)
            return nil

method remove*(this: PaymentGatewayEntity, storeName: string, paymentType: BasicPaymentType) {.base.} =
        try:
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            whereHashMap.put(StoreFrontData.getInstance().NAME.toString(), storeName)
            whereHashMap.put(PaymentGatewayData.NAME.toString(), paymentType.getName())
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(whereHashMap)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.putF(this.commonStrings.SUCCESS, this, "remove")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentGatewayEntity.put(this.commonStrings.FAILURE, this, "remove", e)

method createTableStatement*(this: PaymentGatewayEntity): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE)
        stringBuffer.append(this.tableNameOfPaymentGatewayEntity)
        stringBuffer.append(this.sqlStrings.START)
        stringBuffer.append(PaymentGatewayData.ID.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().ENABLE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData.getInstance().NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.NAME.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData.METHOD)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.MODE.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.TESTPROTOCOL.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.TESTSERVER.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.TESTPORT.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.TESTPATH.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SERVERPROTOCOL.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SERVER.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SERVERPORT.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SERVERPATH.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(UserData.USERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(UserData.PASSWORD)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.TIMEOUT.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYPROTOCOL.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYSERVER.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYPORT.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYPATH.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYUSERNAME.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYPASSWORD.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.PROXYTIMEOUT.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL1.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL2.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL3.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL4.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL5.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL6.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL7.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL8.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData.SPECIAL9.toString())
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().LASTMODIFIED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData.getInstance().TIMECREATED)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.sqlStrings.PRIMARY_KEY)
        stringBuffer.append(PaymentGatewayData.ID.toString())
        stringBuffer.append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: PaymentGatewayEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: PaymentGatewayEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newPaymentGatewayEntityHook0):
    newPaymentGatewayEntityHook0 = proc (): AbSqlBean = newPaymentGatewayEntity()

