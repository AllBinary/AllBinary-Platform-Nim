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
import java/util/Set as SetModule
export SetModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/item/OrderItemInterface as OrderItemInterfaceModule
export OrderItemInterfaceModule

type
    ItemView* = ref object of JObject
        itemInterface*: OrderItemInterface
        vector*: BasicArrayList

proc newItemView*(itemInterface: OrderItemInterface, vector: BasicArrayList): ItemView
proc initItemView*(this: ItemView, itemInterface: OrderItemInterface, vector: BasicArrayList)
method toXmlNode*(this: ItemView, document: Document): Node {.base, discardable.}

import org/allbinary/business/user/address/StreetAddressData as StreetAddressDataModule
export StreetAddressDataModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/business/user/commerce/inventory/item/ItemData as ItemDataModule
export ItemDataModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemView as BasicItemViewModule
export BasicItemViewModule


# Java field initializers run after the base initializer
proc initFieldsItemView(this: ItemView) =
    
    
    discard

proc initItemView*(this: ItemView, itemInterface: OrderItemInterface, vector: BasicArrayList) =
        this.initFieldsItemView()
        this.itemInterface = itemInterface
        this.vector = vector

proc newItemView*(itemInterface: OrderItemInterface, vector: BasicArrayList): ItemView =
    result = jnewNamed(ItemView(), "org.allbinary.business.user.commerce.inventory.item.ItemView")
    initItemView(result, itemInterface, vector)

method toXmlNode*(this: ItemView, document: Document): Node {.base, discardable.} =
        var hashMap: HashMap = this.itemInterface.toHashMap()
        var keySet: Set = hashMap.keySet()
        var node: Node = document.createElement(ItemData.ITEM)
        var basicItemView: BasicItemView = newBasicItemView(this.itemInterface, this.vector)
        node.appendChild(basicItemView.toXmlNode(document))
        let stringUtil: StringUtil = StringUtil.getInstance()
        let nameArray: JArray[JObject] = keySet.toArray()
        let size: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var name: string = jCastString(nameArray[index])
                var value: string = jCastString(hashMap.get(name))
                value = stringUtil.getNonNull(value)
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        var shippingAddressNode: Node = document.createElement(StreetAddressData.NAME)
        shippingAddressNode.appendChild(this.itemInterface.getShippingAddress().toXmlNode(document))
        return node

