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
# package org.allbinary.business.user.commerce.inventory.item

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/address/StreetAddress as StreetAddressModule
export StreetAddressModule
import org/allbinary/business/user/commerce/inventory/item/BasicItem as BasicItemModule
export BasicItemModule
import org/allbinary/business/user/commerce/inventory/item/OrderItemInterface as OrderItemInterfaceModule
export OrderItemInterfaceModule

type
    Item* = ref object of BasicItem
        group*: string
        tax*: string
        shippingType*: string
        shippingCost*: string
        shippedDate*: string
        shippingAddress*: StreetAddress
        special*: string

converter jAsOrderItemInterface*(value: Item): OrderItemInterface = cast[OrderItemInterface](value)
converter jAsItemInterface*(value: Item): ItemInterface = cast[ItemInterface](value)
converter jAsTableMappingInterface*(value: Item): TableMappingInterface = cast[TableMappingInterface](value)
proc newItem*(itemHashMap: HashMap): Item
proc newItem*(): Item
proc initItem*(this: Item, itemHashMap: HashMap)
proc initItem*(this: Item)
method setData*(this: Item, itemHashMap: HashMap) {.base.}
method setGroup*(this: Item, value: string) {.base.}
method setTax*(this: Item, value: string) {.base.}
method setShippingType*(this: Item, value: string) {.base.}
method setShippingCost*(this: Item, value: string) {.base.}
method setShippingAddress*(this: Item, value: StreetAddress) {.base.}
method setSpecial*(this: Item, value: string) {.base.}
method getGroup*(this: Item): string {.base, discardable.}
method getTax*(this: Item): string {.base, discardable.}
method getShippingType*(this: Item): string {.base, discardable.}
method getShippingCost*(this: Item): string {.base, discardable.}
method getShippingAddress*(this: Item): StreetAddress {.base, discardable.}
method getSpecial*(this: Item): string {.base, discardable.}
method toHashMap*(this: Item): HashMap {.discardable.}

import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/address/ShippingAddressData as ShippingAddressDataModule
export ShippingAddressDataModule
import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/business/user/commerce/shipping/ShippingMethodData as ShippingMethodDataModule
export ShippingMethodDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsItem(this: Item) =
    
    
    
    
    this.shippedDate = ""
    
    this.special = ""
    discard

proc initItem*(this: Item, itemHashMap: HashMap) =
        initBasicItem(this, itemHashMap)
        this.initFieldsItem()
        this.setData(itemHashMap)

proc newItem*(itemHashMap: HashMap): Item =
    result = jnewNamed(Item(), "org.allbinary.business.user.commerce.inventory.item.Item")
    initItem(result, itemHashMap)

proc initItem*(this: Item) =
        initBasicItem(this)
        this.initFieldsItem()
        let EMPTY: string = StringUtil.getInstance().EMPTY_STRING
        this.group = EMPTY
        this.tax = EMPTY
        this.shippingType = EMPTY
        this.shippingCost = EMPTY
        this.shippingAddress = newStreetAddress()

proc newItem*(): Item =
    result = jnewNamed(Item(), "org.allbinary.business.user.commerce.inventory.item.Item")
    initItem(result)

method setData*(this: Item, itemHashMap: HashMap) {.base.} =
        this.group = jCastString(itemHashMap.get(ShippingMethodData.GROUP))
        this.tax = jCastString(itemHashMap.get(OrderHistoryData.TAX))
        this.shippingType = jCastString(itemHashMap.get(ShippingMethodData.NAME))
        this.shippingCost = jCastString(itemHashMap.get(ShippingMethodData.COST))
        this.shippedDate = jCastString(itemHashMap.get(OrderHistoryData.SHIPPEDDATE))
        itemHashMap.put(StreetAddressData.NAME, itemHashMap.get(ShippingAddressData.NAME))
        itemHashMap.put(StreetAddressData.STREET, itemHashMap.get(ShippingAddressData.STREET))
        itemHashMap.put(StreetAddressData.CITY, itemHashMap.get(ShippingAddressData.CITY))
        itemHashMap.put(StreetAddressData.STATE, itemHashMap.get(ShippingAddressData.STATE))
        itemHashMap.put(StreetAddressData.CODE, itemHashMap.get(ShippingAddressData.CODE))
        itemHashMap.put(StreetAddressData.COUNTRY, itemHashMap.get(ShippingAddressData.COUNTRY))
        this.shippingAddress = newStreetAddress(itemHashMap)

method setGroup*(this: Item, value: string) {.base.} =
        this.group = value

method setTax*(this: Item, value: string) {.base.} =
        this.tax = value

method setShippingType*(this: Item, value: string) {.base.} =
        this.shippingType = value

method setShippingCost*(this: Item, value: string) {.base.} =
        this.shippingCost = value

method setShippingAddress*(this: Item, value: StreetAddress) {.base.} =
        this.shippingAddress = value

method setSpecial*(this: Item, value: string) {.base.} =
        this.special = value

method getGroup*(this: Item): string {.base, discardable.} =
        return this.group

method getTax*(this: Item): string {.base, discardable.} =
        return this.tax

method getShippingType*(this: Item): string {.base, discardable.} =
        return this.shippingType

method getShippingCost*(this: Item): string {.base, discardable.} =
        return this.shippingCost

method getShippingAddress*(this: Item): StreetAddress {.base, discardable.} =
        return this.shippingAddress

method getSpecial*(this: Item): string {.base, discardable.} =
        return this.special

method toHashMap*(this: Item): HashMap {.discardable.} =
        var hashMap: HashMap = procCall(BasicItem(this).toHashMap())
        hashMap.put(ShippingMethodData.GROUP, this.group)
        hashMap.put(OrderHistoryData.TAX, this.tax)
        hashMap.put(ShippingMethodData.NAME, this.shippingType)
        hashMap.put(ShippingMethodData.COST, this.shippingCost)
        hashMap.put(OrderHistoryData.SHIPPEDDATE, this.shippedDate)
        hashMap.put(EntryData.getInstance().SPECIAL, this.special)
        return hashMap

when declared(newItemHook1):
    newItemHook1 = proc (itemHashMap: HashMap): BasicItem = newItem(itemHashMap)

when declared(newItemHook0):
    newItemHook0 = proc (): BasicItem = newItem()

