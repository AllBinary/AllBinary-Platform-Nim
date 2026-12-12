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
# package org.allbinary.input.automation.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/File as FileModule
export FileModule
import java/io/FileInputStream as FileInputStreamModule
export FileInputStreamModule
import java/util/List as ListModule
export ListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/input/automation/configuration/InputAutomationConfiguration as InputAutomationConfigurationModule
export InputAutomationConfigurationModule

type
    InputAutomationConfigurationFactory* = ref object of JObject
        logUtil*: LogUtil
        inputAutomationConfiguration*: InputAutomationConfiguration

proc newInputAutomationConfigurationFactory*(): InputAutomationConfigurationFactory
proc initInputAutomationConfigurationFactory*(this: InputAutomationConfigurationFactory)
proc getInstance*(t: typedesc[InputAutomationConfigurationFactory]): InputAutomationConfigurationFactory {.discardable.}
method init*(this: InputAutomationConfigurationFactory, abeClientInformation: AbeClientInformationInterface) {.base.}

import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var InputAutomationConfigurationFactory_instanceValue: InputAutomationConfigurationFactory
var InputAutomationConfigurationFactory_instanceSet = false
var InputAutomationConfigurationFactory_instanceFailed = false
proc instance*(t: typedesc[InputAutomationConfigurationFactory]): InputAutomationConfigurationFactory =
    if not InputAutomationConfigurationFactory_instanceSet:
        InputAutomationConfigurationFactory_instanceSet = true
        try:
            InputAutomationConfigurationFactory_instanceValue = newInputAutomationConfigurationFactory()
        except JException:
            InputAutomationConfigurationFactory_instanceFailed = true
            raise
    elif InputAutomationConfigurationFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationConfigurationFactory")
    InputAutomationConfigurationFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsInputAutomationConfigurationFactory(this: InputAutomationConfigurationFactory) =
    this.logUtil = LogUtil.getInstance()
    this.inputAutomationConfiguration = nil
    discard

proc getInstance*(t: typedesc[InputAutomationConfigurationFactory]): InputAutomationConfigurationFactory {.discardable.} =
        return InputAutomationConfigurationFactory.instance

proc initInputAutomationConfigurationFactory*(this: InputAutomationConfigurationFactory) =
        this.initFieldsInputAutomationConfigurationFactory()
        discard

proc newInputAutomationConfigurationFactory*(): InputAutomationConfigurationFactory =
    result = jnewNamed(InputAutomationConfigurationFactory(), "org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory")
    initInputAutomationConfigurationFactory(result)

method init*(this: InputAutomationConfigurationFactory, abeClientInformation: AbeClientInformationInterface) {.base.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let INPUT_AUTOMATION_CONFIGURATION: string = "InputAutomationConfiguration"
        let file: JFile = InputAutomationConfiguration.getFile()
        if file.isFile():
            logUtil.putF("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
            let jaxbContext: JAXBContext = JAXBContext.newInstance("InputAutomationConfiguration")
            let unmarshaller: Unmarshaller = jaxbContext.createUnmarshaller()
            let root: JAXBElement = unmarshaller.unmarshal(newStreamSource(newFileInputStream(file)), "InputAutomationConfiguration")
            this.inputAutomationConfiguration = InputAutomationConfiguration(JObject(root.getValue()))
            let inputAutomationModuleConfigurationList: List = this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList()
            logUtil.putF(jstr(jstr(jstr("isInstalled: ") & jstr(this.inputAutomationConfiguration.isInstalled())) & jstr(" inputAutomationModuleConfigurationList: ")) & jstr(inputAutomationModuleConfigurationList), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
            if (not jIsNil(inputAutomationModuleConfigurationList)):
                let size: int32 = inputAutomationModuleConfigurationList.size()
                var inputAutomationModuleConfiguration: InputAutomationModuleConfiguration = nil
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        inputAutomationModuleConfiguration = InputAutomationModuleConfiguration(JObject(inputAutomationModuleConfigurationList.get(index)))
                        inputAutomationModuleConfiguration.init(abeClientInformation)
            logUtil.putF("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
            discard
        else:
            logUtil.putF("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT)
            this.inputAutomationConfiguration = newInputAutomationConfiguration()

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationConfigurationFactory() {.used.} =
        discard InputAutomationConfigurationFactory.getInstance()
        discard InputAutomationConfigurationFactory.instance


when defined(jClinits):
    proc jclinitInputAutomationConfigurationFactory*() =
        discard InputAutomationConfigurationFactory.instance


