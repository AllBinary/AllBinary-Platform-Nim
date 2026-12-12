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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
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
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputInterface as KeyboardActionScriptInputInterfaceModule
export KeyboardActionScriptInputInterfaceModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel as KeyboardActionScriptInputJPanelModule
export KeyboardActionScriptInputJPanelModule

type
    KeyboardActionScriptInput* = ref object of BasicProfileActionScriptInput
        logUtilOfKeyboardActionScriptInput*: LogUtil
        keyArray*: JArray[int32]
        keyboardActionScriptInputJPanel*: KeyboardActionScriptInputJPanel
        press*: bool
        release*: bool
        delayBetweenKeys*: int32

converter jAsKeyboardActionScriptInputInterface*(value: KeyboardActionScriptInput): KeyboardActionScriptInputInterface = cast[KeyboardActionScriptInputInterface](value)
converter jAsProfileActionScriptInputInterface*(value: KeyboardActionScriptInput): ProfileActionScriptInputInterface = cast[ProfileActionScriptInputInterface](value)
converter jAsProfileActionScriptProcessorInterface*(value: KeyboardActionScriptInput): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: KeyboardActionScriptInput): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: KeyboardActionScriptInput): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: KeyboardActionScriptInput): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: KeyboardActionScriptInput): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newKeyboardActionScriptInput*(node: Node): KeyboardActionScriptInput
proc newKeyboardActionScriptInput*(): KeyboardActionScriptInput
proc initKeyboardActionScriptInput*(this: KeyboardActionScriptInput, node: Node)
proc initKeyboardActionScriptInput*(this: KeyboardActionScriptInput)
method getDelayBetweenKeys*(this: KeyboardActionScriptInput): int32 {.discardable.}
method setDelayBetweenKeys*(this: KeyboardActionScriptInput, delayBetweenKeys: int32)
method isPress*(this: KeyboardActionScriptInput): bool {.discardable.}
method setPress*(this: KeyboardActionScriptInput, press: bool)
method isRelease*(this: KeyboardActionScriptInput): bool {.discardable.}
method setRelease*(this: KeyboardActionScriptInput, release: bool)
method isNormal*(this: KeyboardActionScriptInput): bool {.discardable.}
method setNormal*(this: KeyboardActionScriptInput)
method getKeyArray*(this: KeyboardActionScriptInput): JArray[int32] {.discardable.}
method setKeyArray*(this: KeyboardActionScriptInput, keyArray: JArray[int32])
method showDialog*(this: KeyboardActionScriptInput)
method getText*(this: KeyboardActionScriptInput): string {.discardable.}
method setText*(this: KeyboardActionScriptInput, text: string)
proc getText*(t: typedesc[KeyboardActionScriptInput], integerArray: JArray[int32]): string {.discardable.}
method integerArrayValue*(this: KeyboardActionScriptInput, text: string): JArray[int32] {.discardable.}
method toHashMap*(this: KeyboardActionScriptInput): HashMap {.discardable.}
method toXmlNode*(this: KeyboardActionScriptInput, document: Document): Node {.discardable.}
method process*(this: KeyboardActionScriptInput, frame: int64)
method log*(this: KeyboardActionScriptInput)
method toString*(this: KeyboardActionScriptInput): string {.discardable.}

var KeyboardActionScriptInput_NAMEValue: string
var KeyboardActionScriptInput_NAMESet = false
var KeyboardActionScriptInput_NAMEFailed = false
proc NAME*(t: typedesc[KeyboardActionScriptInput]): string =
    if not KeyboardActionScriptInput_NAMESet:
        KeyboardActionScriptInput_NAMESet = true
        try:
            KeyboardActionScriptInput_NAMEValue = "Keyboard"
        except JException:
            KeyboardActionScriptInput_NAMEFailed = true
            raise
    elif KeyboardActionScriptInput_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class KeyboardActionScriptInput")
    KeyboardActionScriptInput_NAMEValue

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/input/KeySingletonFactory as KeySingletonFactoryModule
export KeySingletonFactoryModule
import org/allbinary/input/KeyUtil as KeyUtilModule
export KeyUtilModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputData as KeyboardActionScriptInputDataModule
export KeyboardActionScriptInputDataModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardInputAutomationProcessor as KeyboardInputAutomationProcessorModule
export KeyboardInputAutomationProcessorModule


# Java field initializers run after the base initializer
proc initFieldsKeyboardActionScriptInput(this: KeyboardActionScriptInput) =
    this.logUtilOfKeyboardActionScriptInput = LogUtil.getInstance()
    this.keyArray = newJArrayFromRefs[int32](KeySingletonFactory.getInstance(KeyEvent.VK_0))
    
    this.press = false
    this.release = false
    this.delayBetweenKeys = 0
    discard

