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
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    PaymentGatewayHelper* = ref object of BasicTable
        logUtil*: LogUtil
        weblisketSession*: WeblisketSession
        httpServletRequest*: HttpServletRequest
        portion*: Portion

proc newPaymentGatewayHelper*(hashMap: HashMap, pageContext: PageContext): PaymentGatewayHelper
proc initPaymentGatewayHelper*(this: PaymentGatewayHelper, hashMap: HashMap, pageContext: PageContext)
method insert*(this: PaymentGatewayHelper): string {.base, discardable.}
method update*(this: PaymentGatewayHelper): string {.base, discardable.}
method delete*(this: PaymentGatewayHelper): string {.base, discardable.}
method drop*(this: PaymentGatewayHelper): string {.discardable.}
method create*(this: PaymentGatewayHelper): string {.discardable.}
method restore*(this: PaymentGatewayHelper): string {.discardable.}
method backup*(this: PaymentGatewayHelper): string {.discardable.}

import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterface as PaymentGatewayInterfaceModule
export PaymentGatewayInterfaceModule
import org/allbinary/business/user/commerce/money/payment/gateway/PaymentGatewayInterfaceFactory as PaymentGatewayInterfaceFactoryModule
export PaymentGatewayInterfaceFactoryModule
import org/allbinary/business/user/commerce/money/payment/types/BasicPaymentTypeUtil as BasicPaymentTypeUtilModule
export BasicPaymentTypeUtilModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory as PaymentGatewayEntityFactoryModule
export PaymentGatewayEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsPaymentGatewayHelper(this: PaymentGatewayHelper) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initPaymentGatewayHelper*(this: PaymentGatewayHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsPaymentGatewayHelper()
        try:
            this.weblisketSession = newWeblisketSession(hashMap, pageContext)
            this.httpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
            this.portion = newPortion(hashMap)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
            raise e

proc newPaymentGatewayHelper*(hashMap: HashMap, pageContext: PageContext): PaymentGatewayHelper =
    result = jnewNamed(PaymentGatewayHelper(), "admin.taghelpers.PaymentGatewayHelper")
    initPaymentGatewayHelper(result, hashMap, pageContext)

method insert*(this: PaymentGatewayHelper): string {.base, discardable.} =
        try:
            var paymentGatewayInterface: PaymentGatewayInterface = newPaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest)
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName())
            PaymentGatewayEntityFactory.getInstance().add(paymentGatewayInterface)
            var success: string = "Successfully Added New Payment Gateway"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return jstr(success) & jstr("<br/>")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br>")

method update*(this: PaymentGatewayHelper): string {.base, discardable.} =
        try:
            var paymentGatewayInterface: PaymentGatewayInterface = newPaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest)
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Gateway Name: ")
                stringBuffer.append(paymentGatewayInterface.getName())
                stringBuffer.append(" HashMap=")
                stringBuffer.append(paymentGatewayInterface.toHashMap(true).toString())
                this.logUtil.putF(stringBuffer.toString(), this, "update()")
            PaymentGatewayEntityFactory.getInstance().update(paymentGatewayInterface)
            var success: string = "Successfully Updated Payment Gateway information"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "update()")
            return jstr(success) & jstr("<br/>")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update payment gateway information"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br/>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br/>")

method delete*(this: PaymentGatewayHelper): string {.base, discardable.} =
        try:
            var paymentGatewayInterface: PaymentGatewayInterface = newPaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest)
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName())
            var storeName: string = paymentGatewayInterface.getStoreName()
            var gatewayName: string = paymentGatewayInterface.getName()
            PaymentGatewayEntityFactory.getInstance().remove(storeName, BasicPaymentTypeUtil.getInstance().get(gatewayName))
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Successfully Removed payment gateway where store name=")
            stringBuffer.append(storeName)
            stringBuffer.append(" and gateway name=")
            stringBuffer.append(gatewayName)
            var success: string = stringBuffer.toString()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return jstr(success) & jstr("<br/>")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to remove payment gateway from table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "remove()", e)
            return jstr(jstr(jstr(jstr(error) & jstr("<br/>")) & jstr("Exception: ")) & jstr(e)) & jstr("<br>")

method drop*(this: PaymentGatewayHelper): string {.discardable.} =
        try:
            var success: string = PaymentGatewayEntityFactory.getInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: PaymentGatewayHelper): string {.discardable.} =
        try:
            var success: string = PaymentGatewayEntityFactory.getInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create payment transaction result table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: PaymentGatewayHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(PaymentGatewayEntityFactory.getInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: PaymentGatewayHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(PaymentGatewayEntityFactory.getInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newPaymentGatewayHelperHook2):
    newPaymentGatewayHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newPaymentGatewayHelper(hashMap, pageContext)

