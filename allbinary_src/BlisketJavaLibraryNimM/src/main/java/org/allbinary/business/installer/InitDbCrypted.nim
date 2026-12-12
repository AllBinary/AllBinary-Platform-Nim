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
# package org.allbinary.business.installer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import org/allbinary/business/init/db/DatabaseConnectionInfoInterface as DatabaseConnectionInfoInterfaceModule
export DatabaseConnectionInfoInterfaceModule
import org/allbinary/business/init/db/HistoryDbInitInfo as HistoryDbInitInfoModule
export HistoryDbInitInfoModule
import org/allbinary/business/init/db/InventoryDbInitInfo as InventoryDbInitInfoModule
export InventoryDbInitInfoModule
import org/allbinary/business/init/db/LogDbInitInfo as LogDbInitInfoModule
export LogDbInitInfoModule
import org/allbinary/business/init/db/StaticPagesDbInitInfo as StaticPagesDbInitInfoModule
export StaticPagesDbInitInfoModule
import org/allbinary/business/init/db/UserDbInitInfo as UserDbInitInfoModule
export UserDbInitInfoModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbDatabaseManagement as AbDatabaseManagementModule
export AbDatabaseManagementModule

#Warning you must have sql root access
type
    InitDbCrypted* = ref object of AbDatabaseManagement
        logUtilOfInitDbCrypted*: LogUtil
        userDbInitInfo*: UserDbInitInfo
        inventoryDbInitInfo*: InventoryDbInitInfo
        historyDbInitInfo*: HistoryDbInitInfo
        staticpagesDbInitInfo*: StaticPagesDbInitInfo
        logDbInitInfo*: LogDbInitInfo
        SQL_FILE*: string

proc newInitDbCrypted*(databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): InitDbCrypted
proc initInitDbCrypted*(this: InitDbCrypted, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface)
method addUsers*(this: InitDbCrypted): bool {.base, discardable.}
method addDatabases*(this: InitDbCrypted): bool {.base, discardable.}
method addTables*(this: InitDbCrypted): bool {.base, discardable.}

import org/allbinary/business/init/InitInfoEntity as InitInfoEntityModule
export InitInfoEntityModule
import org/allbinary/business/init/db/DbConnectionInfo as DbConnectionInfoModule
export DbConnectionInfoModule
import org/allbinary/data/tables/context/module/storefronts/StoreFrontsEntityFactory as StoreFrontsEntityFactoryModule
export StoreFrontsEntityFactoryModule
import org/allbinary/data/tables/log/LogTableEntityFactory as LogTableEntityFactoryModule
export LogTableEntityFactoryModule
import org/allbinary/data/tables/staticpages/StaticPagesEntityFactory as StaticPagesEntityFactoryModule
export StaticPagesEntityFactoryModule
import org/allbinary/data/tables/transform/info/TransformInfoEntityBuilder as TransformInfoEntityBuilderModule
export TransformInfoEntityBuilderModule
import org/allbinary/data/tables/user/UserEntityFactory as UserEntityFactoryModule
export UserEntityFactoryModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntityFactory as BillingAddressesEntityFactoryModule
export BillingAddressesEntityFactoryModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntityFactory as ShippingAddressesEntityFactoryModule
export ShippingAddressesEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityFactory as OrderHistoryEntityFactoryModule
export OrderHistoryEntityFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityFactory as OrderItemsEntityFactoryModule
export OrderItemsEntityFactoryModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntityFactory as PaymentEntityFactoryModule
export PaymentEntityFactoryModule
import org/allbinary/data/tables/user/commerce/money/payment/gateway/PaymentGatewayEntityFactory as PaymentGatewayEntityFactoryModule
export PaymentGatewayEntityFactoryModule
import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionEntityFactory as TransactionEntityFactoryModule
export TransactionEntityFactoryModule
import org/allbinary/data/tables/user/commerce/money/payment/transaction/TransactionResultEntityFactory as TransactionResultEntityFactoryModule
export TransactionResultEntityFactoryModule
import org/allbinary/data/tables/user/quoterequest/QuoteRequestEntityFactory as QuoteRequestEntityFactoryModule
export QuoteRequestEntityFactoryModule
import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/DataOutputStreamFactory as DataOutputStreamFactoryModule
export DataOutputStreamFactoryModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsInitDbCrypted(this: InitDbCrypted) =
    this.logUtilOfInitDbCrypted = LogUtil.getInstance()
    
    
    
    
    
    this.SQL_FILE = "initWeblisket.sql"
    discard

