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
# package org.allbinary.business.user.commerce.inventory.basket

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Float as FloatModule
export FloatModule
import java/io/Serializable as SerializableModule
export SerializableModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/business/user/commerce/money/Money as MoneyModule
export MoneyModule
import org/allbinary/business/user/commerce/inventory/basket/BasketInterface as BasketInterfaceModule
export BasketInterfaceModule

type
    Basket* = ref object of BasketInterface
        items*: HashMap

proc newBasket*(): Basket
proc initBasket*(this: Basket)
method addItem*(this: Basket, id: string, num: string)
method removeItem*(this: Basket, id: string)
method adjustItem*(this: Basket, id: string, num: string)
method getTotalWeight*(this: Basket): string {.discardable.}
method getNumberOfItems*(this: Basket): int32 {.discardable.}
method getIds*(this: Basket): Set {.discardable.}
method getItems*(this: Basket): HashMap {.discardable.}
method getNumberOf*(this: Basket, product: string): int32 {.discardable.}
method getSubTotal*(this: Basket): Money {.discardable.}

import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule
import org/allbinary/business/user/commerce/money/MoneyException as MoneyExceptionModule
export MoneyExceptionModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntity as InventoryEntityModule
export InventoryEntityModule
import org/allbinary/data/tables/user/commerce/inventory/item/InventoryEntityFactory as InventoryEntityFactoryModule
export InventoryEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule


# Java field initializers run after the base initializer
proc initFieldsBasket(this: Basket) =
    this.items = StdUtil.getInstance().createHashMap()
    discard

proc initBasket*(this: Basket) =
        this.initFieldsBasket()
        discard

proc newBasket*(): Basket =
    result = jnewNamed(Basket(), "org.allbinary.business.user.commerce.inventory.basket.Basket")
    initBasket(result)

method addItem*(this: Basket, id: string, num: string) =
        if this.items.containsKey(id):
            var oldNumStr: string = jNewString(jCastString(this.items.get(id)))
            var oldNumInt: int32 = jUnboxInteger(jValueOfInt(oldNumStr))
            var numInt: int32 = jUnboxInteger(jValueOfInt(num))
            var newNumInt: int32 = oldNumInt.intValue() + numInt.intValue()
            this.items.put(id, newNumInt.toString())
            discard
        else:
            this.items.put(id, num)

method removeItem*(this: Basket, id: string) =
        this.items.remove(id)

method adjustItem*(this: Basket, id: string, num: string) =
        if jValueOfInt(num).intValue() > 0:
            this.items.put(id, num)
            discard
        else:
            this.items.remove(id)

method getTotalWeight*(this: Basket): string {.discardable.} =
        let itemsAndNumberInBasket: HashMap = this.getItems()
        let totalWeight: Money = newMoney()
        if itemsAndNumberInBasket.size() > 0:
            let items: Set = itemsAndNumberInBasket.keySet()
            var product: string = ""
            var weightFloat: float32 = 0.0
            let itemArray: JArray[JObject] = items.toArray()
            let size: int32 = itemArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    product = jNewString(jCastString(itemArray[index]))
                    weightFloat = newInventoryEntity().getWeight(product)
                    weightFloat = this.getNumberOf(product).floatValue() * weightFloat.floatValue()
                    totalWeight.add(weightFloat.toString())
        return totalWeight.toString()

method getNumberOfItems*(this: Basket): int32 {.discardable.} =
        return this.items.size()

method getIds*(this: Basket): Set {.discardable.} =
        var set: Set = this.items.keySet()
        return set

method getItems*(this: Basket): HashMap {.discardable.} =
        return this.items

method getNumberOf*(this: Basket, product: string): int32 {.discardable.} =
        var numStr: string = jCastString(this.items.get(product))
        return jValueOfInt(numStr)

method getSubTotal*(this: Basket): Money {.discardable.} =
        var itemsAndNumberInBasket: HashMap = this.getItems()
        var subTotal: Money = newMoney()
        if itemsAndNumberInBasket.size() > 0:
            var items: Set = itemsAndNumberInBasket.keySet()
            var inventoryEntityFactory: InventoryEntityFactory = InventoryEntityFactory.getInstance()
            var inventoryEntity: InventoryEntity = InventoryEntity(JObject(inventoryEntityFactory.getInventoryEntityInstance()))
            let itemArray: JArray[JObject] = items.toArray()
            let size: int32 = itemArray.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    var product: string = jNewString(jCastString(itemArray[index]))
                    var itemInterface: ItemInterface = inventoryEntity.getItem(product)
                    var productTotal: Money = itemInterface.getPrice()
                    productTotal.multiply(this.getNumberOf(product).intValue())
                    subTotal.add(productTotal.toString())
        return subTotal

