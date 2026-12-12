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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptItem as ProfileActionScriptItemModule
export ProfileActionScriptItemModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface as ProfileActionScriptNodeInterfaceModule
export ProfileActionScriptNodeInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/ProfileActionScriptProcessorInterface as ProfileActionScriptProcessorInterfaceModule
export ProfileActionScriptProcessorInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/JMenu as JMenuModule
export JMenuModule

type
    BasicProfileActionScriptCondition* = ref object of ProfileActionScriptItem
        logUtilOfBasicProfileActionScriptCondition*: LogUtil
        profileActionProcessorInterfaceVector*: BasicArrayList
        profileActionConditionInterfaceVector*: BasicArrayList

converter jAsProfileActionScriptConditionInterface*(value: BasicProfileActionScriptCondition): ProfileActionScriptConditionInterface = cast[ProfileActionScriptConditionInterface](value)
converter jAsProfileActionScriptNodeInterface*(value: BasicProfileActionScriptCondition): ProfileActionScriptNodeInterface = cast[ProfileActionScriptNodeInterface](value)
converter jAsDomNodeInterface*(value: BasicProfileActionScriptCondition): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsMutableTreeNode*(value: BasicProfileActionScriptCondition): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsCustomTreeNodeInterface*(value: BasicProfileActionScriptCondition): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: BasicProfileActionScriptCondition): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newBasicProfileActionScriptCondition*(label: string, node: Node): BasicProfileActionScriptCondition
proc newBasicProfileActionScriptCondition*(label: string): BasicProfileActionScriptCondition
proc initBasicProfileActionScriptCondition*(this: BasicProfileActionScriptCondition, label: string, node: Node)
proc initBasicProfileActionScriptCondition*(this: BasicProfileActionScriptCondition, label: string)
method addProcessorNodes*(this: BasicProfileActionScriptCondition, node: Node)
method init*(this: BasicProfileActionScriptCondition)
method getConditionJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.}
method getInputJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.}
method getOutputJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.}
method addProcessor*(this: BasicProfileActionScriptCondition, profileActionProcessorInterface: ProfileActionScriptProcessorInterface)
method removeProcessor*(this: BasicProfileActionScriptCondition, profileActionProcessorInterface: ProfileActionScriptProcessorInterface)
method removeCondition*(this: BasicProfileActionScriptCondition, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface)
method addCondition*(this: BasicProfileActionScriptCondition, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface)
method toXmlNode*(this: BasicProfileActionScriptCondition, document: Document): Node {.discardable.}
method getProfileActionConditionInterfaceVector*(this: BasicProfileActionScriptCondition): BasicArrayList {.discardable.}
method setProfileActionConditionInterfaceVector*(this: BasicProfileActionScriptCondition, profileActionConditionInterfaceVector: BasicArrayList)
method actionPerformed*(this: BasicProfileActionScriptCondition, actionEvent: ActionEvent)
method getProfileActionProcessorInterfaceVector*(this: BasicProfileActionScriptCondition): BasicArrayList {.discardable.}
method setProfileActionProcessorInterfaceVector*(this: BasicProfileActionScriptCondition, profileActionProcessorInterfaceVector: BasicArrayList)
method updateTree*(this: BasicProfileActionScriptCondition)
method shouldProcess*(this: BasicProfileActionScriptCondition, frame: int64): bool {.discardable.}
method process*(this: BasicProfileActionScriptCondition, frame: int64)

var newTimeIntervalActionScriptConditionHook0*: proc (): BasicProfileActionScriptCondition

var newAlwaysActionScriptConditionHook0*: proc (): BasicProfileActionScriptCondition