proc initInitDbCrypted*(this: InitDbCrypted, databaseConnectionInfoInterface: DatabaseConnectionInfoInterface) =
        initAbDatabaseManagement(this, DbConnectionInfo(JObject(databaseConnectionInfoInterface)))
        this.initFieldsInitDbCrypted()

proc newInitDbCrypted*(databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): InitDbCrypted =
    result = jnewNamed(InitDbCrypted(), "org.allbinary.business.installer.InitDbCrypted")
    initInitDbCrypted(result, databaseConnectionInfoInterface)

method addUsers*(this: InitDbCrypted): bool {.base, discardable.} =
        try:
            this.logUtilOfInitDbCrypted.putF(this.commonStrings.START, this, this.METHOD_ADD_USERS)
            this.userDbInitInfo = newUserDbInitInfo()
            this.inventoryDbInitInfo = newInventoryDbInitInfo()
            this.historyDbInitInfo = newHistoryDbInitInfo()
            this.staticpagesDbInitInfo = newStaticPagesDbInitInfo()
            this.logDbInitInfo = newLogDbInitInfo()
            var CUSTOMERDB: string = this.userDbInitInfo.getName()
            var CUSTOMERDBUSER: string = this.userDbInitInfo.getUserName()
            var CUSTOMERDBPASSWORD: string = this.userDbInitInfo.getPassword()
            if (not this.addDbUser(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_USER) & jstr(CUSTOMERDBUSER), this, this.METHOD_ADD_USERS)
                return false
            var INVENTORYDB: string = this.inventoryDbInitInfo.getName()
            var INVENTORYDBUSER: string = this.inventoryDbInitInfo.getUserName()
            var INVENTORYDBPASSWORD: string = this.inventoryDbInitInfo.getPassword()
            if (not this.addDbUser(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_USER) & jstr(INVENTORYDBUSER), this, this.METHOD_ADD_USERS)
                return false
            var HISTORYDB: string = this.historyDbInitInfo.getName()
            var HISTORYDBUSER: string = this.historyDbInitInfo.getUserName()
            var HISTORYDBPASSWORD: string = this.historyDbInitInfo.getPassword()
            if (not this.addDbUser(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_USER) & jstr(HISTORYDBUSER), this, this.METHOD_ADD_USERS)
                return false
            var STATICPAGESDB: string = this.staticpagesDbInitInfo.getName()
            var STATICPAGESDBUSER: string = this.staticpagesDbInitInfo.getUserName()
            var STATICPAGESDBPASSWORD: string = this.staticpagesDbInitInfo.getPassword()
            if (not this.addDbUser(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_USER) & jstr(STATICPAGESDBUSER), this, this.METHOD_ADD_USERS)
                return false
            var LOGDB: string = this.logDbInitInfo.getName()
            var LOGDBUSER: string = this.logDbInitInfo.getUserName()
            var LOGDBPASSWORD: string = this.logDbInitInfo.getPassword()
            if (not this.addDbUser(LOGDB, LOGDBUSER, LOGDBPASSWORD)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_USER) & jstr(LOGDBUSER), this, this.METHOD_ADD_USERS)
                return false
            this.logUtilOfInitDbCrypted.putF(this.commonStrings.END, this, this.METHOD_ADD_USERS)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfInitDbCrypted.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_USERS, e)
            return true

