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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashSet as HashSetModule
export HashSetModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/user/commerce/inventory/item/Item as ItemModule
export ItemModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasketReview* = ref object of JObject
        items*: BasicArrayList

proc newBasketReview*(): BasketReview
proc initBasketReview*(this: BasketReview)
method isValid*(this: BasketReview): bool {.base, discardable.}
method addItem*(this: BasketReview, item: Item) {.base.}
method getItems*(this: BasketReview): BasicArrayList {.base, discardable.}
method removeItem*(this: BasketReview, id: string) {.base.}
method adjustItem*(this: BasketReview, id: string, num: string) {.base.}
method getTotalWeight*(this: BasketReview): string {.base, discardable.}
method getNumberOfItems*(this: BasketReview): int32 {.base, discardable.}
method getIds*(this: BasketReview): Set {.base, discardable.}
method getNumberOf*(this: BasketReview, id: string): int32 {.base, discardable.}
method toXmlNode*(this: BasketReview, document: Document): Node {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/user/commerce/inventory/item/ItemView as ItemViewModule
export ItemViewModule
import org/allbinary/business/user/commerce/inventory/basket/BasketData as BasketDataModule
export BasketDataModule


# Java field initializers run after the base initializer
proc initFieldsBasketReview(this: BasketReview) =
    this.items = newBasicArrayListD()
    discard

proc initBasketReview*(this: BasketReview) =
        this.initFieldsBasketReview()
        discard

proc newBasketReview*(): BasketReview =
    result = jnewNamed(BasketReview(), "org.allbinary.business.user.commerce.inventory.basket.BasketReview")
    initBasketReview(result)

method isValid*(this: BasketReview): bool {.base, discardable.} =
        return true

method addItem*(this: BasketReview, item: Item) {.base.} =
        this.items.add(item)

method getItems*(this: BasketReview): BasicArrayList {.base, discardable.} =
        return this.items

method removeItem*(this: BasketReview, id: string) {.base.} =
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                if item.getId().compareTo(id) == 0:
                    this.items.remove(item)

method adjustItem*(this: BasketReview, id: string, num: string) {.base.} =
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                if item.getId().compareTo(id) == 0:
                    item.setNumber(num)

method getTotalWeight*(this: BasketReview): string {.base, discardable.} =
        var weightFloat: float32 = 0'f32
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                weightFloat = weightFloat + item.getWeight().floatValue()
        return weightFloat.toString()

method getNumberOfItems*(this: BasketReview): int32 {.base, discardable.} =
        return this.items.size()

method getIds*(this: BasketReview): Set {.base, discardable.} =
        var idSet: HashSet = newHashSet()
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                idSet.add(item.getId())
        return Set(JObject(idSet))

method getNumberOf*(this: BasketReview, id: string): int32 {.base, discardable.} =
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                if item.getId().compareTo(id) == 0:
                    return item.getNumber()
        return 0

method toXmlNode*(this: BasketReview, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(BasketData.BASKET)
        let itemArray: JArray[JObject] = this.items.toArray()
        let size: int32 = itemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: Item = Item(JObject(itemArray[index]))
                node.appendChild(newItemView(item, newBasicArrayListD()).toXmlNode(document))
        return node

