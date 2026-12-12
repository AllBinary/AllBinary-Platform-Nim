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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule

type
    DomSearchHelper* = ref object of JObject

proc newDomSearchHelper*(): DomSearchHelper
proc initDomSearchHelper*(this: DomSearchHelper)
proc getNodeNoThrow*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): Node {.discardable.}
proc getNode*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): Node {.discardable.}
proc getChildNodeList*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): NodeList {.discardable.}
proc getAllNodes*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): BasicArrayList {.discardable.}
proc getAllNodesNoThrow*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


proc initDomSearchHelper*(this: DomSearchHelper) =
        discard
        discard

proc newDomSearchHelper*(): DomSearchHelper =
    result = jnewNamed(DomSearchHelper(), "org.allbinary.data.tree.dom.DomSearchHelper")
    initDomSearchHelper(result)

proc getNodeNoThrow*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): Node {.discardable.} =
        let numberOfNodes: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfNodes:
                defer: index = index +% 1
                let node: Node = nodeList.item(index)
                if node.getNodeName().compareTo(nodeName) == 0:
                    return node
        return nil

proc getNode*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): Node {.discardable.} =
        var node: Node = DomSearchHelper.getNodeNoThrow(nodeName, nodeList)
        if (not jIsNil(node)):
            return node
        else:
            raise newJException("Exception", jstr(nodeName) & jstr(" Node Not Found in search"))

proc getChildNodeList*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): NodeList {.discardable.} =
        var node: Node = DomSearchHelper.getNode(nodeName, nodeList)
        return node.getChildNodes()

proc getAllNodes*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = DomSearchHelper.getAllNodesNoThrow(nodeName, nodeList)
        if (jIsNil(vector)):
            raise newJException("Exception", jstr(nodeName) & jstr(" Node Not Found in search"))
        else:
            return vector

proc getAllNodesNoThrow*(t: typedesc[DomSearchHelper], nodeName: string, nodeList: NodeList): BasicArrayList {.discardable.} =
        var nodeVector: BasicArrayList = newBasicArrayListD()
        var numberOfNodes: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < numberOfNodes:
                defer: index = index +% 1
                var node: Node = nodeList.item(index)
                if node.getNodeName().compareTo(nodeName) == 0:
                    nodeVector.add(node)
        return nodeVector

when defined(jStaticCheck):
    proc jStaticCheckDomSearchHelper() {.used.} =
        discard DomSearchHelper.getNodeNoThrow(default(string), default(NodeList))
        discard DomSearchHelper.getNode(default(string), default(NodeList))
        discard DomSearchHelper.getChildNodeList(default(string), default(NodeList))
        discard DomSearchHelper.getAllNodes(default(string), default(NodeList))
        discard DomSearchHelper.getAllNodesNoThrow(default(string), default(NodeList))