method addDatabases*(this: InitDbCrypted): bool {.base, discardable.} =
        try:
            this.logUtilOfInitDbCrypted.putF(this.commonStrings.START, this, this.METHOD_ADD_DATABASES)
            this.userDbInitInfo = newUserDbInitInfo()
            this.inventoryDbInitInfo = newInventoryDbInitInfo()
            this.historyDbInitInfo = newHistoryDbInitInfo()
            this.staticpagesDbInitInfo = newStaticPagesDbInitInfo()
            this.logDbInitInfo = newLogDbInitInfo()
            var CUSTOMERDB: string = this.userDbInitInfo.getName()
            if (not this.addDb(CUSTOMERDB)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(CUSTOMERDB), this, this.METHOD_ADD_DATABASES)
                return false
            var INVENTORYDB: string = this.inventoryDbInitInfo.getName()
            if (not this.addDb(INVENTORYDB)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(INVENTORYDB), this, this.METHOD_ADD_DATABASES)
                return false
            var HISTORYDB: string = this.historyDbInitInfo.getName()
            if (not this.addDb(HISTORYDB)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(HISTORYDB), this, this.METHOD_ADD_DATABASES)
                return false
            var STATICPAGESDB: string = this.staticpagesDbInitInfo.getName()
            if (not this.addDb(STATICPAGESDB)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(STATICPAGESDB), this, this.METHOD_ADD_DATABASES)
                return false
            var LOGDB: string = this.logDbInitInfo.getName()
            if (not this.addDb(LOGDB)):
                this.logUtilOfInitDbCrypted.putF(jstr(this.UNABLE_TO_CREATE_DATABASE) & jstr(LOGDB), this, this.METHOD_ADD_DATABASES)
                return false
            var file: AbFile = FileFactory.getInstance().getInstance(this.SQL_FILE)
            file.createNewFile()
            var idOutData: AbDataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file)
            idOutData.writeBytes(this.sqlCommandLog.toString())
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfInitDbCrypted.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_DATABASES, e)
            return true

method addTables*(this: InitDbCrypted): bool {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            this.logUtilOfInitDbCrypted.putF(this.commonStrings.START, this, this.METHOD_ADD_TABLES)
            stringBuffer.append(UserEntityFactory.getInstance().createTable())
            stringBuffer.append(StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance().createTable())
            stringBuffer.append(BillingAddressesEntityFactory.getInstance().getInstance(this.stringUtil.EMPTY_STRING).createTable())
            stringBuffer.append(ShippingAddressesEntityFactory.getInstance().getInstance(this.stringUtil.EMPTY_STRING).createTable())
            stringBuffer.append(PaymentEntityFactory.getInstance().getPaymentEntityInstance().createTable())
            stringBuffer.append(QuoteRequestEntityFactory.getInstance().getQuoteRequestEntityInstance().createTable())
            stringBuffer.append(OrderHistoryEntityFactory.getInstance().createTable())
            stringBuffer.append(OrderItemsEntityFactory.getInstance().createTable())
            stringBuffer.append(TransactionEntityFactory.getInstance().getTransactionEntityInstance().createTable())
            stringBuffer.append(TransactionResultEntityFactory.getInstance().getTransactionResultEntityInstance().createTable())
            stringBuffer.append(PaymentGatewayEntityFactory.getInstance().createTable())
            stringBuffer.append(InventoryEntityFactory.getInstance().getInventoryEntityInstance().createTable())
            stringBuffer.append(newInitInfoEntity().createTable())
            stringBuffer.append(LogTableEntityFactory.getInstance().getLogTableEntityInstance().createTable())
            stringBuffer.append(StaticPagesEntityFactory.getInstance().getStaticPagesEntityInstance().createTable())
            stringBuffer.append(TransformInfoEntityBuilder.getInstance().createTable())
            this.logUtilOfInitDbCrypted.putF(jstr(this.ADD_TABLES_RESULTS_LABEL) & jstr(stringBuffer.toString()), this, this.METHOD_ADD_TABLES)
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfInitDbCrypted.put(this.commonStrings.EXCEPTION, this, this.METHOD_ADD_TABLES, e)
            return false

when declared(newInitDbCryptedHook1):
    newInitDbCryptedHook1 = proc (databaseConnectionInfoInterface: DatabaseConnectionInfoInterface): AbDatabaseManagement = newInitDbCrypted(databaseConnectionInfoInterface)

