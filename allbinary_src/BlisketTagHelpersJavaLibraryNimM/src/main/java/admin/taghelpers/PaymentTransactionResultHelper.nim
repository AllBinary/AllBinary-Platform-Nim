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
    PaymentTransactionResultHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newPaymentTransactionResultHelper*(hashMap: HashMap, pageContext: PageContext): PaymentTransactionResultHelper
proc initPaymentTransactionResultHelper*(this: PaymentTransactionResultHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: PaymentTransactionResultHelper): string {.discardable.}
method create*(this: PaymentTransactionResultHelper): string {.discardable.}
method restore*(this: PaymentTransactionResultHelper): string {.discardable.}
method backup*(this: PaymentTransactionResultHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionResultEntity as TransactionResultEntityModule
export TransactionResultEntityModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentTransactionResultHelper(this: PaymentTransactionResultHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initPaymentTransactionResultHelper*(this: PaymentTransactionResultHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsPaymentTransactionResultHelper()
        this.portion = newPortion(hashMap)

proc newPaymentTransactionResultHelper*(hashMap: HashMap, pageContext: PageContext): PaymentTransactionResultHelper =
    result = jnewNamed(PaymentTransactionResultHelper(), "admin.taghelpers.PaymentTransactionResultHelper")
    initPaymentTransactionResultHelper(result, hashMap, pageContext)

method drop*(this: PaymentTransactionResultHelper): string {.discardable.} =
        try:
            var success: string = newTransactionResultEntity().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: PaymentTransactionResultHelper): string {.discardable.} =
        try:
            var success: string = newTransactionResultEntity().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: PaymentTransactionResultHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(newTransactionResultEntity(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: PaymentTransactionResultHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(newTransactionResultEntity())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newPaymentTransactionResultHelperHook2):
    newPaymentTransactionResultHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newPaymentTransactionResultHelper(hashMap, pageContext)

