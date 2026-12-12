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
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import admin/taghelpers/Table as TableModule
export TableModule

type
    BillingAddressHelper* = ref object of Table
        logUtil*: LogUtil
        stringUtil*: StringUtil
        weblisketSession*: WeblisketSession
        request*: HttpServletRequest
        userName*: string
        streetAddress*: StreetAddress
        portion*: Portion

proc newBillingAddressHelper*(hashMap: HashMap, pageContext: PageContext): BillingAddressHelper
proc initBillingAddressHelper*(this: BillingAddressHelper, hashMap: HashMap, pageContext: PageContext)
method getAddressForm*(this: BillingAddressHelper) {.base.}
method drop*(this: BillingAddressHelper): string {.discardable.}
method create*(this: BillingAddressHelper): string {.discardable.}
method restore*(this: BillingAddressHelper): string {.discardable.}
method backup*(this: BillingAddressHelper): string {.discardable.}
method insert*(this: BillingAddressHelper): string {.discardable.}
method update*(this: BillingAddressHelper): string {.discardable.}
method setToShippingAddress*(this: BillingAddressHelper): string {.base, discardable.}
method delete*(this: BillingAddressHelper): string {.discardable.}
method set*(this: BillingAddressHelper): string {.base, discardable.}

import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntity as BillingAddressesEntityModule
export BillingAddressesEntityModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory as BillingAddressesEntityFactoryModule
export BillingAddressesEntityFactoryModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory as ShippingAddressesEntityFactoryModule
export ShippingAddressesEntityFactoryModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionData as WeblisketSessionDataModule
export WeblisketSessionDataModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBillingAddressHelper(this: BillingAddressHelper) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    
    
    this.userName = ""
    
    
    discard

proc initBillingAddressHelper*(this: BillingAddressHelper, hashMap: HashMap, pageContext: PageContext) =
        initTable(this)
        this.initFieldsBillingAddressHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.portion = newPortion(hashMap)
        this.getAddressForm()

proc newBillingAddressHelper*(hashMap: HashMap, pageContext: PageContext): BillingAddressHelper =
    result = jnewNamed(BillingAddressHelper(), "admin.taghelpers.BillingAddressHelper")
    initBillingAddressHelper(result, hashMap, pageContext)

method getAddressForm*(this: BillingAddressHelper) {.base.} =
        this.userName = this.request.getParameter(UserData.USERNAME)
        if (jIsNil(this.userName)):
            this.userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
        this.streetAddress = newStreetAddress(this.request)

method drop*(this: BillingAddressHelper): string {.discardable.} =
        try:
            var success: string = newBillingAddressesEntity(this.stringUtil.EMPTY_STRING).drop()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop Admin table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: BillingAddressHelper): string {.discardable.} =
        try:
            var success: string = newBillingAddressesEntity(this.stringUtil.EMPTY_STRING).createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create user table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: BillingAddressHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let billingAddressesEntity: BillingAddressesEntity = newBillingAddressesEntity(StringUtil.getInstance().EMPTY_STRING)
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(billingAddressesEntity, this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: BillingAddressHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(newBillingAddressesEntity(StringUtil.getInstance().EMPTY_STRING))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

method insert*(this: BillingAddressHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Added Billing Address"
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).add(this.streetAddress)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "add()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add Billing Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e)
            return error

method update*(this: BillingAddressHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Updated Billing Address"
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).update(this.streetAddress)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfull update of a user Billing Address table", this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed update of a User Billing Address Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method setToShippingAddress*(this: BillingAddressHelper): string {.base, discardable.} =
        try:
            var shippingAddressesEntityFactory: ShippingAddressesEntityFactory = ShippingAddressesEntityFactory.getInstance()
            var streetAddress: StreetAddress = shippingAddressesEntityFactory.getInstance(this.weblisketSession.getUserName()).getDefault()
            if (not jIsNil(streetAddress)):
                shippingAddressesEntityFactory.getInstance(this.weblisketSession.getUserName()).add(streetAddress)
                discard
            else:
                return "No Shipping Address"
            return StringUtil.getInstance().EMPTY_STRING
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to Set Billing address to Shipping Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setToShippingAddress()", e)
            return error

method delete*(this: BillingAddressHelper): string {.discardable.} =
        try:
            var success: string = "Successfully Removed Billing Address"
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).remove(this.streetAddress.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to remove Billing Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method set*(this: BillingAddressHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Set Billing Address"
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).setDefault(this.streetAddress.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "set()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set billing Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "set()", e)
            return error

when declared(newBillingAddressHelperHook2):
    newBillingAddressHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): Table = newBillingAddressHelper(hashMap, pageContext)