proc initKeyboardActionScriptInput*(this: KeyboardActionScriptInput, node: Node) =
        initBasicProfileActionScriptInput(this, KeyboardActionScriptInput.NAME, node)
        this.initFieldsKeyboardActionScriptInput()
        this.logUtilOfKeyboardActionScriptInput.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        var actionNode: Node = DomSearchHelper.getNode(KeyboardActionScriptInputData.NAME, node.getChildNodes())
        if (not jIsNil(actionNode)):
            var nodeList: NodeList = actionNode.getChildNodes()
            var vector: BasicArrayList = newBasicArrayListD()
            block:
                var index: int32 = 0
                while index < nodeList.getLength():
                    defer: index = index +% 1
                    var childNode: Node = nodeList.item(index)
                    if childNode.getNodeName().startsWith(KeyboardActionScriptInputData.KEY):
                        var keyString: string = DomNodeHelper.getTextNodeValue(childNode)
                        vector.add(jValueOfInt(keyString))
                        discard
                    elif childNode.getNodeName().compareTo(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS) == 0:
                        var time: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setDelayBetweenKeys(jValueOfInt(time).intValue())
                        discard
                    elif childNode.getNodeName().compareTo(KeyboardActionScriptInputData.PRESS) == 0:
                        var value: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setPress(jstr(value))
                        discard
                    elif childNode.getNodeName().compareTo(KeyboardActionScriptInputData.RELEASE) == 0:
                        var value: string = DomNodeHelper.getTextNodeValue(childNode)
                        this.setRelease(jstr(value))
                        discard
                    else:
                        raise newJException("Exception", "Action Script Input Unknown Node")
            this.setKeyArray(JArray[int32](vector.toArrayType(newJArray[int32](vector.size(), default(int32)))))
            discard
        else:
            raise newJException("Exception", "Action Script Input Node Null")
        this.setAllowsChildren(false)
        if (not this.isPress()) and (not this.isRelease()):
            this.setNormal()
        this.keyboardActionScriptInputJPanel = newKeyboardActionScriptInputJPanel(this)

