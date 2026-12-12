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
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/basket/BasketReview as BasketReviewModule
export BasketReviewModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderInterface as OrderInterfaceModule
export OrderInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/communication/sql/AbSqlBean as AbSqlBeanModule
export AbSqlBeanModule
import org/allbinary/data/tables/user/commerce/inventory/order/OrderItemsEntityInterface as OrderItemsEntityInterfaceModule
export OrderItemsEntityInterfaceModule

type
    OrderItemsEntity* = ref object of AbSqlBean
        logUtilOfOrderItemsEntity*: LogUtil
        basicItemData*: BasicItemData
        tableNameOfOrderItemsEntity*: string

converter jAsOrderItemsEntityInterface*(value: OrderItemsEntity): OrderItemsEntityInterface = cast[OrderItemsEntityInterface](value)
converter jAsBasicDataTableInterface*(value: OrderItemsEntity): BasicDataTableInterface = cast[BasicDataTableInterface](value)
proc newOrderItemsEntity*(): OrderItemsEntity
proc initOrderItemsEntity*(this: OrderItemsEntity)
method insert*(this: OrderItemsEntity, userName: string, order: OrderInterface) {.base.}
method setStatus*(this: OrderItemsEntity, orderId: string, groupId: string, status: string) {.base.}
method isEverythingShipped*(this: OrderItemsEntity, orderId: string): bool {.base, discardable.}
method getBasketReview*(this: OrderItemsEntity, orderId: string): BasketReview {.base, discardable.}
method createTableStatement*(this: OrderItemsEntity): string {.base, discardable.}
method createTable*(this: OrderItemsEntity): string {.base, discardable.}
method dropTable*(this: OrderItemsEntity): string {.discardable.}
method insert*(this: OrderItemsEntity, values: BasicArrayList)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/init/db/HistoryDbInitInfo as HistoryDbInitInfoModule
export HistoryDbInitInfoModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule
import org/allbinary/business/user/commerce/inventory/item/Item as ItemModule
export ItemModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/inventory/order/OrderData as OrderDataModule
export OrderDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/data/generator/OrderItemIdGenerator as OrderItemIdGeneratorModule
export OrderItemIdGeneratorModule
import org/allbinary/data/tables/TableDataFactory as TableDataFactoryModule
export TableDataFactoryModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsOrderItemsEntity(this: OrderItemsEntity) =
    this.logUtilOfOrderItemsEntity = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    this.tableNameOfOrderItemsEntity = "orderitems"
    discard

proc initOrderItemsEntity*(this: OrderItemsEntity) =
        initAbSqlBean(this, newHistoryDbInitInfo())
        this.initFieldsOrderItemsEntity()
        this.setTableName(this.tableNameOfOrderItemsEntity)

proc newOrderItemsEntity*(): OrderItemsEntity =
    result = jnewNamed(OrderItemsEntity(), "org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity")
    initOrderItemsEntity(result)

method insert*(this: OrderItemsEntity, userName: string, order: OrderInterface) {.base.} =
        var vector: BasicArrayList = newBasicArrayListD()
        try:
            var basket: BasketInterface = order.getBasket()
            var items: Set = basket.getIds()
            let ZERO_STRING: string = TableDataFactory.getInstance().ZERO_STRING
            let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
            var inventoryEntity: InventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance()
            var itemsArray: JArray[JObject] = items.toArray()
            var itemsSize: int32 = itemsArray.length
            block:
                var i: int32 = 0
                while i < itemsSize:
                    defer: i = i +% 1
                    var item: string = jCastString(itemsArray[i])
                    var itemInterface: ItemInterface = inventoryEntity.getItem(item)
                    vector = newBasicArrayListD()
                    vector.add(newOrderItemIdGenerator().getNext())
                    vector.add(order.getId())
                    vector.add(TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING)
                    vector.add(userName)
                    vector.add(order.getStoreName())
                    vector.add(itemInterface.getId())
                    vector.add(basket.getNumberOf(item).toString())
                    vector.add(itemInterface.getNewOrUsed())
                    vector.add(itemInterface.getSummary())
                    vector.add(itemInterface.getDistributor())
                    vector.add(itemInterface.getIdUsedByDistributor())
                    vector.add(itemInterface.getProducedBy())
                    vector.add(itemInterface.getProductionDate())
                    vector.add(itemInterface.getStartProductionDate())
                    vector.add(itemInterface.getDescription())
                    vector.add(itemInterface.getKeywords())
                    vector.add(itemInterface.getCategory())
                    vector.add(itemInterface.getType())
                    vector.add(itemInterface.getSmallImage())
                    vector.add(itemInterface.getMediumImage())
                    vector.add(itemInterface.getLargeImage())
                    vector.add(itemInterface.getWeight())
                    vector.add(itemInterface.getPrice().toString())
                    vector.add(itemInterface.getComment())
                    vector.add(itemInterface.getCustoms())
                    vector.add(itemInterface.getDownloads())
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(EMPTY_STRING)
                    vector.add(ZERO_STRING)
                    vector.add(ZERO_STRING)
                    vector.add(ZERO_STRING)
                    vector.add(ZERO_STRING)
                    this.insert(vector)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderItemsEntity.putF(jstr("Command Success Added: ") & jstr(items.size()), this, this.INSERT)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderItemsEntity.put(jstr("Command Failed: ") & jstr(vector.toString()), this, this.INSERT, e)

