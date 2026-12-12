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
# package org.allbinary.input.automation.actions.script.condition.processors.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasicProfileActionScriptInputNode* = ref object of JObject

proc newBasicProfileActionScriptInputNode*(node: Node): BasicProfileActionScriptInputNode
proc newBasicProfileActionScriptInputNode*(): BasicProfileActionScriptInputNode
proc initBasicProfileActionScriptInputNode*(this: BasicProfileActionScriptInputNode, node: Node)
proc initBasicProfileActionScriptInputNode*(this: BasicProfileActionScriptInputNode)
method toXmlNode*(this: BasicProfileActionScriptInputNode, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/actions/script/condition/processors/input/GenericProfileActionScriptInputData as GenericProfileActionScriptInputDataModule
export GenericProfileActionScriptInputDataModule


proc initBasicProfileActionScriptInputNode*(this: BasicProfileActionScriptInputNode, node: Node) =
        var actionNode: Node = DomSearchHelper.getNode(GenericProfileActionScriptInputData.NAME, node.getChildNodes())

proc newBasicProfileActionScriptInputNode*(node: Node): BasicProfileActionScriptInputNode =
    result = jnewNamed(BasicProfileActionScriptInputNode(), "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInputNode")
    initBasicProfileActionScriptInputNode(result, node)

proc initBasicProfileActionScriptInputNode*(this: BasicProfileActionScriptInputNode) =
        discard
        discard

proc newBasicProfileActionScriptInputNode*(): BasicProfileActionScriptInputNode =
    result = jnewNamed(BasicProfileActionScriptInputNode(), "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInputNode")
    initBasicProfileActionScriptInputNode(result)

method toXmlNode*(this: BasicProfileActionScriptInputNode, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptInputData.NAME)
        return node

