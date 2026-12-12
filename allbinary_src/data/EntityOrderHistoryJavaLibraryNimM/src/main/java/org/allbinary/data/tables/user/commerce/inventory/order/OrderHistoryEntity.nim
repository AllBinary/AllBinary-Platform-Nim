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
# package org.allbinary.data.tables.user.commerce.inventory.order

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/lang/Float as FloatModule
export FloatModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Random as RandomModule
export RandomModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/Order as OrderModule
export OrderModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistory as OrderHistoryModule
export OrderHistoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderHistoryEntityInterface as OrderHistoryEntityInterfaceModule
export OrderHistoryEntityInterfaceModule

type
    OrderHistoryEntity* = ref object of AbSqlBean
        logUtilOfOrderHistoryEntity*: LogUtil
        tableNameOfOrderHistoryEntity*: string

converter jAsOrderHistoryEntityInterface*(value: OrderHistoryEntity): OrderHistoryEntityInterface = cast[OrderHistoryEntityInterface](value)
converter jAsBasicDataTableInterface*(value: OrderHistoryEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newOrderHistoryEntity*(): OrderHistoryEntity
proc initOrderHistoryEntity*(this: OrderHistoryEntity)
method insert*(this: OrderHistoryEntity, userName: string, order: Order) {.base.}
method insert*(this: OrderHistoryEntity, values: BasicArrayList)
method setStatus*(this: OrderHistoryEntity, orderId: string, status: string) {.base.}
method setPaymentMethod*(this: OrderHistoryEntity, orderId: string, paymentMethod: string) {.base.}
method getStoreOrders*(this: OrderHistoryEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.}
method getOrders*(this: OrderHistoryEntity, userName: string): BasicArrayList {.base, discardable.}
method getOrders*(this: OrderHistoryEntity, status: string, fromDate: string, toDate: string): BasicArrayList {.base, discardable.}
method getOrders*(this: OrderHistoryEntity, fromDate: string, toDate: string): BasicArrayList {.base, discardable.}
method getOrder*(this: OrderHistoryEntity, id: string): OrderHistory {.base, discardable.}
method createTableStatement*(this: OrderHistoryEntity): string {.base, discardable.}
method createTable*(this: OrderHistoryEntity): string {.base, discardable.}
method dropTable*(this: OrderHistoryEntity): string {.discardable.}
method update*(this: OrderHistoryEntity, whereHashMap: HashMap, orderHashMap: HashMap) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/HistoryDbInitInfo as HistoryDbInitInfoModule
export HistoryDbInitInfoModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/address/BillingAddressData as BillingAddressDataModule
export BillingAddressDataModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/basket/Basket as BasketModule
export BasketModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/money/payment/PaymentData as PaymentDataModule
export PaymentDataModule
import org/allbinary/business/user/commerce/money/payment/PaymentInterface as PaymentInterfaceModule
export PaymentInterfaceModule
import org/allbinary/business/user/commerce/money/tax/TaxFactory as TaxFactoryModule
export TaxFactoryModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethods as ShippingMethodsModule
export ShippingMethodsModule
import org/allbinary/business/user/commerce/shipping/modules/ShippingInterface as ShippingInterfaceModule
export ShippingInterfaceModule
import org/allbinary/data/generator/OrderHistoryIdGenerator as OrderHistoryIdGeneratorModule
export OrderHistoryIdGeneratorModule
import org/allbinary/data/tables/TableDataFactory as TableDataFactoryModule
export TableDataFactoryModule
import org/allbinary/data/tables/user/address/billing/BillingAddressesEntity as BillingAddressesEntityModule
export BillingAddressesEntityModule
import org/allbinary/data/tables/user/address/shipping/ShippingAddressesEntity as ShippingAddressesEntityModule
export ShippingAddressesEntityModule
import org/allbinary/data/tables/user/commerce/money/payment/PaymentEntity as PaymentEntityModule
export PaymentEntityModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/control/crypt/SuperCrypt as SuperCryptModule
export SuperCryptModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory as ServiceClientInformationInterfaceFactoryModule
export ServiceClientInformationInterfaceFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderHistoryEntity(this: OrderHistoryEntity) =
    this.logUtilOfOrderHistoryEntity = LogUtil.getInstance()
    this.tableNameOfOrderHistoryEntity = "orderhistory"
    discard

proc initOrderHistoryEntity*(this: OrderHistoryEntity) =
        initAbSqlBean(this, newHistoryDbInitInfo())
        this.initFieldsOrderHistoryEntity()
        this.setTableName(this.tableNameOfOrderHistoryEntity)

proc newOrderHistoryEntity*(): OrderHistoryEntity =
    result = jnewNamed(OrderHistoryEntity(), "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity")
    initOrderHistoryEntity(result)

method insert*(this: OrderHistoryEntity, userName: string, order: Order) {.base.} =
        let vector: BasicArrayList = newBasicArrayListD()
        try:
            let paymentInterface: PaymentInterface = newPaymentEntity().getDefault(userName)
            let billingAddress: StreetAddress = newBillingAddressesEntity(userName).getDefault()
            let shippingAddress: StreetAddress = newShippingAddressesEntity(userName).getDefault()
            let abeClientInformation: AbeClientInformationInterface = ServiceClientInformationInterfaceFactory.getInstance()
            let storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(order.getStoreName())
            let shippingInterface: ShippingInterface = newShippingMethods(abeClientInformation, storeFrontInterface).getShippingInterface(order.getShippingMethod())
            let shippingCost: Money = shippingInterface.getCost(order)
            let basketInterface: BasketInterface = order.getBasket()
            let subTotal: Money = basketInterface.getSubTotal()
            let taxRate: float32 = jUnboxFloat(TaxFactory.getInstance().getInstance(abeClientInformation, storeFrontInterface).getTaxRate(shippingAddress, storeFrontInterface))
            let tax: Money = newMoney()
            let total: Money = newMoney()
            total.add(shippingCost.toString())
            total.add(subTotal.toString())
            tax.add(total.toString())
            tax.multiply(taxRate)
            total.add(tax.toString())
            let empty: string = StringUtil.getInstance().EMPTY_STRING
            vector.add(newOrderHistoryIdGenerator().getNext())
            let ZERO: string = TableDataFactory.getInstance().ZERO_STRING
            vector.add(order.getId())
            vector.add(userName)
            vector.add(order.getStoreName())
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            vector.add(ZERO)
            vector.add(time)
            vector.add(ZERO)
            vector.add(ZERO)
            vector.add(OrderHistoryData.PREPROCESSING)
            vector.add(order.getPaymentMethod())
            if (not jIsNil(paymentInterface)):
                vector.add(paymentInterface.getName())
                vector.add(paymentInterface.getType())
                vector.add(paymentInterface.getExpiration())
                var random: int32 = newRandom().nextInt(SuperCrypt.KEYMAX)
                vector.add(newSuperCrypt(random).encrypt(paymentInterface.getNumber()))
                vector.add(random.toString())
                discard
            else:
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(ZERO)
            if (not jIsNil(billingAddress)):
                vector.add(billingAddress.getName())
                vector.add(billingAddress.getStreet())
                vector.add(billingAddress.getCity())
                vector.add(billingAddress.getState())
                vector.add(billingAddress.getCode())
                vector.add(billingAddress.getCountry())
                discard
            else:
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
            if (not jIsNil(shippingAddress)):
                vector.add(shippingAddress.getName())
                vector.add(shippingAddress.getStreet())
                vector.add(shippingAddress.getCity())
                vector.add(shippingAddress.getState())
                vector.add(shippingAddress.getCode())
                vector.add(shippingAddress.getCountry())
                discard
            else:
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
            vector.add(order.getShippingMethod())
            vector.add(subTotal.toString())
            vector.add(shippingCost.toString())
            vector.add(tax.toString())
            vector.add(total.toString())
            vector.add(order.getSpecial())
            vector.add(order.getUserComments())
            vector.add(order.getUserCancelComments())
            vector.add(order.getStoreComments())
            vector.add(order.getStoreCancelComments())
            this.insert(vector)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.put(jstr("Command Failed: ") & jstr(vector), this, this.INSERT, e)

method insert*(this: OrderHistoryEntity, values: BasicArrayList) =
        try:
            jSuperStatement(procCall(AbSqlBean(this).insert(values)))
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.putF(this.commonStrings.SUCCESS, this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.put(this.commonStrings.FAILURE, this, this.INSERT, e)

method setStatus*(this: OrderHistoryEntity, orderId: string, status: string) {.base.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var updateHashMap: HashMap = StdUtil.getInstance().createHashMap()
            updateHashMap.put(OrderHistoryData.STATUS, status)
            if jCompareTo(status, OrderHistoryData.CANCELLED) == 0:
                updateHashMap.put(OrderHistoryData.CANCELDATE, time)
                discard
            elif jCompareTo(status, OrderHistoryData.SHIPPED) == 0:
                updateHashMap.put(OrderHistoryData.SHIPPEDDATE, time)
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(OrderData.ID, orderId, updateHashMap)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.put(this.commonStrings.FAILURE, this, "setStatus", e)

method setPaymentMethod*(this: OrderHistoryEntity, orderId: string, paymentMethod: string) {.base.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var updateHashMap: HashMap = StdUtil.getInstance().createHashMap()
            updateHashMap.put(PaymentData.METHOD, paymentMethod)
            updateHashMap.put(OrderHistoryData.TRANSDATE, time)
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(OrderData.ID, orderId, updateHashMap)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderHistoryEntity.put(this.commonStrings.FAILURE, this, "setPaymentMethod", e)

method getStoreOrders*(this: OrderHistoryEntity, storeFrontInterface: StoreFrontInterface): BasicArrayList {.base, discardable.} =
        var orderReviewVector: BasicArrayList = newBasicArrayListD()
        var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
        whereHashMap.put(StoreFrontData.getInstance().NAME, storeFrontInterface.getName())
        var orderHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(whereHashMap))
        var size: int32 = orderHashMapVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var orderReviewHashMap: HashMap = HashMap(JObject(orderHashMapVector.get(i)))
                var orderReview: OrderHistory = newOrderHistory(newBasket(), orderReviewHashMap)
                orderReviewVector.add(orderReview)
        return orderReviewVector

method getOrders*(this: OrderHistoryEntity, userName: string): BasicArrayList {.base, discardable.} =
        var orderReviewVector: BasicArrayList = newBasicArrayListD()
        var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
        whereHashMap.put(UserData.USERNAME, userName)
        var orderHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRows(whereHashMap))
        let size: int32 = orderHashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var orderReviewHashMap: HashMap = HashMap(JObject(orderHashMapVector.get(index)))
                var orderReview: OrderHistory = newOrderHistory(newBasket(), orderReviewHashMap)
                orderReviewVector.add(orderReview)
        return orderReviewVector

method getOrders*(this: OrderHistoryEntity, status: string, fromDate: string, toDate: string): BasicArrayList {.base, discardable.} =
        var orderReviewVector: BasicArrayList = newBasicArrayListD()
        var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
        whereHashMap.put(OrderHistoryData.STATUS, status)
        var orderHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRowsWhereBetween(whereHashMap, OrderHistoryData.ORDERDATE, fromDate, toDate))
        let size: int32 = orderHashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var orderReviewHashMap: HashMap = HashMap(JObject(orderHashMapVector.get(index)))
                var orderReview: OrderHistory = newOrderHistory(newBasket(), orderReviewHashMap)
                orderReviewVector.add(orderReview)
        return orderReviewVector

method getOrders*(this: OrderHistoryEntity, fromDate: string, toDate: string): BasicArrayList {.base, discardable.} =
        var orderReviewVector: BasicArrayList = newBasicArrayListD()
        var orderHashMapVector: BasicArrayList = procCall(AbSqlBean(this).getRowsWhereBetween(OrderHistoryData.ORDERDATE, fromDate, toDate))
        let size: int32 = orderHashMapVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var orderReviewHashMap: HashMap = HashMap(JObject(orderHashMapVector.get(index)))
                var orderReview: OrderHistory = newOrderHistory(newBasket(), orderReviewHashMap)
                orderReviewVector.add(orderReview)
        return orderReviewVector

method getOrder*(this: OrderHistoryEntity, id: string): OrderHistory {.base, discardable.} =
        var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
        whereHashMap.put(OrderData.ID, id)
        var orderReviewHashMap: HashMap = procCall(AbSqlBean(this).getRow(whereHashMap))
        if (not jIsNil(orderReviewHashMap)):
            var orderHistory: OrderHistory = newOrderHistory(newBasket(), orderReviewHashMap)
            return orderHistory
        else:
            return nil

method createTableStatement*(this: OrderHistoryEntity): string {.base, discardable.} =
        var entryData: EntryData = EntryData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("CREATE TABLE ")
        stringBuffer.append(this.tableNameOfOrderHistoryEntity)
        stringBuffer.append(" (")
        stringBuffer.append(entryData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData.USERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData.getInstance().NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.SHIPPEDDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData.ORDERDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderHistoryData.TRANSDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData.CANCELDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData.STATUS)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData.METHOD)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData.NAME)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData.TYPE)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData.EXPIRATION)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData.NUMBERStatic)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(entryData.ENCRYPTION)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(BillingAddressData.NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData.STREET)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData.CITY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData.STATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData.CODE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData.COUNTRY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.STREET)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.CITY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.STATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.CODE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData.COUNTRY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingMethodData.NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.SUBTOTAL)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.SHIPPINGCOST)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.TAX)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.TOTAL)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(entryData.SPECIAL)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(OrderData.CUSTOMERCOMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(OrderData.CUSTOMERCANCELCOMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(OrderData.STORECOMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(OrderData.STORECANCELCOMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append("PRIMARY KEY(")
        stringBuffer.append(entryData.ID)
        stringBuffer.append(") )")
        return stringBuffer.toString()

method createTable*(this: OrderHistoryEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: OrderHistoryEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method update*(this: OrderHistoryEntity, whereHashMap: HashMap, orderHashMap: HashMap) {.base.} =
        try:
            this.updateWhere(whereHashMap, orderHashMap)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e

when declared(newOrderHistoryEntityHook0):
    newOrderHistoryEntityHook0 = proc (): AbSqlBean = newOrderHistoryEntity()

