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
# package org.allbinary.input.automation.actions.script.condition.processors

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasicProfileActionScriptProcessorNode* = ref object of JObject

proc newBasicProfileActionScriptProcessorNode*(node: Node): BasicProfileActionScriptProcessorNode
proc newBasicProfileActionScriptProcessorNode*(): BasicProfileActionScriptProcessorNode
proc initBasicProfileActionScriptProcessorNode*(this: BasicProfileActionScriptProcessorNode, node: Node)
proc initBasicProfileActionScriptProcessorNode*(this: BasicProfileActionScriptProcessorNode)
method toXmlNode*(this: BasicProfileActionScriptProcessorNode, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/actions/script/condition/processors/GenericProfileActionScriptProcessorData as GenericProfileActionScriptProcessorDataModule
export GenericProfileActionScriptProcessorDataModule


proc initBasicProfileActionScriptProcessorNode*(this: BasicProfileActionScriptProcessorNode, node: Node) =
        var actionNode: Node = DomSearchHelper.getNode(GenericProfileActionScriptProcessorData.NAME, node.getChildNodes())

proc newBasicProfileActionScriptProcessorNode*(node: Node): BasicProfileActionScriptProcessorNode =
    result = jnewNamed(BasicProfileActionScriptProcessorNode(), "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessorNode")
    initBasicProfileActionScriptProcessorNode(result, node)

proc initBasicProfileActionScriptProcessorNode*(this: BasicProfileActionScriptProcessorNode) =
        discard
        discard

proc newBasicProfileActionScriptProcessorNode*(): BasicProfileActionScriptProcessorNode =
    result = jnewNamed(BasicProfileActionScriptProcessorNode(), "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessorNode")
    initBasicProfileActionScriptProcessorNode(result)

method toXmlNode*(this: BasicProfileActionScriptProcessorNode, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptProcessorData.NAME)
        return node

