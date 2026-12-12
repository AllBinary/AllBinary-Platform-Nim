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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/business/user/commerce/inventory/item/ItemInterface as ItemInterfaceModule
export ItemInterfaceModule

type
    BasicItemView* = ref object of DomNodeInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        basicItemData*: BasicItemData
        itemInterface*: ItemInterface
        vector*: BasicArrayList

proc newBasicItemView*(itemInterface: ItemInterface, vector: BasicArrayList): BasicItemView
proc initBasicItemView*(this: BasicItemView, itemInterface: ItemInterface, vector: BasicArrayList)
method toXmlNode*(this: BasicItemView, document: Document): Node {.discardable.}
method toXmlDoc*(this: BasicItemView): Document {.base, discardable.}
method view*(this: BasicItemView): string {.base, discardable.}

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicItemView(this: BasicItemView) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    
    discard

proc initBasicItemView*(this: BasicItemView, itemInterface: ItemInterface, vector: BasicArrayList) =
        this.initFieldsBasicItemView()
        this.itemInterface = itemInterface
        this.vector = vector

proc newBasicItemView*(itemInterface: ItemInterface, vector: BasicArrayList): BasicItemView =
    result = jnewNamed(BasicItemView(), "org.allbinary.business.user.commerce.inventory.item.BasicItemView")
    initBasicItemView(result, itemInterface, vector)

method toXmlNode*(this: BasicItemView, document: Document): Node {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING):
            this.logUtil.putF(this.commonStrings.START, this, "toXmlNode")
        var hashMap: HashMap = this.itemInterface.toHashMap()
        let EMPTY_STRING: string = StringUtil.getInstance().EMPTY_STRING
        hashMap.put(this.basicItemData.IMAGE, EMPTY_STRING)
        var stringUtil: StringUtil = StringUtil.getInstance()
        var keySet: Set = hashMap.keySet()
        var node: Node = document.createElement(this.basicItemData.ITEM)
        let nameArray: JArray[JObject] = keySet.toArray()
        let size2: int32 = nameArray.length
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                var name: string = jCastString(nameArray[index])
                var value: string = jCastString(hashMap.get(name))
                value = stringUtil.getNonNull(value)
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
        var totalNode: Node = ModDomHelper.createNameValueNodes(document, this.basicItemData.TOTAL, this.itemInterface.getTotal().toString())
        node.appendChild(totalNode)
        let size: int32 = this.vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var domNodeInterface: DomNodeInterface = DomNodeInterface(JObject(this.vector.get(index)))
                var customNode: Node = domNodeInterface.toXmlNode(document)
                node.appendChild(customNode)
        return node

method toXmlDoc*(this: BasicItemView): Document {.base, discardable.} =
        return nil

method view*(this: BasicItemView): string {.base, discardable.} =
        return ""