var newColorAtActionScriptConditionHook0*: proc (): BasicProfileActionScriptCondition

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/input/automation/actions/script/JTreeInterfaceFactory as JTreeInterfaceFactoryModule
export JTreeInterfaceFactoryModule
import org/allbinary/input/automation/actions/script/condition/processors/input/GenericProfileActionScriptInputData as GenericProfileActionScriptInputDataModule
export GenericProfileActionScriptInputDataModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInput as KeyboardActionScriptInputModule
export KeyboardActionScriptInputModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInput as MouseActionScriptInputModule
export MouseActionScriptInputModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputFactory as ProfileActionScriptInputFactoryModule
export ProfileActionScriptInputFactoryModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/GenericProfileActionScriptOutputData as GenericProfileActionScriptOutputDataModule
export GenericProfileActionScriptOutputDataModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ImageActionScriptOutput as ImageActionScriptOutputModule
export ImageActionScriptOutputModule
import org/allbinary/input/automation/module/actions/script/condition/processors/output/ProfileActionScriptOutputFactory as ProfileActionScriptOutputFactoryModule
export ProfileActionScriptOutputFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/actions/script/condition/GenericProfileActionScriptConditionData as GenericProfileActionScriptConditionDataModule
export GenericProfileActionScriptConditionDataModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionFactory as ProfileActionScriptConditionFactoryModule
export ProfileActionScriptConditionFactoryModule
import org/allbinary/input/automation/actions/script/condition/JMenuItem as JMenuItemModule
export JMenuItemModule


# Java field initializers run after the base initializer
proc initFieldsBasicProfileActionScriptCondition(this: BasicProfileActionScriptCondition) =
    this.logUtilOfBasicProfileActionScriptCondition = LogUtil.getInstance()
    
    
    discard

proc initBasicProfileActionScriptCondition*(this: BasicProfileActionScriptCondition, label: string, node: Node) =
        initProfileActionScriptItem(this, label, node)
        this.initFieldsBasicProfileActionScriptCondition()
        this.init()
        var nodeList: NodeList = node.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var actionItemNode: Node = nodeList.item(index)
                if actionItemNode.getNodeType() == Node.ELEMENT_NODE:
                    if actionItemNode.getNodeName().compareTo(GenericProfileActionScriptConditionData.NAME) == 0:
                        this.addCondition(ProfileActionScriptConditionFactory.getInstance(actionItemNode))
                        discard
                    elif actionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData.NAME) == 0:
                        this.addProcessor(ProfileActionScriptInputFactory.getInstance(actionItemNode))
                        discard
                    elif actionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData.NAME) == 0:
                        this.addProcessor(ProfileActionScriptOutputFactory.getInstance(actionItemNode))

proc newBasicProfileActionScriptCondition*(label: string, node: Node): BasicProfileActionScriptCondition =
    result = jnewNamed(BasicProfileActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition")
    initBasicProfileActionScriptCondition(result, label, node)

method addProcessorNodes*(this: BasicProfileActionScriptCondition, node: Node) =
        var nodeList: NodeList = node.getChildNodes()
        block:
            var index: int32 = 0
            while index < nodeList.getLength():
                defer: index = index +% 1
                var processorActionItemNode: Node = nodeList.item(index)
                if processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptInputData.NAME) == 0:
                    this.addProcessor(ProfileActionScriptInputFactory.getInstance(processorActionItemNode))
                    discard
                elif processorActionItemNode.getNodeName().compareTo(GenericProfileActionScriptOutputData.NAME) == 0:
                    this.addProcessor(ProfileActionScriptOutputFactory.getInstance(processorActionItemNode))

proc initBasicProfileActionScriptCondition*(this: BasicProfileActionScriptCondition, label: string) =
        initProfileActionScriptItem(this, label)
        this.initFieldsBasicProfileActionScriptCondition()
        this.init()

proc newBasicProfileActionScriptCondition*(label: string): BasicProfileActionScriptCondition =
    result = jnewNamed(BasicProfileActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition")
    initBasicProfileActionScriptCondition(result, label)

method init*(this: BasicProfileActionScriptCondition) =
        this.setProfileActionProcessorInterfaceVector(newBasicArrayListD())
        this.setProfileActionConditionInterfaceVector(newBasicArrayListD())
        this.getJPopupMenu().add(this.getConditionJPopupMenu())
        this.getJPopupMenu().add(this.getInputJPopupMenu())
        this.getJPopupMenu().add(this.getOutputJPopupMenu())

method getConditionJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.} =
        var jMenu: JMenu = newJMenu(ProfileActionScriptItem.NEW_CONDITION)
        var jMenuItemColorAt: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_COLOR_AT)
        var jMenuItemAlways: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_ALWAYS)
        var jMenuItemTimeInterval: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_TIME_INTERVAL)
        jMenuItemColorAt.addActionListener(this)
        jMenuItemAlways.addActionListener(this)
        jMenuItemTimeInterval.addActionListener(this)
        jMenu.add(jMenuItemColorAt)
        jMenu.add(jMenuItemAlways)
        jMenu.add(jMenuItemTimeInterval)
        return jMenu

method getInputJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.} =
        var jMenu: JMenu = newJMenu(ProfileActionScriptItem.NEW_INPUT)
        var jMenuItemKey: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_KEY_INPUT)
        var jMenuItemMouse: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_MOUSE_INPUT)
        var jMenuItemJoystick: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_JOYSTICK_INPUT)
        jMenuItemKey.addActionListener(this)
        jMenuItemMouse.addActionListener(this)
        jMenuItemJoystick.addActionListener(this)
        jMenu.add(jMenuItemKey)
        jMenu.add(jMenuItemMouse)
        jMenu.add(jMenuItemJoystick)
        return jMenu

method getOutputJPopupMenu*(this: BasicProfileActionScriptCondition): JMenu {.discardable.} =
        var jMenu: JMenu = newJMenu(ProfileActionScriptItem.NEW_OUTPUT)
        var jMenuItemImage: JMenuItem = newJMenuItem(ProfileActionScriptItem.NEW_IMAGE_OUTPUT)
        jMenuItemImage.addActionListener(this)
        jMenu.add(jMenuItemImage)
        return jMenu

method addProcessor*(this: BasicProfileActionScriptCondition, profileActionProcessorInterface: ProfileActionScriptProcessorInterface) =
        this.logUtilOfBasicProfileActionScriptCondition.putF(this.commonStrings.START, this, "addInput")
        this.getProfileActionProcessorInterfaceVector().add(profileActionProcessorInterface)
        this.add(profileActionProcessorInterface)

method removeProcessor*(this: BasicProfileActionScriptCondition, profileActionProcessorInterface: ProfileActionScriptProcessorInterface) =
        this.logUtilOfBasicProfileActionScriptCondition.putF(this.commonStrings.START, this, "removeInput")
        this.getProfileActionProcessorInterfaceVector().remove(profileActionProcessorInterface)
        this.remove(profileActionProcessorInterface)

method removeCondition*(this: BasicProfileActionScriptCondition, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface) =
        this.logUtilOfBasicProfileActionScriptCondition.putF(this.commonStrings.START, this, "removeCondition")
        this.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface)
        this.remove(profileActionScriptNodeInterface)

method addCondition*(this: BasicProfileActionScriptCondition, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface) =
        this.logUtilOfBasicProfileActionScriptCondition.putF(this.commonStrings.START, this, "addCondition")
        this.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface)
        this.add(profileActionScriptNodeInterface)

method toXmlNode*(this: BasicProfileActionScriptCondition, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfileActionScriptConditionData.NAME)
        let profileActionConditionInterfaceVector: BasicArrayList = this.getProfileActionConditionInterfaceVector()
        let size: int32 = profileActionConditionInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var profileActionConditionInterface: ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(JObject(profileActionConditionInterfaceVector.get(index)))
                node.appendChild(profileActionConditionInterface.toXmlNode(document))
        let profileActionProcessorInterfaceVector: BasicArrayList = this.getProfileActionProcessorInterfaceVector()
        let size2: int32 = profileActionProcessorInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                var profileActionProcessorInterface: ProfileActionScriptProcessorInterface = ProfileActionScriptProcessorInterface(JObject(profileActionProcessorInterfaceVector.get(index)))
                node.appendChild(profileActionProcessorInterface.toXmlNode(document))
        return node

method getProfileActionConditionInterfaceVector*(this: BasicProfileActionScriptCondition): BasicArrayList {.discardable.} =
        return this.profileActionConditionInterfaceVector

method setProfileActionConditionInterfaceVector*(this: BasicProfileActionScriptCondition, profileActionConditionInterfaceVector: BasicArrayList) =
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector

