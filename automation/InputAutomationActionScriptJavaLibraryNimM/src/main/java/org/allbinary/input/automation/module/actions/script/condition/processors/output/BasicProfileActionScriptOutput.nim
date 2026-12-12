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
import org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor as BasicProfileActionScriptProcessorModule
export BasicProfileActionScriptProcessorModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputInterface as ProfileActionScriptOutputInterfaceModule
export ProfileActionScriptOutputInterfaceModule

type
    BasicProfileActionScriptOutput* = ref object of BasicProfileActionScriptProcessor

converter jAsProfileActionScriptOutputInterface*(value: BasicProfileActionScriptOutput): ProfileActionScriptOutputInterface = cast[ProfileActionScriptOutputInterface](value)
converter jAsProfileActionScriptProcessorInterface*(value: BasicProfileActionScriptOutput): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: BasicProfileActionScriptOutput): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: BasicProfileActionScriptOutput): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: BasicProfileActionScriptOutput): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: BasicProfileActionScriptOutput): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newBasicProfileActionScriptOutput*(label: string, node: Node): BasicProfileActionScriptOutput
proc newBasicProfileActionScriptOutput*(label: string): BasicProfileActionScriptOutput
proc initBasicProfileActionScriptOutput*(this: BasicProfileActionScriptOutput, label: string, node: Node)
proc initBasicProfileActionScriptOutput*(this: BasicProfileActionScriptOutput, label: string)
method toXmlNode*(this: BasicProfileActionScriptOutput, document: Document): Node {.discardable.}

import org/allbinary/input/automation/module/actions/script/condition/processors/output/GenericProfileActionScriptOutputData as GenericProfileActionScriptOutputDataModule
export GenericProfileActionScriptOutputDataModule


proc initBasicProfileActionScriptOutput*(this: BasicProfileActionScriptOutput, label: string, node: Node) =
        initBasicProfileActionScriptProcessor(this, label, node)

proc newBasicProfileActionScriptOutput*(label: string, node: Node): BasicProfileActionScriptOutput =
    result = jnewNamed(BasicProfileActionScriptOutput(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput")
    initBasicProfileActionScriptOutput(result, label, node)

proc initBasicProfileActionScriptOutput*(this: BasicProfileActionScriptOutput, label: string) =
        initBasicProfileActionScriptProcessor(this, label)

proc newBasicProfileActionScriptOutput*(label: string): BasicProfileActionScriptOutput =
    result = jnewNamed(BasicProfileActionScriptOutput(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput")
    initBasicProfileActionScriptOutput(result, label)

method toXmlNode*(this: BasicProfileActionScriptOutput, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptOutputData.NAME)
        return node

when declared(newBasicProfileActionScriptOutputHook2):
    newBasicProfileActionScriptOutputHook2 = proc (label: string, node: Node): BasicProfileActionScriptProcessor = newBasicProfileActionScriptOutput(label, node)

when declared(newBasicProfileActionScriptOutputHook1):
    newBasicProfileActionScriptOutputHook1 = proc (label: string): BasicProfileActionScriptProcessor = newBasicProfileActionScriptOutput(label)

