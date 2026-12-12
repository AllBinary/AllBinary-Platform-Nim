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
# package org.allbinary.input.automation.module.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    InputAutomationModuleConfiguration* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        className*: string
        name*: string
        inputAutomationModuleInterface*: InputAutomationModuleFactoryInterface

proc newInputAutomationModuleConfiguration*(): InputAutomationModuleConfiguration
proc newInputAutomationModuleConfiguration*(abeClientInformation: AbeClientInformationInterface, node: Node): InputAutomationModuleConfiguration
proc newInputAutomationModuleConfiguration*(abeClientInformation: AbeClientInformationInterface, name: string, className: string): InputAutomationModuleConfiguration
proc newInputAutomationModuleConfiguration*(inputAutomationModuleInterface: InputAutomationModuleFactoryInterface): InputAutomationModuleConfiguration
proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration)
proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, node: Node)
proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, name: string, className: string)
proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, inputAutomationModuleInterface: InputAutomationModuleFactoryInterface)
method init*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, node: Node) {.base.}
method init*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface) {.base.}
method toDomNode*(this: InputAutomationModuleConfiguration, document: Document): Node {.base, discardable.}
method getName*(this: InputAutomationModuleConfiguration): string {.base, discardable.}
method setName*(this: InputAutomationModuleConfiguration, name: string) {.base.}
method getClassName*(this: InputAutomationModuleConfiguration): string {.base, discardable.}
method setClassName*(this: InputAutomationModuleConfiguration, className: string) {.base.}
method getInputAutomationModuleInterface*(this: InputAutomationModuleConfiguration): InputAutomationModuleFactoryInterface {.base, discardable.}
method setInputAutomationModuleInterface*(this: InputAutomationModuleConfiguration, inputAutomationModuleInterface: InputAutomationModuleFactoryInterface) {.base.}

import org/allbinary/business/DynamicObjectData as DynamicObjectDataModule
export DynamicObjectDataModule
import org/allbinary/data/tree/dom/DomNodeHelper as DomNodeHelperModule
export DomNodeHelperModule
import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/input/automation/InputAutomationData as InputAutomationDataModule
export InputAutomationDataModule
import org/allbinary/input/automation/module/InputAutomationModuleData as InputAutomationModuleDataModule
export InputAutomationModuleDataModule
import org/allbinary/logic/system/loader/AbeFactory as AbeFactoryModule
export AbeFactoryModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleConfiguration(this: InputAutomationModuleConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.className = ""
    this.name = ""
    
    discard

proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration) =
        this.initFieldsInputAutomationModuleConfiguration()
        discard

proc newInputAutomationModuleConfiguration*(): InputAutomationModuleConfiguration =
    result = jnewNamed(InputAutomationModuleConfiguration(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
    initInputAutomationModuleConfiguration(result)

proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, node: Node) =
        this.initFieldsInputAutomationModuleConfiguration()
        this.init(abeClientInformation, node)

proc newInputAutomationModuleConfiguration*(abeClientInformation: AbeClientInformationInterface, node: Node): InputAutomationModuleConfiguration =
    result = jnewNamed(InputAutomationModuleConfiguration(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
    initInputAutomationModuleConfiguration(result, abeClientInformation, node)

proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, name: string, className: string) =
        this.initFieldsInputAutomationModuleConfiguration()
        this.setName(name)
        this.setClassName(className)
        this.init(abeClientInformation)

proc newInputAutomationModuleConfiguration*(abeClientInformation: AbeClientInformationInterface, name: string, className: string): InputAutomationModuleConfiguration =
    result = jnewNamed(InputAutomationModuleConfiguration(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
    initInputAutomationModuleConfiguration(result, abeClientInformation, name, className)

proc initInputAutomationModuleConfiguration*(this: InputAutomationModuleConfiguration, inputAutomationModuleInterface: InputAutomationModuleFactoryInterface) =
        this.initFieldsInputAutomationModuleConfiguration()
        this.setInputAutomationModuleInterface(inputAutomationModuleInterface)
        this.setClassName(jClassName(this.inputAutomationModuleInterface))

proc newInputAutomationModuleConfiguration*(inputAutomationModuleInterface: InputAutomationModuleFactoryInterface): InputAutomationModuleConfiguration =
    result = jnewNamed(InputAutomationModuleConfiguration(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration")
    initInputAutomationModuleConfiguration(result, inputAutomationModuleInterface)

method init*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface, node: Node) {.base.} =
        var nodeList: NodeList = node.getChildNodes()
        if (not jIsNil(nodeList)):
            var classNameNode: Node = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList)
            if (not jIsNil(classNameNode)):
                this.setClassName(DomNodeHelper.getTextNodeValue(classNameNode))
                this.init(abeClientInformation)
                discard
            else:
                this.logUtil.putF("Class Node Null", this, this.commonStrings.INIT)
        else:
            this.logUtil.putF(jstr(InputAutomationData.NAME) & jstr(" Node Has No Children"), this, "Contructor")

method init*(this: InputAutomationModuleConfiguration, abeClientInformation: AbeClientInformationInterface) {.base.} =
        try:
            this.logUtil.putF(jstr("Name: ") & jstr(this.getName()), this, this.commonStrings.INIT)
            this.logUtil.putF(jstr("ClassName: ") & jstr(this.className), this, this.commonStrings.INIT)
            this.setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface(JObject(AbeFactory.getInstance().getInstance().getInstance(abeClientInformation, this.getClassName()))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)
            raise newJException("RuntimeException", "")

method toDomNode*(this: InputAutomationModuleConfiguration, document: Document): Node {.base, discardable.} =
        var node: Node = document.createElement(InputAutomationModuleData.NAME)
        var classNameNode: Node = ModDomHelper.createTextNode(document, DynamicObjectData.NAME, this.getClassName())
        node.appendChild(classNameNode)
        return node

method getName*(this: InputAutomationModuleConfiguration): string {.base, discardable.} =
        return this.name

method setName*(this: InputAutomationModuleConfiguration, name: string) {.base.} =
        this.logUtil.putF(jstr("Name: ") & jstr(name), this, "setName")
        this.name = name

method getClassName*(this: InputAutomationModuleConfiguration): string {.base, discardable.} =
        return this.className

method setClassName*(this: InputAutomationModuleConfiguration, className: string) {.base.} =
        this.logUtil.putF(jstr("ClassName : ") & jstr(className), this, "setClassName")
        this.className = className

method getInputAutomationModuleInterface*(this: InputAutomationModuleConfiguration): InputAutomationModuleFactoryInterface {.base, discardable.} =
        return this.inputAutomationModuleInterface

method setInputAutomationModuleInterface*(this: InputAutomationModuleConfiguration, inputAutomationModuleInterface: InputAutomationModuleFactoryInterface) {.base.} =
        this.logUtil.putF(jstr("InputAutomationModuleFactoryInterface : ") & jstr(inputAutomationModuleInterface), this, "setInputAutomationModuleInterface")
        this.inputAutomationModuleInterface = inputAutomationModuleInterface
        this.setName(this.inputAutomationModuleInterface.getName())