method setStatus*(this: OrderItemsEntity, orderId: string, groupId: string, status: string) {.base.} =
        try:
            var whereHashMap: HashMap = StdUtil.getInstance().createHashMap()
            var updateHashMap: HashMap = StdUtil.getInstance().createHashMap()
            whereHashMap.put(OrderData.ID, orderId)
            whereHashMap.put(ShippingMethodData.GROUP, groupId)
            updateHashMap.put(OrderHistoryData.STATUS, status)
            jSuperStatement(procCall(AbSqlBean(this).updateWhere(whereHashMap, updateHashMap)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderItemsEntity.put(this.commonStrings.FAILURE, this, "setStatus", e)

method isEverythingShipped*(this: OrderItemsEntity, orderId: string): bool {.base, discardable.} =
        try:
            let itemStatusVector: BasicArrayList = procCall(AbSqlBean(this).getColumnWhere(OrderHistoryData.STATUS, OrderData.ID, orderId))
            let size: int32 = itemStatusVector.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var status: string = jCastString(itemStatusVector.get(index))
                    if jCompareTo(status, OrderHistoryData.SHIPPED) != 0:
                        return false
            return true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderItemsEntity.put(this.commonStrings.FAILURE, this, "isEverythingShipped", e)
            return false

method getBasketReview*(this: OrderItemsEntity, orderId: string): BasketReview {.base, discardable.} =
        try:
            var basketReview: BasketReview = newBasketReview()
            var keyValues: HashMap = StdUtil.getInstance().createHashMap()
            keyValues.put(OrderData.ID, orderId)
            var items: BasicArrayList = procCall(AbSqlBean(this).getRows(keyValues))
            var entryData: EntryData = EntryData.getInstance()
            if (not jIsNil(items)) and items.size() > 0:
                let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
                var itemsArray: JArray[JObject] = items.toArray()
                var itemsSize: int32 = itemsArray.length
                block:
                    var i: int32 = 0
                    while i < itemsSize:
                        defer: i = i +% 1
                        var itemHashMap: HashMap = HashMap(JObject(itemsArray[i]))
                        itemHashMap.put(this.basicItemData.INBASKETS, EMPTY_STRING)
                        itemHashMap.put(entryData.ENABLE, EMPTY_STRING)
                        itemHashMap.put(entryData.TIMECREATED, EMPTY_STRING)
                        itemHashMap.put(entryData.LASTMODIFIED, EMPTY_STRING)
                        itemHashMap.put(this.basicItemData.GROUPS, EMPTY_STRING)
                        itemHashMap.put(this.basicItemData.OPTIONS, EMPTY_STRING)
                        itemHashMap.put(this.basicItemData.PERMISSIONS, EMPTY_STRING)
                        itemHashMap.put(this.basicItemData.SPECIALS, EMPTY_STRING)
                        var item: Item = newItem(itemHashMap)
                        basketReview.addItem(item)
                return basketReview
            else:
                return nil
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING):
                this.logUtilOfOrderItemsEntity.put(this.commonStrings.FAILURE, this, "getBasketReview", e)
            return nil

method createTableStatement*(this: OrderItemsEntity): string {.base, discardable.} =
        var entryData: EntryData = EntryData.getInstance()
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("CREATE TABLE ")
        stringBuffer.append(this.tableNameOfOrderItemsEntity)
        stringBuffer.append(" (")
        stringBuffer.append(entryData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(ShippingMethodData.GROUP)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData.USERNAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData.getInstance().NAME)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.ID)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.NUMBER)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.NEWORUSED)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.SUMMARY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.DISTRIBUTOR)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.IDUSEDBYDISTRIBUTOR)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRODUCEDBY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRODUCTIONDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.STARTPRODUCTIONDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.DESCRIPTION)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(this.basicItemData.KEYWORDS)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.CATEGORY)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.TYPE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.SMALLIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.MEDIUMIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.LARGEIMAGE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.WEIGHT)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(this.basicItemData.PRICE)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(this.basicItemData.COMMENT)
        stringBuffer.append(this.sqlTypeStrings.BLOB_NOT_NULL)
        stringBuffer.append(this.basicItemData.CUSTOMS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(this.basicItemData.DOWNLOADS)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(ShippingMethodData.COST)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.TAX)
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
        stringBuffer.append(entryData.SPECIAL)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(OrderHistoryData.STATUS)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.CANCELINFO)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.CANCELTYPE)
        stringBuffer.append(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData.SHIPPEDDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData.ORDERDATE)
        stringBuffer.append(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderHistoryData.TRANSDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData.CANCELDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append("PRIMARY KEY(")
        stringBuffer.append(entryData.ID)
        stringBuffer.append(") )")
        return stringBuffer.toString()

method createTable*(this: OrderItemsEntity): string {.base, discardable.} =
        return procCall(AbSqlBean(this).createTable(this.createTableStatement()))

method dropTable*(this: OrderItemsEntity): string {.discardable.} =
        return procCall(AbSqlBean(this).dropTable())

method insert*(this: OrderItemsEntity, values: BasicArrayList) =
        jSuperStatement(procCall(AbSqlBean(this).insert(values)))

when declared(newOrderItemsEntityHook0):
    newOrderItemsEntityHook0 = proc (): AbSqlBean = newOrderItemsEntity()

