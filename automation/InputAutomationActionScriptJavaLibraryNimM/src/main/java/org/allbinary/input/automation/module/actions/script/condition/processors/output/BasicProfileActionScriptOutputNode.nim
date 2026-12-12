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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    BasicProfileActionScriptOutputNode* = ref object of JObject

proc newBasicProfileActionScriptOutputNode*(node: Node): BasicProfileActionScriptOutputNode
proc newBasicProfileActionScriptOutputNode*(): BasicProfileActionScriptOutputNode
proc initBasicProfileActionScriptOutputNode*(this: BasicProfileActionScriptOutputNode, node: Node)
proc initBasicProfileActionScriptOutputNode*(this: BasicProfileActionScriptOutputNode)
method toXmlNode*(this: BasicProfileActionScriptOutputNode, document: Document): Node {.base, discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/GenericProfileActionScriptOutputData as GenericProfileActionScriptOutputDataModule
export GenericProfileActionScriptOutputDataModule


proc initBasicProfileActionScriptOutputNode*(this: BasicProfileActionScriptOutputNode, node: Node) =
        var actionNode: Node = DomSearchHelper.getNode(GenericProfileActionScriptOutputData.NAME, node.getChildNodes())

proc newBasicProfileActionScriptOutputNode*(node: Node): BasicProfileActionScriptOutputNode =
    result = jnewNamed(BasicProfileActionScriptOutputNode(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode")
    initBasicProfileActionScriptOutputNode(result, node)

proc initBasicProfileActionScriptOutputNode*(this: BasicProfileActionScriptOutputNode) =
        discard
        discard

proc newBasicProfileActionScriptOutputNode*(): BasicProfileActionScriptOutputNode =
    result = jnewNamed(BasicProfileActionScriptOutputNode(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutputNode")
    initBasicProfileActionScriptOutputNode(result)

method toXmlNode*(this: BasicProfileActionScriptOutputNode, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptOutputData.NAME)
        return node

