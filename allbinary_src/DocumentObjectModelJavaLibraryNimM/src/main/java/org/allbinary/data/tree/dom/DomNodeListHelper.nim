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
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule

type
    DomNodeListHelper* = ref object of JObject

proc newDomNodeListHelper*(): DomNodeListHelper
proc getVector*(t: typedesc[DomNodeListHelper], nodeList: NodeList): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule


proc initDomNodeListHelper*(this: DomNodeListHelper) =
    discard

proc newDomNodeListHelper*(): DomNodeListHelper =
    result = jnewNamed(DomNodeListHelper(), "org.allbinary.data.tree.dom.DomNodeListHelper")
    initDomNodeListHelper(result)

proc getVector*(t: typedesc[DomNodeListHelper], nodeList: NodeList): BasicArrayList {.discardable.} =
        var vector: BasicArrayList = newBasicArrayListD()
        var size: int32 = nodeList.getLength()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                vector.add(DomNodeHelper.getTextNodeValue(nodeList.item(index)))
        return vector

when defined(jStaticCheck):
    proc jStaticCheckDomNodeListHelper() {.used.} =
        discard DomNodeListHelper.getVector(default(NodeList))