method actionPerformed*(this: BasicProfileActionScriptCondition, actionEvent: ActionEvent) =
        try:
            jSuperStatement(procCall(ProfileActionScriptItem(this).actionPerformed(actionEvent)))
            if actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.DELETE) == 0:
                if (this.getParent() of ProfileActionScriptNodeInterface):
                    var profileActionScriptNodeInterface: ProfileActionScriptNodeInterface = ProfileActionScriptNodeInterface(JObject(this.getParent()))
                    profileActionScriptNodeInterface.removeCondition(this)
                    JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree()
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_COLOR_AT) == 0:
                this.addCondition(newColorAtActionScriptConditionHook0())
                this.updateTree()
                discard
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_ALWAYS) == 0:
                this.addCondition(newAlwaysActionScriptConditionHook0())
                this.updateTree()
                discard
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_TIME_INTERVAL) == 0:
                this.addCondition(newTimeIntervalActionScriptConditionHook0())
                this.updateTree()
                discard
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_KEY_INPUT) == 0:
                this.addProcessor(newKeyboardActionScriptInput())
                this.updateTree()
                discard
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_MOUSE_INPUT) == 0:
                this.addProcessor(newMouseActionScriptInput())
                this.updateTree()
                discard
            elif actionEvent.getActionCommand().compareTo(ProfileActionScriptItem.NEW_IMAGE_OUTPUT) == 0:
                this.addProcessor(newImageActionScriptOutput())
                this.updateTree()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfBasicProfileActionScriptCondition.put("Error", this, "actionPerformed", e)

method getProfileActionProcessorInterfaceVector*(this: BasicProfileActionScriptCondition): BasicArrayList {.discardable.} =
        return this.profileActionProcessorInterfaceVector

method setProfileActionProcessorInterfaceVector*(this: BasicProfileActionScriptCondition, profileActionProcessorInterfaceVector: BasicArrayList) =
        this.profileActionProcessorInterfaceVector = profileActionProcessorInterfaceVector

method updateTree*(this: BasicProfileActionScriptCondition) =
        JTreeInterfaceFactory.getInstance().getJTreeInterface().updateJTree()
        var treePath: TreePath = newTreePath(this)
        JTreeInterfaceFactory.getInstance().getJTreeInterface().getActionScriptJTree().expandPath(treePath)

method shouldProcess*(this: BasicProfileActionScriptCondition, frame: int64): bool {.discardable.} =
        let profileActionConditionInterfaceVector: BasicArrayList = this.getProfileActionConditionInterfaceVector()
        let size: int32 = profileActionConditionInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var profileActionScriptConditionInterface: ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(JObject(profileActionConditionInterfaceVector.get(index)))
                if (not profileActionScriptConditionInterface.shouldProcess(frame)):
                    return false
        return true

method process*(this: BasicProfileActionScriptCondition, frame: int64) =
        this.logUtilOfBasicProfileActionScriptCondition.putF(newStringMaker().append("Start - Processing ").appendint(this.getProfileActionProcessorInterfaceVector().size()).append(" inputs").toString(), this, this.commonStrings.PROCESS)
        let profileActionProcessorInterfaceVector: BasicArrayList = this.getProfileActionProcessorInterfaceVector()
        let size: int32 = profileActionProcessorInterfaceVector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var profileActionScriptProcessorInterface: ProfileActionScriptProcessorInterface = ProfileActionScriptProcessorInterface(JObject(profileActionProcessorInterfaceVector.get(index)))
                profileActionScriptProcessorInterface.process(frame)

when declared(newBasicProfileActionScriptConditionHook2):
    newBasicProfileActionScriptConditionHook2 = proc (label: string, node: Node): ProfileActionScriptItem = newBasicProfileActionScriptCondition(label, node)

when declared(newBasicProfileActionScriptConditionHook1):
    newBasicProfileActionScriptConditionHook1 = proc (label: string): ProfileActionScriptItem = newBasicProfileActionScriptCondition(label)

# The subclass module that sets the newTimeIntervalActionScriptConditionHook procs (Nim c2)
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptCondition as JHook_TimeIntervalActionScriptConditionModule

# The subclass module that sets the newAlwaysActionScriptConditionHook procs (Nim c2)
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptCondition as JHook_AlwaysActionScriptConditionModule

# The subclass module that sets the newColorAtActionScriptConditionHook procs (Nim c2)
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptCondition as JHook_ColorAtActionScriptConditionModule

