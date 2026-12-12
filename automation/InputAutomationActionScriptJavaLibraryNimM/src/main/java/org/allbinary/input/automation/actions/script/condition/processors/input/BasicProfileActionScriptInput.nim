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
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Iterator as IteratorModule
export IteratorModule
import java/util/Set as SetModule
export SetModule
import org/allbinary/input/automation/actions/script/condition/processors/BasicProfileActionScriptProcessor as BasicProfileActionScriptProcessorModule
export BasicProfileActionScriptProcessorModule
import org/allbinary/input/automation/robot/InputRobotInterface as InputRobotInterfaceModule
export InputRobotInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/input/automation/actions/script/condition/processors/input/ProfileActionScriptInputInterface as ProfileActionScriptInputInterfaceModule
export ProfileActionScriptInputInterfaceModule

type
    BasicProfileActionScriptInput* = ref object of BasicProfileActionScriptProcessor
        logUtilOfBasicProfileActionScriptInput*: LogUtil
        inputRobotInterface*: InputRobotInterface
        time*: int32

converter jAsProfileActionScriptInputInterface*(value: BasicProfileActionScriptInput): ProfileActionScriptInputInterface = cast[ProfileActionScriptInputInterface](value)
converter jAsProfileActionScriptProcessorInterface*(value: BasicProfileActionScriptInput): ProfileActionScriptProcessorInterface = cast[ProfileActionScriptProcessorInterface](value)
converter jAsCustomTreeNodeInterface*(value: BasicProfileActionScriptInput): CustomTreeNodeInterface = cast[CustomTreeNodeInterface](value)
converter jAsMutableTreeNode*(value: BasicProfileActionScriptInput): MutableTreeNode = cast[MutableTreeNode](value)
converter jAsDomNodeInterface*(value: BasicProfileActionScriptInput): DomNodeInterface = cast[DomNodeInterface](value)
converter jAsProfileActionScriptItemInterface*(value: BasicProfileActionScriptInput): ProfileActionScriptItemInterface = cast[ProfileActionScriptItemInterface](value)
proc newBasicProfileActionScriptInput*(label: string, node: Node): BasicProfileActionScriptInput
proc newBasicProfileActionScriptInput*(label: string): BasicProfileActionScriptInput
proc initBasicProfileActionScriptInput*(this: BasicProfileActionScriptInput, label: string, node: Node)
proc initBasicProfileActionScriptInput*(this: BasicProfileActionScriptInput, label: string)
method getTime*(this: BasicProfileActionScriptInput): int32 {.discardable.}
method setTime*(this: BasicProfileActionScriptInput, time: int32)
method BasicProfileActionScriptInput_toHashMap*(this: BasicProfileActionScriptInput): HashMap {.discardable.}
method toXmlNode*(this: BasicProfileActionScriptInput, document: Document): Node {.discardable.}
method setInputRobotInterface*(this: BasicProfileActionScriptInput, inputRobotInterface: InputRobotInterface)
method getInputRobotInterface*(this: BasicProfileActionScriptInput): InputRobotInterface {.discardable.}
method toString*(this: BasicProfileActionScriptInput): string {.discardable.}

import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/input/automation/robot/InputRobotFactory as InputRobotFactoryModule
export InputRobotFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/input/automation/actions/script/condition/processors/input/GenericProfileActionScriptInputData as GenericProfileActionScriptInputDataModule
export GenericProfileActionScriptInputDataModule


# Java field initializers run after the base initializer
proc initFieldsBasicProfileActionScriptInput(this: BasicProfileActionScriptInput) =
    this.logUtilOfBasicProfileActionScriptInput = LogUtil.getInstance()
    
    this.time = 0
    discard