proc newKeyboardActionScriptInput*(node: Node): KeyboardActionScriptInput =
    result = jnewNamed(KeyboardActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput")
    initKeyboardActionScriptInput(result, node)

proc initKeyboardActionScriptInput*(this: KeyboardActionScriptInput) =
        initBasicProfileActionScriptInput(this, KeyboardActionScriptInput.NAME)
        this.initFieldsKeyboardActionScriptInput()
        if (not this.isPress()) and (not this.isRelease()):
            this.setNormal()
        this.setAllowsChildren(false)
        this.setTime(120)
        this.keyboardActionScriptInputJPanel = newKeyboardActionScriptInputJPanel(this)

proc newKeyboardActionScriptInput*(): KeyboardActionScriptInput =
    result = jnewNamed(KeyboardActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput")
    initKeyboardActionScriptInput(result)

method getDelayBetweenKeys*(this: KeyboardActionScriptInput): int32 {.discardable.} =
        return this.delayBetweenKeys

method setDelayBetweenKeys*(this: KeyboardActionScriptInput, delayBetweenKeys: int32) =
        this.delayBetweenKeys = delayBetweenKeys

method isPress*(this: KeyboardActionScriptInput): bool {.discardable.} =
        return this.press

method setPress*(this: KeyboardActionScriptInput, press: bool) =
        this.press = press

method isRelease*(this: KeyboardActionScriptInput): bool {.discardable.} =
        return this.release

method setRelease*(this: KeyboardActionScriptInput, release: bool) =
        this.release = release

method isNormal*(this: KeyboardActionScriptInput): bool {.discardable.} =
        return this.isRelease() and this.isPress()

method setNormal*(this: KeyboardActionScriptInput) =
        this.setPress(true)
        this.setRelease(true)

method getKeyArray*(this: KeyboardActionScriptInput): JArray[int32] {.discardable.} =
        return this.keyArray

method setKeyArray*(this: KeyboardActionScriptInput, keyArray: JArray[int32]) =
        if (not jIsNil(keyArray)):
            this.logUtilOfKeyboardActionScriptInput.putF(jstr(CommonLabels.getInstance().START) & jstr(keyArray.length), this, "setKeyArray")
        this.keyArray = keyArray

method showDialog*(this: KeyboardActionScriptInput) =
        this.keyboardActionScriptInputJPanel.getKeyActionJDialog().setVisible(true)

method getText*(this: KeyboardActionScriptInput): string {.discardable.} =
        return this.getText(this.getKeyArray())

method setText*(this: KeyboardActionScriptInput, text: string) =
        this.logUtilOfKeyboardActionScriptInput.putF(jstr(CommonLabels.getInstance().START) & jstr(text), this, "setText")
        var integerArray: JArray[int32] = this.integerArrayValue(text)
        this.setKeyArray(integerArray)

proc getText*(t: typedesc[KeyboardActionScriptInput], integerArray: JArray[int32]): string {.discardable.} =
        var index: int32 = 0
        var stringBuffer: StringMaker = newStringMaker()
        while index < integerArray.length:
            var nextInteger: int32 = integerArray[index]
            if KeyUtil.isNormallyDisplayed(nextInteger):
                stringBuffer.append(KeyEvent.getKeyText(nextInteger))
                discard
            else:
                stringBuffer.append(jstr(jstr("&#") & jstr(nextInteger)) & jstr(";"))
            index = index +% 1
        return stringBuffer.toString()

method integerArrayValue*(this: KeyboardActionScriptInput, text: string): JArray[int32] {.discardable.} =
        this.logUtilOfKeyboardActionScriptInput.putF(jstr(CommonLabels.getInstance().START) & jstr(text), this, "integerArrayValue")
        var vector: BasicArrayList = newBasicArrayListD()
        var index: int32 = 0
        while index < jLength(text):
            var aChar: uint16 = jCharAt(text, index)
            if aChar == uint16(ord('&')):
                if jCharAt(text, index +% 1) == uint16(ord('#')):
                    var endIndex: int32 = jIndexOf(text, uint16(ord(';')), index +% 1)
                    if endIndex != -1:
                        var nextCharString: string = jSubstring(text, index +% 2, endIndex)
                        this.logUtilOfKeyboardActionScriptInput.putF(jstr(jstr(CommonLabels.getInstance().NEXT) & jstr(" Char String: ")) & jstr(nextCharString), this, "integerArrayValue")
                        vector.add(jValueOfInt(jSubstring(nextCharString, index, jLength(nextCharString))))
                        index = index +% jLength(nextCharString) +% 3
                        continue
            vector.add(KeySingletonFactory.getHashtable().get(jstr(aChar)))
            index = index +% 1
        var integerArray: JArray[int32] = JArray[int32](vector.toArrayType(newJArray[int32](vector.size(), default(int32))))
        return integerArray

method toHashMap*(this: KeyboardActionScriptInput): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        block:
            var index: int32 = 0
            while index < this.getKeyArray().length:
                defer: index = index +% 1
                hashMap.put(jstr(KeyboardActionScriptInputData.KEY) & jstr(index), jstr(this.getKeyArray()[index]))
        hashMap.put(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS, jstr(this.getDelayBetweenKeys()))
        hashMap.put(KeyboardActionScriptInputData.PRESS, jstr(this.isPress()))
        hashMap.put(KeyboardActionScriptInputData.RELEASE, jstr(this.isRelease()))
        this.logUtilOfKeyboardActionScriptInput.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: KeyboardActionScriptInput, document: Document): Node {.discardable.} =
        var node: Node = procCall(BasicProfileActionScriptInput(this).toXmlNode(document))
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, KeyboardActionScriptInputData.NAME, this.toHashMap()))
        return node

method process*(this: KeyboardActionScriptInput, frame: int64) =
        KeyboardInputAutomationProcessor.process(this)

method log*(this: KeyboardActionScriptInput) =
        this.logUtilOfKeyboardActionScriptInput.putF(this.toString(), this, "log")

method toString*(this: KeyboardActionScriptInput): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(procCall(BasicProfileActionScriptInput(this).toString()))
        stringBuffer.append(" Text: ")
        stringBuffer.append(this.getText())
        stringBuffer.append(" isPress: ")
        stringBuffer.appendboolean(this.isPress())
        stringBuffer.append(" isRelease: ")
        stringBuffer.appendboolean(this.isRelease())
        stringBuffer.append(" Between Key Delay: ")
        stringBuffer.appendint(this.getDelayBetweenKeys())
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckKeyboardActionScriptInput() {.used.} =
        discard KeyboardActionScriptInput.getText(default(JArray[int32]))


when declared(newKeyboardActionScriptInputHook1):
    newKeyboardActionScriptInputHook1 = proc (node: Node): BasicProfileActionScriptInput = newKeyboardActionScriptInput(node)

when declared(newKeyboardActionScriptInputHook0):
    newKeyboardActionScriptInputHook0 = proc (): BasicProfileActionScriptInput = newKeyboardActionScriptInput()

