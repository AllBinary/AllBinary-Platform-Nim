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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/input/automation/actions/script/ProfileActionScriptNodeInterface as ProfileActionScriptNodeInterfaceModule
export ProfileActionScriptNodeInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionJPanel as GenericProfileActionJPanelModule
export GenericProfileActionJPanelModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    GenericProfileActionScript* = ref object of DefaultMutableTreeNode
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        genericProfileActionJPanel*: GenericProfileActionJPanel
        profileActionConditionInterfaceVector*: BasicArrayList

converter jAsProfileActionScriptNodeInterface*(value: GenericProfileActionScript): ProfileActionScriptNodeInterface = cast[ProfileActionScriptNodeInterface](value)
converter jAsDomNodeInterface*(value: GenericProfileActionScript): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsMutableTreeNode*(value: GenericProfileActionScript): MutableTreeNode = cast[MutableTreeNode](value)
proc newGenericProfileActionScript*(genericProfileActionJPanel: GenericProfileActionJPanel, node: Node): GenericProfileActionScript
proc newGenericProfileActionScript*(genericProfileActionJPanel: GenericProfileActionJPanel): GenericProfileActionScript
proc initGenericProfileActionScript*(this: GenericProfileActionScript, genericProfileActionJPanel: GenericProfileActionJPanel, node: Node)
proc initGenericProfileActionScript*(this: GenericProfileActionScript, genericProfileActionJPanel: GenericProfileActionJPanel)
method addCondition*(this: GenericProfileActionScript, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface)
method removeCondition*(this: GenericProfileActionScript, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface)
method toHashMap*(this: GenericProfileActionScript): HashMap {.discardable.}
method getProfileActionConditionInterfaceVector*(this: GenericProfileActionScript): BasicArrayList {.discardable.}
method setProfileActionConditionInterfaceVector*(this: GenericProfileActionScript, profileActionConditionInterfaceVector: BasicArrayList)
method toXmlNode*(this: GenericProfileActionScript, document: Document): Node {.discardable.}

var GenericProfileActionScript_NAMEValue: string
var GenericProfileActionScript_NAMESet = false
var GenericProfileActionScript_NAMEFailed = false
proc NAME*(t: typedesc[GenericProfileActionScript]): string =
    if not GenericProfileActionScript_NAMESet:
        GenericProfileActionScript_NAMESet = true
        try:
            GenericProfileActionScript_NAMEValue = "Root"
        except JException:
            GenericProfileActionScript_NAMEFailed = true
            raise
    elif GenericProfileActionScript_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericProfileActionScript")
    GenericProfileActionScript_NAMEValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionFactory as ProfileActionScriptConditionFactoryModule
export ProfileActionScriptConditionFactoryModule
import org/allbinary/input/automation/actions/script/condition/ProfileActionScriptConditionInterface as ProfileActionScriptConditionInterfaceModule
export ProfileActionScriptConditionInterfaceModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/GenericProfileActionData as GenericProfileActionDataModule
export GenericProfileActionDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule


# Java field initializers run after the base initializer
proc initFieldsGenericProfileActionScript(this: GenericProfileActionScript) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    discard

proc initGenericProfileActionScript*(this: GenericProfileActionScript, genericProfileActionJPanel: GenericProfileActionJPanel, node: Node) =
        initDefaultMutableTreeNode(this, GenericProfileActionScript.NAME)
        this.initFieldsGenericProfileActionScript()
        this.genericProfileActionJPanel = genericProfileActionJPanel
        this.setProfileActionConditionInterfaceVector(newBasicArrayListD())
        var actionScriptNode: Node = DomSearchHelper.getNode(GenericProfileActionData.SCRIPT, node.getChildNodes())
        if (not jIsNil(actionScriptNode)):
            var nodeList: NodeList = actionScriptNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var actionConditionNode: Node = nodeList.item(index)
                    if actionConditionNode.getNodeType() == Node.ELEMENT_NODE:
                        this.addCondition(ProfileActionScriptConditionFactory.getInstance(actionConditionNode))
        else:
            raise newJException("Exception", "Profile Action Script Node Null")

proc newGenericProfileActionScript*(genericProfileActionJPanel: GenericProfileActionJPanel, node: Node): GenericProfileActionScript =
    result = jnewNamed(GenericProfileActionScript(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript")
    initGenericProfileActionScript(result, genericProfileActionJPanel, node)

proc initGenericProfileActionScript*(this: GenericProfileActionScript, genericProfileActionJPanel: GenericProfileActionJPanel) =
        when declared(initDefaultMutableTreeNode): initDefaultMutableTreeNode(this)
        this.initFieldsGenericProfileActionScript()
        this.genericProfileActionJPanel = genericProfileActionJPanel
        this.setProfileActionConditionInterfaceVector(newBasicArrayListD())

proc newGenericProfileActionScript*(genericProfileActionJPanel: GenericProfileActionJPanel): GenericProfileActionScript =
    result = jnewNamed(GenericProfileActionScript(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript")
    initGenericProfileActionScript(result, genericProfileActionJPanel)

method addCondition*(this: GenericProfileActionScript, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface) =
        this.logUtil.putF(this.commonStrings.START, this, "addCondition")
        this.getProfileActionConditionInterfaceVector().add(profileActionScriptNodeInterface)
        this.add(profileActionScriptNodeInterface)

method removeCondition*(this: GenericProfileActionScript, profileActionScriptNodeInterface: ProfileActionScriptNodeInterface) =
        this.logUtil.putF(this.commonStrings.START, this, "removeCondition")
        this.getProfileActionConditionInterfaceVector().remove(profileActionScriptNodeInterface)
        this.remove(profileActionScriptNodeInterface)

method toHashMap*(this: GenericProfileActionScript): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        this.logUtil.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method getProfileActionConditionInterfaceVector*(this: GenericProfileActionScript): BasicArrayList {.discardable.} =
        return this.profileActionConditionInterfaceVector

method setProfileActionConditionInterfaceVector*(this: GenericProfileActionScript, profileActionConditionInterfaceVector: BasicArrayList) =
        this.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector

method toXmlNode*(this: GenericProfileActionScript, document: Document): Node {.discardable.} =
        var node: Node = document.createElement(GenericProfileActionData.SCRIPT)
        let vector: BasicArrayList = this.getProfileActionConditionInterfaceVector()
        let size: int32 = vector.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var profileActionConditionInterface: ProfileActionScriptConditionInterface = ProfileActionScriptConditionInterface(JObject(vector.get(index)))
                node.appendChild(profileActionConditionInterface.toXmlNode(document))
        return node

when declared(newGenericProfileActionScriptHook2):
    newGenericProfileActionScriptHook2 = proc (genericProfileActionJPanel: GenericProfileActionJPanel, node: Node): DefaultMutableTreeNode = newGenericProfileActionScript(genericProfileActionJPanel, node)

when declared(newGenericProfileActionScriptHook1):
    newGenericProfileActionScriptHook1 = proc (genericProfileActionJPanel: GenericProfileActionJPanel): DefaultMutableTreeNode = newGenericProfileActionScript(genericProfileActionJPanel)

