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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Long as LongModule
export LongModule
import java/awt/event/InputEvent as InputEventModule
export InputEventModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/processors/input/BasicProfileActionScriptInput as BasicProfileActionScriptInputModule
export BasicProfileActionScriptInputModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputInterface as MouseActionScriptInputInterfaceModule
export MouseActionScriptInputInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/input/Point as PointModule
export PointModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel as MouseActionScriptInputJPanelModule
export MouseActionScriptInputJPanelModule

type
    MouseActionScriptInput* = ref object of BasicProfileActionScriptInput
        logUtilOfMouseActionScriptInput*: LogUtil
        point*: Point
        buttons*: int32
        mouseActionScriptInputJPanel*: MouseActionScriptInputJPanel

converter jAsMouseActionScriptInputInterface*(value: MouseActionScriptInput): MouseActionScriptInputInterface = cast[MouseActionScriptInputInterface](value)
converter jAsProfileActionScriptInputInterface*(value: MouseActionScriptInput): ProfileActionScriptInputInterface = cast[ProfileActionScriptInputInterface](value)
converter jAsProfileActionScriptProcessorInterface*(value: MouseActionScriptInput): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: MouseActionScriptInput): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: MouseActionScriptInput): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: MouseActionScriptInput): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: MouseActionScriptInput): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newMouseActionScriptInput*(node: Node): MouseActionScriptInput
proc newMouseActionScriptInput*(): MouseActionScriptInput
proc initMouseActionScriptInput*(this: MouseActionScriptInput, node: Node)
proc initMouseActionScriptInput*(this: MouseActionScriptInput)
method setPoint*(this: MouseActionScriptInput, point: Point)
method getPoint*(this: MouseActionScriptInput): Point {.discardable.}
method getButtonClicks*(this: MouseActionScriptInput): int32 {.discardable.}
method setButtonClicks*(this: MouseActionScriptInput, buttons: int32)
method showDialog*(this: MouseActionScriptInput)
method toHashMap*(this: MouseActionScriptInput): HashMap {.discardable.}
method toXmlNode*(this: MouseActionScriptInput, document: Document): Node {.discardable.}
method process*(this: MouseActionScriptInput, frame: int64)
method log*(this: MouseActionScriptInput)

var MouseActionScriptInput_NAMEValue: string
var MouseActionScriptInput_NAMESet = false
var MouseActionScriptInput_NAMEFailed = false
proc NAME*(t: typedesc[MouseActionScriptInput]): string =
    if not MouseActionScriptInput_NAMESet:
        MouseActionScriptInput_NAMESet = true
        try:
            MouseActionScriptInput_NAMEValue = "Mouse"
        except JException:
            MouseActionScriptInput_NAMEFailed = true
            raise
    elif MouseActionScriptInput_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class MouseActionScriptInput")
    MouseActionScriptInput_NAMEValue

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/java/bool/BooleanFactory as BooleanFactoryModule
export BooleanFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputData as MouseActionScriptInputDataModule
export MouseActionScriptInputDataModule
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseInputAutomationProcessor as MouseInputAutomationProcessorModule
export MouseInputAutomationProcessorModule


# Java field initializers run after the base initializer
proc initFieldsMouseActionScriptInput(this: MouseActionScriptInput) =
    this.logUtilOfMouseActionScriptInput = LogUtil.getInstance()
    
    this.buttons = 0
    
    discard

proc initMouseActionScriptInput*(this: MouseActionScriptInput, node: Node) =
        initBasicProfileActionScriptInput(this, MouseActionScriptInput.NAME, node)
        this.initFieldsMouseActionScriptInput()
        this.logUtilOfMouseActionScriptInput.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.point = newPoint()
        var actionNode: Node = DomSearchHelper.getNode(MouseActionScriptInputData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().compareTo(MouseActionScriptInputData.BUTTONS) == 0:
                        var buttons: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setButtonClicks(jValueOfInt(buttons).intValue())
                        discard
                    elif childNode.getNodeName().compareTo(MouseActionScriptInputData.MOVE) == 0:
                        var mouseXNode: Node = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_X, childNode.getChildNodes())
                        var mouseXString: string = DomNodeHelper.getTextNodeValue(mouseXNode)
                        var mouseXInteger: int32 = jUnboxInteger(jValueOfInt(mouseXString))
                        var mouseYNode: Node = DomSearchHelper.getNode(MouseActionScriptInputData.MOVE_Y, childNode.getChildNodes())
                        var mouseYString: string = DomNodeHelper.getTextNodeValue(mouseYNode)
                        var mouseYInteger: int32 = jUnboxInteger(jValueOfInt(mouseYString))
                        var newPoint: Point = newPoint(mouseXInteger.intValue(), mouseYInteger.intValue())
                        this.setPoint(newPoint)
                        discard
                    else:
                        raise newJException("Exception", "Action Script Input Unknown Node")
        else:
            raise newJException("Exception", "Action Script Input Node Null")
        this.setAllowsChildren(false)
        this.mouseActionScriptInputJPanel = newMouseActionScriptInputJPanel(this)

