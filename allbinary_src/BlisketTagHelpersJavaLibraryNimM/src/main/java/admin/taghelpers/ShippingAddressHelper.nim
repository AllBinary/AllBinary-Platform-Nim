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
import admin/taghelpers/BasicTable as BasicTableModule
export BasicTableModule

type
    ShippingAddressHelper* = ref object of BasicTable
        logUtil*: LogUtil
        stringUtil*: StringUtil
        weblisketSession*: WeblisketSession
        request*: HttpServletRequest
        userName*: string
        streetAddress*: StreetAddress
        portion*: Portion

proc newShippingAddressHelper*(hashMap: HashMap, pageContext: PageContext): ShippingAddressHelper
proc initShippingAddressHelper*(this: ShippingAddressHelper, hashMap: HashMap, pageContext: PageContext)
method getAddressForm*(this: ShippingAddressHelper) {.base.}
method drop*(this: ShippingAddressHelper): string {.discardable.}
method create*(this: ShippingAddressHelper): string {.discardable.}
method restore*(this: ShippingAddressHelper): string {.discardable.}
method backup*(this: ShippingAddressHelper): string {.discardable.}
method insert*(this: ShippingAddressHelper): string {.base, discardable.}
method update*(this: ShippingAddressHelper): string {.base, discardable.}
method setToBillingAddress*(this: ShippingAddressHelper): string {.base, discardable.}
method delete*(this: ShippingAddressHelper): string {.base, discardable.}
method set*(this: ShippingAddressHelper): string {.base, discardable.}

import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory as BillingAddressesEntityFactoryModule
export BillingAddressesEntityFactoryModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule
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
proc initFieldsShippingAddressHelper(this: ShippingAddressHelper) =
    this.logUtil = LogUtil.getInstance()
    this.stringUtil = StringUtil.getInstance()
    
    
    this.userName = ""
    
    
    discard

proc initShippingAddressHelper*(this: ShippingAddressHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsShippingAddressHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.weblisketSession = newWeblisketSession(hashMap, pageContext)
        this.portion = newPortion(hashMap)
        this.getAddressForm()

proc newShippingAddressHelper*(hashMap: HashMap, pageContext: PageContext): ShippingAddressHelper =
    result = jnewNamed(ShippingAddressHelper(), "admin.taghelpers.ShippingAddressHelper")
    initShippingAddressHelper(result, hashMap, pageContext)

method getAddressForm*(this: ShippingAddressHelper) {.base.} =
        this.userName = this.request.getParameter(UserData.USERNAME)
        if (jIsNil(this.userName)):
            this.userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
        this.streetAddress = newStreetAddress(this.request)

method drop*(this: ShippingAddressHelper): string {.discardable.} =
        try:
            var success: string = newShippingAddressesEntity(this.stringUtil.EMPTY_STRING).drop()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop Admin table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: ShippingAddressHelper): string {.discardable.} =
        try:
            var success: string = newShippingAddressesEntity(this.stringUtil.EMPTY_STRING).createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create user table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: ShippingAddressHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(newShippingAddressesEntity(StringUtil.getInstance().EMPTY_STRING), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: ShippingAddressHelper): string {.discardable.} =
        try:
            let success: string = "Backup Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(newShippingAddressesEntity(StringUtil.getInstance().EMPTY_STRING))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

method insert*(this: ShippingAddressHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Added Shipping Address"
            ShippingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).add(this.streetAddress)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to add Shipping streetAddress"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert", e)
            return error

method update*(this: ShippingAddressHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Updated Shipping Address"
            ShippingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).update(this.streetAddress)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF("Successfull update of a Users Shipping Address table", this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed update of a Users Shipping Address Table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update", e)
            return error

method setToBillingAddress*(this: ShippingAddressHelper): string {.base, discardable.} =
        try:
            var streetAddress: StreetAddress = BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).getDefault()
            if (not jIsNil(streetAddress)):
                ShippingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).add(streetAddress)
                discard
            else:
                return "No Billing Address"
            return StringUtil.getInstance().EMPTY_STRING
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed Setting Shipping address to Billing Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setToBillingAddress()", e)
            return error

method delete*(this: ShippingAddressHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Removed Shipping Address"
            ShippingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).remove(this.streetAddress.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "remove()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to remove Shipping Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "remove()", e)
            return error

method set*(this: ShippingAddressHelper): string {.base, discardable.} =
        try:
            var success: string = "Successfully Set Shipping Address"
            ShippingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).setDefault(this.streetAddress.getId())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "set()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to set Shipping Address"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "set()", e)
            return error

when declared(newShippingAddressHelperHook2):
    newShippingAddressHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newShippingAddressHelper(hashMap, pageContext)

