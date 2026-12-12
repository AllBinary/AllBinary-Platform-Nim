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
    OrderHistoryHelper* = ref object of BasicTable
        logUtil*: LogUtil
        portion*: Portion

proc newOrderHistoryHelper*(hashMap: HashMap, pageContext: PageContext): OrderHistoryHelper
proc initOrderHistoryHelper*(this: OrderHistoryHelper, hashMap: HashMap, pageContext: PageContext)
method drop*(this: OrderHistoryHelper): string {.discardable.}
method create*(this: OrderHistoryHelper): string {.discardable.}
method restore*(this: OrderHistoryHelper): string {.discardable.}
method backup*(this: OrderHistoryHelper): string {.discardable.}

import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/logic/communication/sql/AbSqlTableUtil as AbSqlTableUtilModule
export AbSqlTableUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryHelper(this: OrderHistoryHelper) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initOrderHistoryHelper*(this: OrderHistoryHelper, hashMap: HashMap, pageContext: PageContext) =
        initBasicTable(this)
        this.initFieldsOrderHistoryHelper()
        this.portion = newPortion(hashMap)

proc newOrderHistoryHelper*(hashMap: HashMap, pageContext: PageContext): OrderHistoryHelper =
    result = jnewNamed(OrderHistoryHelper(), "admin.taghelpers.OrderHistoryHelper")
    initOrderHistoryHelper(result, hashMap, pageContext)

method drop*(this: OrderHistoryHelper): string {.discardable.} =
        try:
            var success: string = OrderHistoryEntityFactory.getInstance().dropTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, this.commonStrings.DROP)
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop order history table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: OrderHistoryHelper): string {.discardable.} =
        try:
            var success: string = OrderHistoryEntityFactory.getInstance().createTable()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "create()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create new order history table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: OrderHistoryHelper): string {.discardable.} =
        try:
            let success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().restoreTable(OrderHistoryEntityFactory.getInstance(), this.portion)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "restore()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: OrderHistoryHelper): string {.discardable.} =
        try:
            var success: string = "Restore Successful"
            let jresult: string = AbSqlTableUtil.getInstance().backupTable(OrderHistoryEntityFactory.getInstance())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "backup()")
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

when declared(newOrderHistoryHelperHook2):
    newOrderHistoryHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): BasicTable = newOrderHistoryHelper(hashMap, pageContext)

