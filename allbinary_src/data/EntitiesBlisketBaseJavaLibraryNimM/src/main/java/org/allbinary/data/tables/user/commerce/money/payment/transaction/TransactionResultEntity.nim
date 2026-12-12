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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResultInterface as TransactionResultInterfaceModule
export TransactionResultInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionResultEntityInterface as TransactionResultEntityInterfaceModule
export TransactionResultEntityInterfaceModule

type
    TransactionResultEntity* = ref object of AbSqlBean
        logUtilOfTransactionResultEntity*: LogUtil
        tableNameOfTransactionResultEntity*: string

converter jAsTransactionResultEntityInterface*(value: TransactionResultEntity): TransactionResultEntityInterface = cast[TransactionResultEntityInterface](value)
converter jAsBasicDataTableInterface*(value: TransactionResultEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newTransactionResultEntity*(): TransactionResultEntity
proc initTransactionResultEntity*(this: TransactionResultEntity)
method remove*(this: TransactionResultEntity, userName: string, orderNumber: string) {.base.}
method add*(this: TransactionResultEntity, userName: string, orderNumber: string, transactionResultInterface: TransactionResultInterface) {.base.}
method getTransactionResultInterface*(this: TransactionResultEntity, orderNumber: string): TransactionResultInterface {.base, discardable.}
method createTableStatement*(this: TransactionResultEntity): string {.base, discardable.}
method createTable*(this: TransactionResultEntity): string {.base, discardable.}
method dropTable*(this: TransactionResultEntity): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionKeysFactory as PaymentTransactionKeysFactoryModule
export PaymentTransactionKeysFactoryModule
import org/allbinary/business/user/commerce/money/payment/gateway/transaction/TransactionResult as TransactionResultModule
export TransactionResultModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransactionResultEntity(this: TransactionResultEntity) =
    this.logUtilOfTransactionResultEntity = LogUtil.getInstance()
    this.tableNameOfTransactionResultEntity = "vresults"
    discard

proc initTransactionResultEntity*(this: TransactionResultEntity) =
        initAbSqlBean(this, newUserDbInitInfo())
        this.initFieldsTransactionResultEntity()
        this.setTableName(this.tableNameOfTransactionResultEntity)

proc newTransactionResultEntity*(): TransactionResultEntity =
    result = jnewNamed(TransactionResultEntity(), "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntity")
    initTransactionResultEntity(result)

method remove*(this: TransactionResultEntity, userName: string, orderNumber: string) {.base.} =
        try:
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            whereHashMap.put(OrderData.ID, jCastString(orderNumber))
            whereHashMap.put(UserData.USERNAME, userName)
            jSuperStatement(procCall(AbSqlBean(this).deleteWhere(whereHashMap)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransactionResultEntity.putF(this.commonStrings.SUCCESS, this, "remove")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransactionResultEntity.put(this.commonStrings.FAILURE, this, "remove", e)

method add*(this: TransactionResultEntity, userName: string, orderNumber: string, transactionResultInterface: TransactionResultInterface) {.base.} =
        try:
            var values: BasicArrayList = newBasicArrayListD()
            values.add(orderNumber)
            values.add(userName)
            values.addAllList(transactionResultInterface.getValues())
            var calendar: Calendar = Calendar.getInstance()
            var time: string = calendar.getTimeInMillis().toString()
            values.add(time)
            values.add(time)
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransactionResultEntity.putF(this.commonStrings.SUCCESS, this, "add")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransactionResultEntity.put(this.commonStrings.FAILURE, this, "add", e)

method getTransactionResultInterface*(this: TransactionResultEntity, orderNumber: string): TransactionResultInterface {.base, discardable.} =
        try:
            var resultHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var updateKeyAndValue: HashMap = StdUtil.getInstance().createHashMap()
            updateKeyAndValue.put(OrderData.ID, orderNumber)
            resultHashMap = procCall(AbSqlBean(this).getRow(updateKeyAndValue))
            if (not jIsNil(resultHashMap)):
                var transactionResult: TransactionResult = newTransactionResult(resultHashMap)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                    this.logUtilOfTransactionResultEntity.putF(this.commonStrings.SUCCESS, this, "getTransactionResultInterface")
                return TransactionResultInterface(JObject(transactionResult))
            else:
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfTransactionResultEntity.put(this.commonStrings.FAILURE, this, "getTransactionResultInterface", e)
            return nil

method createTableStatement*(this: TransactionResultEntity): string {.base, discardable.} =
        let paymentTransactionKeysFactory: PaymentTransactionKeysFactory = PaymentTransactionKeysFactory.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(this.sqlStrings.CREATE_TABLE).append(this.tableNameOfTransactionResultEntity).append(this.sqlStrings.START).append(OrderData.ID).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(UserData.USERNAME).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.RESULT.toString()).append(this.sqlTypeStrings.MAX_INT_NOT_NULL).append(paymentTransactionKeysFactory.PNREF.toString()).append(this.sqlTypeStrings.TWELVE_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.RESPMSG.toString()).append(this.sqlTypeStrings.BLOB_NOT_NULL).append(paymentTransactionKeysFactory.AUTHCODE.toString()).append(this.sqlTypeStrings.SIX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory.AVSADDR.toString()).append(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.AVSZIP.toString()).append(this.sqlTypeStrings.ONE_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory.ORIGRESULT.toString()).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory.STATUS.toString()).append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.FRAUDCODE.toString()).append(this.sqlTypeStrings.TWO_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.FRAUDMSG.toString()).append(this.sqlTypeStrings.MAX_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.ERRCODE.toString()).append(this.sqlTypeStrings.MAX_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.SCORE.toString()).append(this.sqlTypeStrings.THREE_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory.REASON1.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.REASON2.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.REASON3.toString())
        stringBuffer.append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION1.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION2.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION3.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION4.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION5.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION6.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory.EXCEPTION7.toString()).append(this.sqlTypeStrings.FOUR_INT_NOT_NULL).append(EntryData.getInstance().LASTMODIFIED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData.getInstance().TIMECREATED).append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(this.sqlStrings.PRIMARY_KEY).append(OrderData.ID).append(this.sqlStrings.END)
        return stringBuffer.toString()

method createTable*(this: TransactionResultEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: TransactionResultEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

when declared(newTransactionResultEntityHook0):
    newTransactionResultEntityHook0 = proc (): AbSqlBean = newTransactionResultEntity()

