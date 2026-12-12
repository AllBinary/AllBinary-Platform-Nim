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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    PaymentTransactionHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newPaymentTransactionHelper*(hashMap: HashMap, pageContext: PageContext): PaymentTransactionHelper
proc initPaymentTransactionHelper*(this: PaymentTransactionHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: PaymentTransactionHelper): string {.discardable.}
method create*(this: PaymentTransactionHelper): string {.discardable.}
method restore*(this: PaymentTransactionHelper): string {.discardable.}
method backup*(this: PaymentTransactionHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionEntity as TransactionEntityModule
export TransactionEntityModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionHelper(this: PaymentTransactionHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPaymentTransactionHelper*(this: PaymentTransactionHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsPaymentTransactionHelper()
        this.portion = newPortion(hashMap)

proc newPaymentTransactionHelper*(hashMap: HashMap, pageContext: PageContext): PaymentTransactionHelper =
    result = jnewNamed(PaymentTransactionHelper(), "admin.taghelpers.PaymentTransactionHelper")
    initPaymentTransactionHelper(result, hashMap, pageContext)

method drop*(this: PaymentTransactionHelper): string {.discardable.} =
        try:
            var success: string = newTransactionEntity().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: PaymentTransactionHelper): string {.discardable.} =
        try:
            var success: string = newTransactionEntity().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: PaymentTransactionHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(newTransactionEntity(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: PaymentTransactionHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(newTransactionEntity())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newPaymentTransactionHelperHook2):
    newPaymentTransactionHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newPaymentTransactionHelper(hashMap, pageContext)

