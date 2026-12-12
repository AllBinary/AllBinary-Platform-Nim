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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/installer/Portion as PortionModule
export PortionModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/Table as TableModule
export TableModule

type
    PaymentHelper* = ref object of Table
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        request*: HttpServletRequest
        value*: string
        portion*: Portion

proc newPaymentHelper*(hashMap: HashMap, pageContext: PageContext): PaymentHelper
proc initPaymentHelper*(this: PaymentHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: PaymentHelper) {.base.}
method insert*(this: PaymentHelper): string {.discardable.}
method select*(this: PaymentHelper): string {.base, discardable.}
method delete*(this: PaymentHelper): string {.discardable.}
method drop*(this: PaymentHelper): string {.discardable.}
method create*(this: PaymentHelper): string {.discardable.}
method restore*(this: PaymentHelper): string {.discardable.}
method backup*(this: PaymentHelper): string {.discardable.}
method update*(this: PaymentHelper): string {.discardable.}

import org/allbinary/business/user/commerce/money/payment/PaymentFactory as PaymentFactoryModule
export PaymentFactoryModule
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntity as PaymentEntityModule
export PaymentEntityModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityFactory as PaymentEntityFactoryModule
export PaymentEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentHelper(this: PaymentHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    this.value = ""
    
    discard

proc initPaymentHelper*(this: PaymentHelper, hashMap: HashMap, pageContext: PageContext) =
        initTable(this)
        this.initFieldsPaymentHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.portion = newPortion(hashMap)
        this.getFormData()

proc newPaymentHelper*(hashMap: HashMap, pageContext: PageContext): PaymentHelper =
    result = jnewNamed(PaymentHelper(), "admin.taghelpers.PaymentHelper")
    initPaymentHelper(result, hashMap, pageContext)

method getFormData*(this: PaymentHelper) {.base.} =
        this.value = this.request.getParameter("VALUE")

method insert*(this: PaymentHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Added Payment"
            var paymentEntity: PaymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance()
            var paymentInterface: PaymentInterface = PaymentFactory.getInstance(this.request)
            paymentEntity.add(this.weblisketSession.getUserName(), paymentInterface)
            paymentEntity.setDefault(this.weblisketSession.getUserName(), paymentEntity.getLastId(this.weblisketSession.getUserName()))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "addPayment()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add Payment"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addPayment()", e)
            return error

method select*(this: PaymentHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Selected Payment"
            var paymentEntity: PaymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance()
            paymentEntity.setDefault(this.weblisketSession.getUserName(), this.value)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "selectPayment()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to select Payment"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "selectPayment()", e)
            return error

method delete*(this: PaymentHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Removed Payment"
            var paymentEntity: PaymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance()
            paymentEntity.remove(this.weblisketSession.getUserName(), this.value)
            var paymentInterface: PaymentInterface = paymentEntity.getDefault(this.weblisketSession.getUserName())
            if (jIsNil(paymentInterface)):
                paymentEntity.setDefault(this.weblisketSession.getUserName(), paymentEntity.getLastId(this.weblisketSession.getUserName()))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "removePayment()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to remove Payment"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removePayment()", e)
            return error

method drop*(this: PaymentHelper): string {.discardable.} =
        try:
            var paymentEntity: PaymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance()
            var success: string = paymentEntity.dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop Admin table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: PaymentHelper): string {.discardable.} =
        try:
            var paymentEntity: PaymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance()
            var success: string = paymentEntity.createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create user table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: PaymentHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(PaymentEntityFactory.getInstance().getPaymentEntityInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: PaymentHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(PaymentEntityFactory.getInstance().getPaymentEntityInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

method update*(this: PaymentHelper): string {.discardable.} =
        return this.commonStrings.NOT_IMPLEMENTED

when declared(newPaymentHelperHook2):
    newPaymentHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): Table = newPaymentHelper(hashMap, pageContext)