proc newMouseActionScriptInput*(node: Node): MouseActionScriptInput =
    result = jnewNamed(MouseActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput")
    initMouseActionScriptInput(result, node)

proc initMouseActionScriptInput*(this: MouseActionScriptInput) =
        initBasicProfileActionScriptInput(this, MouseActionScriptInput.NAME)
        this.initFieldsMouseActionScriptInput()
        this.point = newPoint()
        this.setAllowsChildren(false)
        this.mouseActionScriptInputJPanel = newMouseActionScriptInputJPanel(this)

proc newMouseActionScriptInput*(): MouseActionScriptInput =
    result = jnewNamed(MouseActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput")
    initMouseActionScriptInput(result)

method setPoint*(this: MouseActionScriptInput, point: Point) =
        this.point = point

method getPoint*(this: MouseActionScriptInput): Point {.discardable.} =
        return this.point

method getButtonClicks*(this: MouseActionScriptInput): int32 {.discardable.} =
        return this.buttons

method setButtonClicks*(this: MouseActionScriptInput, buttons: int32) =
        this.buttons = buttons

method showDialog*(this: MouseActionScriptInput) =
        this.mouseActionScriptInputJPanel.getMouseActionJDialog().setVisible(true)

method toHashMap*(this: MouseActionScriptInput): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(MouseActionScriptInputData.BUTTONS, jstr(this.getButtonClicks()))
        this.logUtilOfMouseActionScriptInput.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: MouseActionScriptInput, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptInput(this).toXmlNode(document))
        var mouseNode: Node = ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.NAME, this.toHashMap())
        node.appendChild(mouseNode)
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(MouseActionScriptInputData.MOVE_X, jstr(this.getPoint().x))
        hashMap.put(MouseActionScriptInputData.MOVE_Y, jstr(this.getPoint().y))
        mouseNode.appendChild(ModDomHelper.createNodeWithValueNodes(document, MouseActionScriptInputData.MOVE, hashMap))
        return node

method process*(this: MouseActionScriptInput, frame: int64) =
        MouseInputAutomationProcessor.process(this)

method log*(this: MouseActionScriptInput) =
        var buttonStringBuffer: StringMaker = newStringMaker()
        buttonStringBuffer.append("1: ")
        let booleanFactory: BooleanFactory = BooleanFactory.getInstance()
        if (this.getButtonClicks() and InputEvent.BUTTON1_MASK) != 0:
            buttonStringBuffer.append(booleanFactory.TRUE_STRING)
            discard
        else:
            buttonStringBuffer.append(booleanFactory.FALSE_STRING)
        buttonStringBuffer.append(" 2: ")
        if (this.getButtonClicks() and InputEvent.BUTTON2_MASK) != 0:
            buttonStringBuffer.append(booleanFactory.TRUE_STRING)
            discard
        else:
            buttonStringBuffer.append(booleanFactory.FALSE_STRING)
        buttonStringBuffer.append(" 3: ")
        if (this.getButtonClicks() and InputEvent.BUTTON3_MASK) != 0:
            buttonStringBuffer.append(booleanFactory.TRUE_STRING)
            discard
        else:
            buttonStringBuffer.append(booleanFactory.FALSE_STRING)
        this.logUtilOfMouseActionScriptInput.putF(jstr(jstr(jstr(jstr(jstr("Input Type: ") & jstr(this.getInputRobotInterface().getName())) & jstr(" Point: ")) & jstr(this.getPoint())) & jstr(" Buttons Clicked: ")) & jstr(buttonStringBuffer.toString()), this, "log")

when declared(newMouseActionScriptInputHook1):
    newMouseActionScriptInputHook1 = proc (node: Node): BasicProfileActionScriptInput = newMouseActionScriptInput(node)

when declared(newMouseActionScriptInputHook0):
    newMouseActionScriptInputHook0 = proc (): BasicProfileActionScriptInput = newMouseActionScriptInput()

