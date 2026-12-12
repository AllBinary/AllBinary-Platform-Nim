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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptItem as ProfileActionScriptItemModule
export ProfileActionScriptItemModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface as ProfileActionScriptProcessorInterfaceModule
export ProfileActionScriptProcessorInterfaceModule

type
    BasicProfileActionScriptProcessor* = ref object of ProfileActionScriptItem

converter jAsProfileActionScriptProcessorInterface*(value: BasicProfileActionScriptProcessor): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: BasicProfileActionScriptProcessor): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: BasicProfileActionScriptProcessor): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: BasicProfileActionScriptProcessor): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: BasicProfileActionScriptProcessor): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newBasicProfileActionScriptProcessor*(label: string, node: Node): BasicProfileActionScriptProcessor
proc newBasicProfileActionScriptProcessor*(label: string): BasicProfileActionScriptProcessor
proc initBasicProfileActionScriptProcessor*(this: BasicProfileActionScriptProcessor, label: string, node: Node)
proc initBasicProfileActionScriptProcessor*(this: BasicProfileActionScriptProcessor, label: string)
method actionPerformed*(this: BasicProfileActionScriptProcessor, actionEvent: ActionEvent)
method toXmlNode*(this: BasicProfileActionScriptProcessor, document: Document): Node {.discardable.}

import org/allbinary/input/automation/actions/script/JTreeInterfaceFactory as JTreeInterfaceFactoryModule
export JTreeInterfaceFactoryModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/GenericProfileActionScriptProcessorData as GenericProfileActionScriptProcessorDataModule
export GenericProfileActionScriptProcessorDataModule


proc initBasicProfileActionScriptProcessor*(this: BasicProfileActionScriptProcessor, label: string, node: Node) =
        initProfileActionScriptItem(this, label, node)

proc newBasicProfileActionScriptProcessor*(label: string, node: Node): BasicProfileActionScriptProcessor =
    result = jnewNamed(BasicProfileActionScriptProcessor(), "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor")
    initBasicProfileActionScriptProcessor(result, label, node)

proc initBasicProfileActionScriptProcessor*(this: BasicProfileActionScriptProcessor, label: string) =
        initProfileActionScriptItem(this, label)

proc newBasicProfileActionScriptProcessor*(label: string): BasicProfileActionScriptProcessor =
    result = jnewNamed(BasicProfileActionScriptProcessor(), "org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor")
    initBasicProfileActionScriptProcessor(result, label)

method actionPerformed*(this: BasicProfileActionScriptProcessor, actionEvent: ActionEvent) =
        jSuperStatement(procCall(ProfileActionScriptItem(this).actionPerformed(actionEvent)))
        if actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.DELETE) == 0:
            if (this.getParent() of ProfileActionScriptConditionInterface):
                var profileActionScriptConditionInterface: ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(JObject(this.getParent()))
                profileActionScriptConditionInterface.removeProcessor(ProfileActionScriptProcessorInterface(JObject(this)))
                JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree()

method toXmlNode*(this: BasicProfileActionScriptProcessor, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptProcessorData.NAME)
        return node

when declared(newBasicProfileActionScriptProcessorHook2):
    newBasicProfileActionScriptProcessorHook2 = proc (label: string, node: Node): ProfileActionScriptItem = newBasicProfileActionScriptProcessor(label, node)

when declared(newBasicProfileActionScriptProcessorHook1):
    newBasicProfileActionScriptProcessorHook1 = proc (label: string): ProfileActionScriptItem = newBasicProfileActionScriptProcessor(label)

