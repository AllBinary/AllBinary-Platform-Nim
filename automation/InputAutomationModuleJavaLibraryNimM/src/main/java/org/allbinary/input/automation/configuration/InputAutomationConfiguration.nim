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
import java/util/List as ListModule
export ListModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

#name="inputAutomationConfiguration", 
type
    InputAutomationConfiguration* = ref object of JObject
        logUtil*: LogUtil
        installed*: bool
        inputAutomationModuleConfigurationList*: List

proc newInputAutomationConfiguration*(): InputAutomationConfiguration
proc initInputAutomationConfiguration*(this: InputAutomationConfiguration)
proc getFile*(t: typedesc[InputAutomationConfiguration]): JFile {.discardable.}
method isInstalled*(this: InputAutomationConfiguration): bool {.base, discardable.}
method setInstalled*(this: InputAutomationConfiguration, installed: bool) {.base.}
method getInputAutomationModuleConfigurationList*(this: InputAutomationConfiguration): List {.base, discardable.}
method save*(this: InputAutomationConfiguration) {.base.}

var InputAutomationConfiguration_FILENAMEValue: string
var InputAutomationConfiguration_FILENAMESet = false
var InputAutomationConfiguration_FILENAMEFailed = false
proc FILENAME*(t: typedesc[InputAutomationConfiguration]): string =
    if not InputAutomationConfiguration_FILENAMESet:
        InputAutomationConfiguration_FILENAMESet = true
        try:
            InputAutomationConfiguration_FILENAMEValue = "InputAutomationConfig.xml"
        except JException:
            InputAutomationConfiguration_FILENAMEFailed = true
            raise
    elif InputAutomationConfiguration_FILENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class InputAutomationConfiguration")
    InputAutomationConfiguration_FILENAMEValue

import org/allbinary/data/tree/dom/document/DomDocumentFileHelper as DomDocumentFileHelperModule
export DomDocumentFileHelperModule
import org/allbinary/data/tree/dom/document/DomDocumentHelper as DomDocumentHelperModule
export DomDocumentHelperModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/file/FileWrapperUtil as FileWrapperUtilModule
export FileWrapperUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationConfiguration(this: InputAutomationConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.installed = false
    
    discard

proc initInputAutomationConfiguration*(this: InputAutomationConfiguration) =
        this.initFieldsInputAutomationConfiguration()
        discard

proc newInputAutomationConfiguration*(): InputAutomationConfiguration =
    result = jnewNamed(InputAutomationConfiguration(), "org.allbinary.input.automation.configuration.InputAutomationConfiguration")
    initInputAutomationConfiguration(result)

proc getFile*(t: typedesc[InputAutomationConfiguration]): JFile {.discardable.} =
        return newJFile(InputAutomationConfiguration.FILENAME)

method isInstalled*(this: InputAutomationConfiguration): bool {.base, discardable.} =
        return this.installed

method setInstalled*(this: InputAutomationConfiguration, installed: bool) {.base.} =
        this.installed = installed
        this.logUtil.putF(jstr("Installed: ") & jstr(installed), this, "setIntalled")

method getInputAutomationModuleConfigurationList*(this: InputAutomationConfiguration): List {.base, discardable.} =
        return this.inputAutomationModuleConfigurationList

method save*(this: InputAutomationConfiguration) {.base.} =
        var document: Document = DomDocumentHelper.create()
        var file: JFile = newJFile(InputAutomationConfiguration.FILENAME)
        FileUtil.getInstance().copy(newAbPath(file.getAbsolutePath(), StringUtil.getInstance().EMPTY_STRING), newAbPath(jstr(file.getAbsolutePath()) & jstr(".bak.xml"), StringUtil.getInstance().EMPTY_STRING))
        var jaxbContext: JAXBContext = JAXBContext.newInstance("InputAutomationConfiguration")
        var marshaller: Marshaller = jaxbContext.createMarshaller()
        marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT, true)
        marshaller.marshal(this, document)
        DomDocumentFileHelper.save(FileWrapperUtil.wrapFile(file), document)

when defined(jStaticCheck):
    proc jStaticCheckInputAutomationConfiguration() {.used.} =
        discard InputAutomationConfiguration.getFile()


