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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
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

type
    ModDomHelper* = ref object of JObject

proc newModDomHelper*(): ModDomHelper
proc initModDomHelper*(this: ModDomHelper)
proc createTextNode*(t: typedesc[ModDomHelper], document: Document, name: string, text: string): Node {.discardable.}
proc createValueNode*(t: typedesc[ModDomHelper], document: Document, text: string): Node {.discardable.}
proc createNameNode*(t: typedesc[ModDomHelper], document: Document, text: string): Node {.discardable.}
proc createIndexNode*(t: typedesc[ModDomHelper], document: Document, index: int32): Node {.discardable.}
proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, elementName: string, nameText: string, valueText: string): Node {.discardable.}
proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, elementNameAndNameText: string, valueText: string): Node {.discardable.}
proc createNameValueIndexNodes*(t: typedesc[ModDomHelper], document: Document, elementNameAndNameText: string, index: int32, valueText: string): Node {.discardable.}
proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNode: string, hashMap: HashMap): Node {.discardable.}
proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, node: Node, hashMap: HashMap): Node {.discardable.}
proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNodeName: string, duplicateNodeName: string, valueVector: BasicArrayList): Node {.discardable.}
proc createNameValueIndexNodes*(t: typedesc[ModDomHelper], document: Document, rootNodeName: string, duplicateNodeName: string, valueVector: BasicArrayList): Node {.discardable.}
proc createNodeWithValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNode: string, hashMap: HashMap): Node {.discardable.}
proc createNodeWithValueNodes*(t: typedesc[ModDomHelper], document: Document, node: Node, hashMap: HashMap): Node {.discardable.}

import org/allbinary/logic/java/anyType/clazz/ClassUtil as ClassUtilModule
export ClassUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/data/tree/dom/DomData as DomDataModule
export DomDataModule


proc initModDomHelper*(this: ModDomHelper) =
        discard
        discard

proc newModDomHelper*(): ModDomHelper =
    result = jnewNamed(ModDomHelper(), "org.allbinary.data.tree.dom.ModDomHelper")
    initModDomHelper(result)

proc createTextNode*(t: typedesc[ModDomHelper], document: Document, name: string, text: string): Node {.discardable.} =
        var newValueNode: Node = document.createElement(name)
        var newValueTextNode: Node = document.createTextNode(text)
        newValueNode.appendChild(newValueTextNode)
        return newValueNode

proc createValueNode*(t: typedesc[ModDomHelper], document: Document, text: string): Node {.discardable.} =
        return ModDomHelper.createTextNode(document, DomData.VALUE, text)

proc createNameNode*(t: typedesc[ModDomHelper], document: Document, text: string): Node {.discardable.} =
        return ModDomHelper.createTextNode(document, DomData.NAME, text)

proc createIndexNode*(t: typedesc[ModDomHelper], document: Document, index: int32): Node {.discardable.} =
        return ModDomHelper.createTextNode(document, DomData.INDEX, index.toString())

proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, elementName: string, nameText: string, valueText: string): Node {.discardable.} =
        var newNode: Node = document.createElement(elementName)
        newNode.appendChild(ModDomHelper.createNameNode(document, nameText))
        newNode.appendChild(ModDomHelper.createValueNode(document, valueText))
        return newNode

proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, elementNameAndNameText: string, valueText: string): Node {.discardable.} =
        var newNode: Node = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, elementNameAndNameText, valueText)
        return newNode

proc createNameValueIndexNodes*(t: typedesc[ModDomHelper], document: Document, elementNameAndNameText: string, index: int32, valueText: string): Node {.discardable.} =
        var newNode: Node = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, valueText)
        newNode.appendChild(ModDomHelper.createIndexNode(document, index))
        return newNode

proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNode: string, hashMap: HashMap): Node {.discardable.} =
        var node: Node = document.createElement(rootNode)
        return ModDomHelper.createNameValueNodes(document, node, hashMap)

proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, node: Node, hashMap: HashMap): Node {.discardable.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        var keySet: Set = hashMap.keySet()
        var keyArray: JArray[JObject] = keySet.toArray()
        var size: int32 = keyArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var objectKey: JObject = keyArray[i]
                var name: string = jCastString(objectKey)
                var anyType: JObject = JObject(JObject(hashMap.get(objectKey)))
                if (jIsNil(anyType)):
                    var value: string = stringUtil.EMPTY_STRING
                    node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
                    discard
                elif (anyType of JBoxedString):
                    var value: string = stringUtil.getNonNull(jCastString(anyType))
                    node.appendChild(ModDomHelper.createNameValueNodes(document, name, value))
                    discard
                elif (anyType of HashMap):
                    node.appendChild(ModDomHelper.createNameValueNodes(document, name, hashMap))
                    discard
                else:
                    raise newJException("Exception", jstr("HashMap value is the wrong instance and is: ") & jstr(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE)))
        return node

proc createNameValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNodeName: string, duplicateNodeName: string, valueVector: BasicArrayList): Node {.discardable.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        var node: Node = document.createElement(rootNodeName)
        var size: int32 = valueVector.size()
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var value: string = stringUtil.getNonNull(jCastString(valueVector.get(i)))
                node.appendChild(ModDomHelper.createNameValueNodes(document, duplicateNodeName, value))
        return node

proc createNameValueIndexNodes*(t: typedesc[ModDomHelper], document: Document, rootNodeName: string, duplicateNodeName: string, valueVector: BasicArrayList): Node {.discardable.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        var node: Node = document.createElement(rootNodeName)
        var size: int32 = valueVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var value: string = stringUtil.getNonNull(jCastString(valueVector.get(index)))
                node.appendChild(ModDomHelper.createNameValueIndexNodes(document, duplicateNodeName, index, value))
        return node

proc createNodeWithValueNodes*(t: typedesc[ModDomHelper], document: Document, rootNode: string, hashMap: HashMap): Node {.discardable.} =
        var node: Node = document.createElement(rootNode)
        return ModDomHelper.createNodeWithValueNodes(document, node, hashMap)

proc createNodeWithValueNodes*(t: typedesc[ModDomHelper], document: Document, node: Node, hashMap: HashMap): Node {.discardable.} =
        var stringUtil: StringUtil = StringUtil.getInstance()
        var keySet: Set = hashMap.keySet()
        var keyArray: JArray[JObject] = keySet.toArray()
        var size: int32 = keyArray.length
        block:
            var i: int32 = 0
            while i < size:
                defer: i = i +% 1
                var name: string = jCastString(keyArray[i])
                var anyType: JObject = JObject(JObject(hashMap.get(name)))
                var value: string = stringUtil.getNonNull(jCastString(anyType))
                node.appendChild(ModDomHelper.createTextNode(document, name, value))
        return node

when defined(jStaticCheck):
    proc jStaticCheckModDomHelper() {.used.} =
        discard ModDomHelper.createTextNode(default(Document), default(string), default(string))
        discard ModDomHelper.createValueNode(default(Document), default(string))
        discard ModDomHelper.createNameNode(default(Document), default(string))
        discard ModDomHelper.createIndexNode(default(Document), default(int32))
        discard ModDomHelper.createNameValueNodes(default(Document), default(string), default(string), default(string))
        discard ModDomHelper.createNameValueNodes(default(Document), default(string), default(string))
        discard ModDomHelper.createNameValueIndexNodes(default(Document), default(string), default(int32), default(string))
        discard ModDomHelper.createNameValueNodes(default(Document), default(string), default(HashMap))
        discard ModDomHelper.createNameValueNodes(default(Document), default(Node), default(HashMap))
        discard ModDomHelper.createNameValueNodes(default(Document), default(string), default(string), default(BasicArrayList))
        discard ModDomHelper.createNameValueIndexNodes(default(Document), default(string), default(string), default(BasicArrayList))
        discard ModDomHelper.createNodeWithValueNodes(default(Document), default(string), default(HashMap))
        discard ModDomHelper.createNodeWithValueNodes(default(Document), default(Node), default(HashMap))


