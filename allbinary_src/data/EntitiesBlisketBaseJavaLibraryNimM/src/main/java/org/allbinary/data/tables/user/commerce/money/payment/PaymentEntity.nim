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
# package org.allbinary.data.tables.user.commerce.money.payment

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
import java/util/Random as RandomModule
export RandomModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityInterface as PaymentEntityInterfaceModule
export PaymentEntityInterfaceModule

type
    PaymentEntity* = ref object of AbSqlBean
        logUtilOfPaymentEntity*: LogUtil
        tableNameOfPaymentEntity*: string

converter jAsPaymentEntityInterface*(value: PaymentEntity): PaymentEntityInterface = cast[PaymentEntityInterface](value)
converter jAsBasicDataTableInterface*(value: PaymentEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newPaymentEntity*(): PaymentEntity
proc initPaymentEntity*(this: PaymentEntity)
method getLastId*(this: PaymentEntity, userName: string): string {.base, discardable.}
method setDefault*(this: PaymentEntity, userName: string, index: int32) {.base.}
method get*(this: PaymentEntity, userName: string): BasicArrayList {.base, discardable.}
method getDefault*(this: PaymentEntity, userName: string): PaymentInterface {.base, discardable.}
method remove*(this: PaymentEntity, userName: string, index: int32) {.base.}
method add*(this: PaymentEntity, userName: string, paymentInterface: PaymentInterface) {.base.}
method createTableStatement*(this: PaymentEntity): string {.base, discardable.}
method createTable*(this: PaymentEntity): string {.base, discardable.}
method drop*(this: PaymentEntity): string {.base, discardable.}
method insert*(this: PaymentEntity, values: BasicArrayList)
method dropTable*(this: PaymentEntity): string {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/money/payment/Payment as PaymentModule
export PaymentModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/data/generator/PaymentIdGenerator as PaymentIdGeneratorModule
export PaymentIdGeneratorModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentEntity(this: PaymentEntity) =
    this.logUtilOfPaymentEntity = LogUtil.getInstance()
    this.tableNameOfPaymentEntity = "payment"
    discard

proc initPaymentEntity*(this: PaymentEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsPaymentEntity()
        this.setTableName(this.tableNameOfPaymentEntity)

proc newPaymentEntity*(): PaymentEntity =
    result = jnewNamed(PaymentEntity(), "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity")
    initPaymentEntity(result)

method getLastId*(this: PaymentEntity, userName: string): string {.base, discardable.} =
        return procCall(AbSqlBean(this).getLargestIntegerInColumnWhere(PaymentData.ID, UserData.USERNAME, userName))

method setDefault*(this: PaymentEntity, userName: string, index: int32) {.base.} =
        try:
            var updateKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            var whereKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            whereKeyAndValue.put(UserData.USERNAME, userName)
            var paymentInterface: PaymentInterface = this.getDefault(userName)
            if (not jIsNil(paymentInterface)):
                updateKeyAndValue.put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING)
                whereKeyAndValue.put(PaymentData.ID, paymentInterface.getId())
                jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyAndValue, updateKeyAndValue)))
            updateKeyAndValue.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
            whereKeyAndValue.put(PaymentData.ID, index.toString())
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereKeyAndValue, updateKeyAndValue)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.putF(this.commonStrings.SUCCESS, this, "setDefault")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.put(this.commonStrings.FAILURE, this, "setDefault", e)

method get*(this: PaymentEntity, userName: string): BasicArrayList {.base, discardable.} =
        try:
            var paymentVector: BasicArrayList = newBasicArrayListD()
            var keyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            keyAndValue.put(UserData.USERNAME, userName)
            var paymentList: BasicArrayList = procCall(AbSqlBean(this).getRows(keyAndValue))
            let size: int32 = paymentList.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var paymentHashMap: HashMap = HashMap(JObject(paymentList.get(index)))
                    var payment: Payment = newPayment(paymentHashMap)
                    if (not jIsNil(payment)):
                        paymentVector.add(payment)
            return paymentVector
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e)
            return nil

method getDefault*(this: PaymentEntity, userName: string): PaymentInterface {.base, discardable.} =
        try:
            var paymentHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var updateKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            updateKeyAndValue.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT)
            updateKeyAndValue.put(UserData.USERNAME, userName)
            paymentHashMap = procCall(AbSqlBean(this).getRow(updateKeyAndValue))
            if (not jIsNil(paymentHashMap)):
                var payment: Payment = newPayment(paymentHashMap)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfPaymentEntity.putF(this.commonStrings.SUCCESS, this, "getDefault")
                return PaymentInterface(JObject(payment))
            else:
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.put(this.commonStrings.FAILURE, this, "getDefault", e)
            return nil

method remove*(this: PaymentEntity, userName: string, index: int32) {.base.} =
        try:
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            whereHashMap.put(UserData.USERNAME, userName)
            whereHashMap.put(PaymentData.ID, jCastString(index.toString()))
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(whereHashMap)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.putF(this.commonStrings.SUCCESS, this, "remove")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.put(this.commonStrings.FAILURE, this, "remove", e)

method add*(this: PaymentEntity, userName: string, paymentInterface: PaymentInterface) {.base.} =
        try:
            var vector: BasicArrayList = newBasicArrayListD()
            vector.add(newPaymentIdGenerator().getNext())
            vector.add(userName)
            vector.add(StringUtil.getInstance().EMPTY_STRING)
            vector.add(paymentInterface.getName())
            vector.add(paymentInterface.getType())
            vector.add(paymentInterface.getExpiration())
            var random: int32 = newRandom().nextInt(SuperCrypt.KEYMAX)
            vector.add(newSuperCrypt(random).encrypt(paymentInterface.getNumber()))
            vector.add(random.toString())
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            vector.add(time)
            jSuperStatement(procCall(AbSqlBean(this).insert(vector)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.putF(this.commonStrings.SUCCESS, this, "add")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfPaymentEntity.put(this.commonStrings.FAILURE, this, "add", e)

method createTableStatement*(this: PaymentEntity): string {.base, discardable.} =
        var entryData: EntryData = EntryData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfPaymentEntity).append(this.sqlStrings.START).append(PaymentData.ID).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append(UserData.USERNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(entryData.DEFAULT).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData.NAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData.TYPE).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData.EXPIRATION).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData.NUMBERStatic).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(entryData.ENCRYPTION).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData.TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(PaymentData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: PaymentEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method drop*(this: PaymentEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: PaymentEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

method dropTable*(this: PaymentEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newPaymentEntityHook0):
    newPaymentEntityHook0 = proc (): AbSqlBean = newPaymentEntity()

