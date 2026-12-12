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
import java/io/File as FileModule
export FileModule
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/List as ListModule
export ListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule

type
    InputAutomationModuleConfigurations* = ref object of JObject
        logUtil*: LogUtil
        hashMap*: HashMap

proc newInputAutomationModuleConfigurations*(abeClientInformation: AbeClientInformationInterface, file: JFile): InputAutomationModuleConfigurations
proc newInputAutomationModuleConfigurations*(abeClientInformation: AbeClientInformationInterface, document: Document): InputAutomationModuleConfigurations
proc newInputAutomationModuleConfigurations*(inputAutomationModuleConfigurationList: List): InputAutomationModuleConfigurations
proc newInputAutomationModuleConfigurations*(): InputAutomationModuleConfigurations
proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, abeClientInformation: AbeClientInformationInterface, file: JFile)
proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, abeClientInformation: AbeClientInformationInterface, document: Document)
proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfigurationList: List)
proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations)
method add*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.}
method remove*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.}
method getHashMap*(this: InputAutomationModuleConfigurations): HashMap {.base, discardable.}
method setHashMap*(this: InputAutomationModuleConfigurations, hashMap: HashMap) {.base.}

import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/input/automation/module/InputAutomationModuleData as InputAutomationModuleDataModule
export InputAutomationModuleDataModule
import org/allbinary/input/automation/module/NewInputAutomationModulesData as NewInputAutomationModulesDataModule
export NewInputAutomationModulesDataModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleConfigurations(this: InputAutomationModuleConfigurations) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, abeClientInformation: AbeClientInformationInterface, file: JFile) =
        this.initFieldsInputAutomationModuleConfigurations()
        this.setHashMap(newHashMap())
        let bytes: JArray[int8] = newJArray[int8](100000, default(int8))
        let idFile: FileInputStream = newFileInputStream(file)
        let length: int32 = idFile.read(bytes)
        let data: string = jNewString(bytes)
        let endIndex: int32 = jLastIndexOf(data, uint16(ord('>')))
        let document: Document = DomDocumentHelper.create(jSubstring(data, 0, endIndex +% 1))
        let nodeList: NodeList = document.getElementsByTagName(NewInputAutomationModulesData.NAME)
        if nodeList.getLength() > 0:
            let nameNodeList: NodeList = document.getElementsByTagName(InputAutomationModuleData.NAME)
            this.logUtil.putF(jstr("Number Of Module(s) Specified: ") & jstr(nameNodeList.getLength()), this, "Contructor")
            block:
                var index: int32 = 0
                while index < nameNodeList.getLength():
                    defer: index = index +% 1
                    let node: Node = nameNodeList.item(index)
                    this.add(newInputAutomationModuleConfiguration(abeClientInformation, node))

proc newInputAutomationModuleConfigurations*(abeClientInformation: AbeClientInformationInterface, file: JFile): InputAutomationModuleConfigurations =
    result = jnewNamed(InputAutomationModuleConfigurations(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
    initInputAutomationModuleConfigurations(result, abeClientInformation, file)

proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, abeClientInformation: AbeClientInformationInterface, document: Document) =
        this.initFieldsInputAutomationModuleConfigurations()
        this.setHashMap(newHashMap())
        let nameNodeList: NodeList = document.getElementsByTagName(InputAutomationModuleData.NAME)
        this.logUtil.putF(jstr("Number Of Module(s) Specified: ") & jstr(nameNodeList.getLength()), this, "Contructor")
        block:
            var index: int32 = 0
            while index < nameNodeList.getLength():
                defer: index = index +% 1
                var node: Node = nameNodeList.item(index)
                this.add(newInputAutomationModuleConfiguration(abeClientInformation, node))

proc newInputAutomationModuleConfigurations*(abeClientInformation: AbeClientInformationInterface, document: Document): InputAutomationModuleConfigurations =
    result = jnewNamed(InputAutomationModuleConfigurations(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
    initInputAutomationModuleConfigurations(result, abeClientInformation, document)

proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfigurationList: List) =
        this.initFieldsInputAutomationModuleConfigurations()
        this.setHashMap(newHashMap())
        let size: int32 = inputAutomationModuleConfigurationList.size()
        var inputAutomationModuleConfiguration: InputAutomationModuleConfiguration = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                inputAutomationModuleConfiguration = InputAutomationModuleConfiguration(JObject(inputAutomationModuleConfigurationList.get(index)))
                this.add(inputAutomationModuleConfiguration)

proc newInputAutomationModuleConfigurations*(inputAutomationModuleConfigurationList: List): InputAutomationModuleConfigurations =
    result = jnewNamed(InputAutomationModuleConfigurations(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
    initInputAutomationModuleConfigurations(result, inputAutomationModuleConfigurationList)

proc initInputAutomationModuleConfigurations*(this: InputAutomationModuleConfigurations) =
        this.initFieldsInputAutomationModuleConfigurations()
        this.setHashMap(newHashMap())

proc newInputAutomationModuleConfigurations*(): InputAutomationModuleConfigurations =
    result = jnewNamed(InputAutomationModuleConfigurations(), "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations")
    initInputAutomationModuleConfigurations(result)

method add*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.} =
        this.getHashMap().put(inputAutomationModuleConfiguration.getClassName(), inputAutomationModuleConfiguration)

method remove*(this: InputAutomationModuleConfigurations, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.} =
        this.getHashMap().remove(inputAutomationModuleConfiguration.getClassName())

method getHashMap*(this: InputAutomationModuleConfigurations): HashMap {.base, discardable.} =
        return this.hashMap

method setHashMap*(this: InputAutomationModuleConfigurations, hashMap: HashMap) {.base.} =
        this.hashMap = hashMap

