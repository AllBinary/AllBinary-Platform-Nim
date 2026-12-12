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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/time/TimeDelayHelper as TimeDelayHelperModule
export TimeDelayHelperModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/BasicProfileActionScriptCondition as BasicProfileActionScriptConditionModule
export BasicProfileActionScriptConditionModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionInterface as TimeIntervalActionScriptConditionInterfaceModule
export TimeIntervalActionScriptConditionInterfaceModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionJPanel as TimeIntervalActionScriptConditionJPanelModule
export TimeIntervalActionScriptConditionJPanelModule

type
    TimeIntervalActionScriptCondition* = ref object of BasicProfileActionScriptCondition
        logUtilOfTimeIntervalActionScriptCondition*: LogUtil
        timeIntervalActionScriptConditionJPanel*: TimeIntervalActionScriptConditionJPanel
        timeHelper*: TimeDelayHelper

converter jAsTimeIntervalActionScriptConditionInterface*(value: TimeIntervalActionScriptCondition): TimeIntervalActionScriptConditionInterface = cast[TimeIntervalActionScriptConditionInterface](value)
proc newTimeIntervalActionScriptCondition*(node: Node): TimeIntervalActionScriptCondition
proc newTimeIntervalActionScriptCondition*(): TimeIntervalActionScriptCondition
proc initTimeIntervalActionScriptCondition*(this: TimeIntervalActionScriptCondition, node: Node)
proc initTimeIntervalActionScriptCondition*(this: TimeIntervalActionScriptCondition)
method init*(this: TimeIntervalActionScriptCondition)
method showDialog*(this: TimeIntervalActionScriptCondition)
method toHashMap*(this: TimeIntervalActionScriptCondition): HashMap {.discardable.}
method toXmlNode*(this: TimeIntervalActionScriptCondition, document: Document): Node {.discardable.}
method log*(this: TimeIntervalActionScriptCondition)
method getTimeDelayHelper*(this: TimeIntervalActionScriptCondition): TimeDelayHelper {.discardable.}
method setTimeDelayHelper*(this: TimeIntervalActionScriptCondition, timeHelper: TimeDelayHelper)
method shouldProcess*(this: TimeIntervalActionScriptCondition, frame: int64): bool {.discardable.}

var TimeIntervalActionScriptCondition_NAMEValue: string
var TimeIntervalActionScriptCondition_NAMESet = false
var TimeIntervalActionScriptCondition_NAMEFailed = false
proc NAME*(t: typedesc[TimeIntervalActionScriptCondition]): string =
    if not TimeIntervalActionScriptCondition_NAMESet:
        TimeIntervalActionScriptCondition_NAMESet = true
        try:
            TimeIntervalActionScriptCondition_NAMEValue = "Time Interval"
        except JException:
            TimeIntervalActionScriptCondition_NAMEFailed = true
            raise
    elif TimeIntervalActionScriptCondition_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TimeIntervalActionScriptCondition")
    TimeIntervalActionScriptCondition_NAMEValue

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
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionData as TimeIntervalActionScriptConditionDataModule
export TimeIntervalActionScriptConditionDataModule


# Java field initializers run after the base initializer
proc initFieldsTimeIntervalActionScriptCondition(this: TimeIntervalActionScriptCondition) =
    this.logUtilOfTimeIntervalActionScriptCondition = LogUtil.getInstance()
    
    
    discard

proc initTimeIntervalActionScriptCondition*(this: TimeIntervalActionScriptCondition, node: Node) =
        initBasicProfileActionScriptCondition(this, TimeIntervalActionScriptCondition.NAME, node)
        this.initFieldsTimeIntervalActionScriptCondition()
        var actionNode: Node = DomSearchHelper.getNode(TimeIntervalActionScriptConditionData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().compareTo(TimeIntervalActionScriptConditionData.TIME) == 0:
                        var interval: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setTimeDelayHelper(newTimeDelayHelper(jValueOfInt(interval)))
                        discard
                    else:
                        raise newJException("Exception", "Time Interval Action Script Condition Unknown Node")
        else:
            raise newJException("Exception", "Time Interval Action Script Condition Node Null")
        this.init()

proc newTimeIntervalActionScriptCondition*(node: Node): TimeIntervalActionScriptCondition =
    result = jnewNamed(TimeIntervalActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition")
    initTimeIntervalActionScriptCondition(result, node)

proc initTimeIntervalActionScriptCondition*(this: TimeIntervalActionScriptCondition) =
        initBasicProfileActionScriptCondition(this, TimeIntervalActionScriptCondition.NAME)
        this.initFieldsTimeIntervalActionScriptCondition()
        this.setTimeDelayHelper(newTimeDelayHelper(0))
        this.init()

proc newTimeIntervalActionScriptCondition*(): TimeIntervalActionScriptCondition =
    result = jnewNamed(TimeIntervalActionScriptCondition(), "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition")
    initTimeIntervalActionScriptCondition(result)

method init*(this: TimeIntervalActionScriptCondition) =
        this.timeIntervalActionScriptConditionJPanel = newTimeIntervalActionScriptConditionJPanel(this)

method showDialog*(this: TimeIntervalActionScriptCondition) =
        this.timeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog().setVisible(true)

method toHashMap*(this: TimeIntervalActionScriptCondition): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(TimeIntervalActionScriptConditionData.TIME, jstr(this.timeHelper.delay))
        this.logUtilOfTimeIntervalActionScriptCondition.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: TimeIntervalActionScriptCondition, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptCondition(this).toXmlNode(document))
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, TimeIntervalActionScriptConditionData.NAME, this.toHashMap()))
        return node

method log*(this: TimeIntervalActionScriptCondition) =
        this.logUtilOfTimeIntervalActionScriptCondition.putF(jstr("Time Interval: ") & jstr(this.timeHelper.delay), this, "log")

method getTimeDelayHelper*(this: TimeIntervalActionScriptCondition): TimeDelayHelper {.discardable.} =
        return this.timeHelper

method setTimeDelayHelper*(this: TimeIntervalActionScriptCondition, timeHelper: TimeDelayHelper) =
        this.timeHelper = timeHelper

method shouldProcess*(this: TimeIntervalActionScriptCondition, frame: int64): bool {.discardable.} =
        let timeHelper: TimeDelayHelper = this.getTimeDelayHelper()
        if timeHelper.isTimeTNT():
            timeHelper.setStartTimeTNT()
            return procCall(BasicProfileActionScriptCondition(this).shouldProcess(frame))
        return false

when declared(newTimeIntervalActionScriptConditionHook1):
    newTimeIntervalActionScriptConditionHook1 = proc (node: Node): BasicProfileActionScriptCondition = newTimeIntervalActionScriptCondition(node)

when declared(newTimeIntervalActionScriptConditionHook0):
    newTimeIntervalActionScriptConditionHook0 = proc (): BasicProfileActionScriptCondition = newTimeIntervalActionScriptCondition()

