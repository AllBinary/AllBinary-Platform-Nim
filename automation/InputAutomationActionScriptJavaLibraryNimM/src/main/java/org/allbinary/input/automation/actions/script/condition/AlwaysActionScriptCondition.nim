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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/BasicProfileActionScriptCondition as BasicProfileActionScriptConditionModule
export BasicProfileActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionInterface as AlwaysActionScriptConditionInterfaceModule
export AlwaysActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionJPanel as AlwaysActionScriptConditionJPanelModule
export AlwaysActionScriptConditionJPanelModule

type
    AlwaysActionScriptCondition* = ref object of BasicProfileActionScriptCondition
        logUtilOfAlwaysActionScriptCondition*: LogUtil
        alwaysActionScriptConditionJPanel*: AlwaysActionScriptConditionJPanel
        isOn*: bool

converter jAsAlwaysActionScriptConditionInterface*(value: AlwaysActionScriptCondition): AlwaysActionScriptConditionInterface = cast[AlwaysActionScriptConditionInterface](value)
proc newAlwaysActionScriptCondition*(node: Node): AlwaysActionScriptCondition
proc newAlwaysActionScriptCondition*(): AlwaysActionScriptCondition
proc initAlwaysActionScriptCondition*(this: AlwaysActionScriptCondition, node: Node)
proc initAlwaysActionScriptCondition*(this: AlwaysActionScriptCondition)
method init*(this: AlwaysActionScriptCondition)
method isIsOn*(this: AlwaysActionScriptCondition): bool {.discardable.}
method setIsOn*(this: AlwaysActionScriptCondition, isOn: bool)
method showDialog*(this: AlwaysActionScriptCondition)
method toHashMap*(this: AlwaysActionScriptCondition): HashMap {.discardable.}
method toXmlNode*(this: AlwaysActionScriptCondition, document: Document): Node {.discardable.}
method shouldProcess*(this: AlwaysActionScriptCondition, frame: int64): bool {.discardable.}
method log*(this: AlwaysActionScriptCondition)

var AlwaysActionScriptCondition_NAMEValue: string
var AlwaysActionScriptCondition_NAMESet = false
var AlwaysActionScriptCondition_NAMEFailed = false
proc NAME*(t: typedesc[AlwaysActionScriptCondition]): string =
    if not AlwaysActionScriptCondition_NAMESet:
        AlwaysActionScriptCondition_NAMESet = true
        try:
            AlwaysActionScriptCondition_NAMEValue = "Always On/Off"
        except JException:
            AlwaysActionScriptCondition_NAMEFailed = true
            raise
    elif AlwaysActionScriptCondition_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AlwaysActionScriptCondition")
    AlwaysActionScriptCondition_NAMEValue

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionData as AlwaysActionScriptConditionDataModule
export AlwaysActionScriptConditionDataModule


# Java field initializers run after the base initializer
proc initFieldsAlwaysActionScriptCondition(this: AlwaysActionScriptCondition) =
    this.logUtilOfAlwaysActionScriptCondition = LogUtil.getInstance()
    
    this.isOn = false
    discard

proc initAlwaysActionScriptCondition*(this: AlwaysActionScriptCondition, node: Node) =
        initBasicProfileActionScriptCondition(this, AlwaysActionScriptCondition.NAME, node)
        this.initFieldsAlwaysActionScriptCondition()
        var actionNode: Node = DomSearchHelper.getNode(AlwaysActionScriptConditionData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().compareTo(AlwaysActionScriptConditionData.IS_ON) == 0:
                        var booleanString: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setIsOn(booleanString.booleanValue())
                        discard
                    else:
                        raise newJException("Exception", "Action Script Condition Unknown Node")
        else:
            raise newJException("Exception", "Action Script Condition Node Null")
        this.init()

proc newAlwaysActionScriptCondition*(node: Node): AlwaysActionScriptCondition =
    result = jnewNamed(AlwaysActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition")
    initAlwaysActionScriptCondition(result, node)

proc initAlwaysActionScriptCondition*(this: AlwaysActionScriptCondition) =
        initBasicProfileActionScriptCondition(this, AlwaysActionScriptCondition.NAME)
        this.initFieldsAlwaysActionScriptCondition()
        this.init()

proc newAlwaysActionScriptCondition*(): AlwaysActionScriptCondition =
    result = jnewNamed(AlwaysActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition")
    initAlwaysActionScriptCondition(result)

method init*(this: AlwaysActionScriptCondition) =
        this.alwaysActionScriptConditionJPanel = newAlwaysActionScriptConditionJPanel(this)

method isIsOn*(this: AlwaysActionScriptCondition): bool {.discardable.} =
        return this.isOn

method setIsOn*(this: AlwaysActionScriptCondition, isOn: bool) =
        this.isOn = isOn

method showDialog*(this: AlwaysActionScriptCondition) =
        this.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog().setVisible(true)

method toHashMap*(this: AlwaysActionScriptCondition): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(AlwaysActionScriptConditionData.IS_ON, jstr(this.isIsOn()))
        this.logUtilOfAlwaysActionScriptCondition.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: AlwaysActionScriptCondition, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptCondition(this).toXmlNode(document))
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, AlwaysActionScriptConditionData.NAME, this.toHashMap()))
        return node

method shouldProcess*(this: AlwaysActionScriptCondition, frame: int64): bool {.discardable.} =
        if this.isIsOn():
            return procCall(BasicProfileActionScriptCondition(this).shouldProcess(frame))
        return false

method log*(this: AlwaysActionScriptCondition) =
        this.logUtilOfAlwaysActionScriptCondition.putF(jstr("Is On: ") & jstr(this.isIsOn()), this, "log")

when declared(newAlwaysActionScriptConditionHook1):
    newAlwaysActionScriptConditionHook1 = proc (node: Node): BasicProfileActionScriptCondition = newAlwaysActionScriptCondition(node)

when declared(newAlwaysActionScriptConditionHook0):
    newAlwaysActionScriptConditionHook0 = proc (): BasicProfileActionScriptCondition = newAlwaysActionScriptCondition()