proc initBasicProfileActionScriptInput*(this: BasicProfileActionScriptInput, label: string, node: Node) =
        initBasicProfileActionScriptProcessor(this, label, node)
        this.initFieldsBasicProfileActionScriptInput()
        this.logUtilOfBasicProfileActionScriptInput.putF(jstr(this.commonStrings.START) & jstr(label), this, this.commonStrings.CONSTRUCTOR)
        let actionNode: Node = DomSearchHelper.getNode(GenericProfileActionScriptInputData.TYPE, node.getChildNodes())
        let inputTypeString: string = DomNodeHelper.getTextNodeValue(actionNode)
        let timeNode: Node = DomSearchHelper.getNodeNoThrow(GenericProfileActionScriptInputData.DELAY, node.getChildNodes())
        if (not jIsNil(timeNode)):
            let delayString: string = DomNodeHelper.getTextNodeValue(timeNode)
            this.setTime(jValueOfInt(delayString).intValue())
            discard
        else:
            this.setTime(0)
        this.setInputRobotInterface(InputRobotFactory.getInstance().get(inputTypeString))

proc newBasicProfileActionScriptInput*(label: string, node: Node): BasicProfileActionScriptInput =
    result = jnewNamed(BasicProfileActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput")
    initBasicProfileActionScriptInput(result, label, node)

proc initBasicProfileActionScriptInput*(this: BasicProfileActionScriptInput, label: string) =
        initBasicProfileActionScriptProcessor(this, label)
        this.initFieldsBasicProfileActionScriptInput()
        this.logUtilOfBasicProfileActionScriptInput.putF(jstr(this.commonStrings.START) & jstr(label), this, this.commonStrings.CONSTRUCTOR)
        let inputRobotFactory: InputRobotFactory = InputRobotFactory.getInstance()
        let hashtable: ABHashtable = ABHashtable(JObject(inputRobotFactory.get()))
        let set: Set = hashtable.keySet()
        let `iterator`: Iterator = set.`iterator`()
        this.setInputRobotInterface(inputRobotFactory.get(jCastString(`iterator`.next())))
        this.setTime(0)

proc newBasicProfileActionScriptInput*(label: string): BasicProfileActionScriptInput =
    result = jnewNamed(BasicProfileActionScriptInput(), "org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput")
    initBasicProfileActionScriptInput(result, label)

method getTime*(this: BasicProfileActionScriptInput): int32 {.discardable.} =
        return this.time

method setTime*(this: BasicProfileActionScriptInput, time: int32) =
        this.time = time

method BasicProfileActionScriptInput_toHashMap*(this: BasicProfileActionScriptInput): HashMap {.discardable.} =
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(GenericProfileActionScriptInputData.TYPE, this.getInputRobotInterface().getName())
        hashMap.put(GenericProfileActionScriptInputData.DELAY, jstr(this.getTime()))
        this.logUtilOfBasicProfileActionScriptInput.putF(jstr("HashMap: ") & jstr(hashMap.toString()), this, "toHashMap()")
        return hashMap

method toXmlNode*(this: BasicProfileActionScriptInput, document: Document): Node {.discardable.} =
        var node: Node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionScriptInputData.NAME, this.BasicProfileActionScriptInput_toHashMap())
        return node

method setInputRobotInterface*(this: BasicProfileActionScriptInput, inputRobotInterface: InputRobotInterface) =
        this.inputRobotInterface = inputRobotInterface

method getInputRobotInterface*(this: BasicProfileActionScriptInput): InputRobotInterface {.discardable.} =
        return this.inputRobotInterface

method toString*(this: BasicProfileActionScriptInput): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(procCall(BasicProfileActionScriptProcessor(this).toString()))
        stringBuffer.append(" Input Type: ")
        if (not jIsNil(this.getInputRobotInterface())):
            stringBuffer.append(this.getInputRobotInterface().getName())
            discard
        else:
            stringBuffer.append(StringUtil.getInstance().NULL_STRING)
        stringBuffer.append(" Time: ")
        stringBuffer.appendlong(int64(this.getTime()))
        return stringBuffer.toString()

when declared(newBasicProfileActionScriptInputHook2):
    newBasicProfileActionScriptInputHook2 = proc (label: string, node: Node): BasicProfileActionScriptProcessor = newBasicProfileActionScriptInput(label, node)

when declared(newBasicProfileActionScriptInputHook1):
    newBasicProfileActionScriptInputHook1 = proc (label: string): BasicProfileActionScriptProcessor = newBasicProfileActionScriptInput(label)

