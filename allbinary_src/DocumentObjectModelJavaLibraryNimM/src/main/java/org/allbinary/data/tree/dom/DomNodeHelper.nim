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
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule

type
    DomNodeHelper* = ref object of JObject

proc newDomNodeHelper*(): DomNodeHelper
proc initDomNodeHelper*(this: DomNodeHelper)
proc getFirstChildElement*(t: typedesc[DomNodeHelper], parentNode: Node): Node {.discardable.}
proc getTextNodeValue*(t: typedesc[DomNodeHelper], node: Node): string {.discardable.}
proc getTextNodeValue*(t: typedesc[DomNodeHelper], nodeName: string, nodeList: NodeList): string {.discardable.}
proc getTextNodesValue*(t: typedesc[DomNodeHelper], node: Node): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule


proc initDomNodeHelper*(this: DomNodeHelper) =
        discard
        discard

proc newDomNodeHelper*(): DomNodeHelper =
    result = jnewNamed(DomNodeHelper(), "org.allbinary.data.tree.dom.DomNodeHelper")
    initDomNodeHelper(result)

proc getFirstChildElement*(t: typedesc[DomNodeHelper], parentNode: Node): Node {.discardable.} =
        var node: Node = parentNode.getFirstChild()
        if (not jIsNil(node)) and node.getNodeType() != Node.ELEMENT_NODE:
            var nodeList: NodeList = parentNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    node = nodeList.item(index)
                    if node.getNodeType() == 1:
                        break
        return node

proc getTextNodeValue*(t: typedesc[DomNodeHelper], node: Node): string {.discardable.} =
        var nodeTextNode: Node = node.getFirstChild()
        if (not jIsNil(nodeTextNode)):
            return nodeTextNode.getNodeValue()
        else:
            return StringUtil.getInstance().EMPTY_STRING

proc getTextNodeValue*(t: typedesc[DomNodeHelper], nodeName: string, nodeList: NodeList): string {.discardable.} =
        var node: Node = DomSearchHelper.getNode(nodeName, nodeList)
        return DomNodeHelper.getTextNodeValue(node)

proc getTextNodesValue*(t: typedesc[DomNodeHelper], node: Node): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        var nodeList: NodeList = node.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var nodeTextNode: Node = nodeList.item(index)
                if nodeTextNode.getNodeType() == Node.TEXT_NODE:
                    if (not jIsNil(nodeTextNode)):
                        stringBuffer.append(nodeTextNode.getNodeValue())
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckDomNodeHelper() {.used.} =
        discard DomNodeHelper.getFirstChildElement(default(Node))
        discard DomNodeHelper.getTextNodeValue(default(Node))
        discard DomNodeHelper.getTextNodeValue(default(string), default(NodeList))
        discard DomNodeHelper.getTextNodesValue(default(Node))


