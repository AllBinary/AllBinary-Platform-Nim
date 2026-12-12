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
# package org.allbinary.input.automation.module

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/Collection as CollectionModule
export CollectionModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Iterator as IteratorModule
export IteratorModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfiguration as InputAutomationModuleConfigurationModule
export InputAutomationModuleConfigurationModule
import org/allbinary/input/automation/module/configuration/InputAutomationModuleConfigurations as InputAutomationModuleConfigurationsModule
export InputAutomationModuleConfigurationsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/input/automation/module/DefaultListModelHelper as DefaultListModelHelperModule
export DefaultListModelHelperModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule

type
    InputAutomationModuleFactoryFactory* = ref object of JObject
        logUtil*: LogUtil
        hashMap*: HashMap
        defaultListModelHelper*: DefaultListModelHelper
        helpSetListenerInterface*: HelpSetListener

proc newInputAutomationModuleFactoryFactory*(inputAutomationModuleConfigurations: InputAutomationModuleConfigurations, helpSetListenerInterface: HelpSetListener): InputAutomationModuleFactoryFactory
proc initInputAutomationModuleFactoryFactory*(this: InputAutomationModuleFactoryFactory, inputAutomationModuleConfigurations: InputAutomationModuleConfigurations, helpSetListenerInterface: HelpSetListener)
method add*(this: InputAutomationModuleFactoryFactory, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.}
method getListModel*(this: InputAutomationModuleFactoryFactory): ListModel {.base, discardable.}
method getInstance*(this: InputAutomationModuleFactoryFactory, moduleName: string): InputAutomationModuleFactoryInterface {.base, discardable.}

import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/java/help/JavaHelpSetNotifier as JavaHelpSetNotifierModule
export JavaHelpSetNotifierModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule


# Java field initializers run after the base initializer
proc initFieldsInputAutomationModuleFactoryFactory(this: InputAutomationModuleFactoryFactory) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    discard

proc initInputAutomationModuleFactoryFactory*(this: InputAutomationModuleFactoryFactory, inputAutomationModuleConfigurations: InputAutomationModuleConfigurations, helpSetListenerInterface: HelpSetListener) =
        this.initFieldsInputAutomationModuleFactoryFactory()
        this.helpSetListenerInterface = helpSetListenerInterface
        this.defaultListModelHelper = newDefaultListModelHelper()
        this.hashMap = StdUtil.getInstance().createHashMap()
        let collection: Collection = inputAutomationModuleConfigurations.getHashMap().values()
        let `iterator`: Iterator = collection.`iterator`()
        var inputAutomationModuleConfiguration: InputAutomationModuleConfiguration = nil
        while `iterator`.hasNext():
            inputAutomationModuleConfiguration = InputAutomationModuleConfiguration(JObject(`iterator`.next()))
            this.add(inputAutomationModuleConfiguration)
        this.defaultListModelHelper.initDefaultModelList()
        this.logUtil.putF(jstr(jstr(jstr(jstr("Loaded ") & jstr(this.hashMap.size())) & jstr("/")) & jstr(this.defaultListModelHelper.getListModel().getSize())) & jstr(" Input Automation Modules"), this, "Contructor")

proc newInputAutomationModuleFactoryFactory*(inputAutomationModuleConfigurations: InputAutomationModuleConfigurations, helpSetListenerInterface: HelpSetListener): InputAutomationModuleFactoryFactory =
    result = jnewNamed(InputAutomationModuleFactoryFactory(), "org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory")
    initInputAutomationModuleFactoryFactory(result, inputAutomationModuleConfigurations, helpSetListenerInterface)

method add*(this: InputAutomationModuleFactoryFactory, inputAutomationModuleConfiguration: InputAutomationModuleConfiguration) {.base.} =
        let inputAutomationModuleInterface: InputAutomationModuleFactoryInterface = inputAutomationModuleConfiguration.getInputAutomationModuleInterface()
        this.hashMap.put(inputAutomationModuleConfiguration.getName(), inputAutomationModuleInterface)
        this.defaultListModelHelper.add(inputAutomationModuleConfiguration.getName())
        let helpSet: HelpSet = inputAutomationModuleInterface.getHelpSet()
        if (not JavaHelpSetNotifier.isNotified(helpSet)):
            let helpSetEvent: HelpSetEvent = newHelpSetEvent(this, helpSet, HelpSetEvent.HELPSET_ADDED)
            this.helpSetListenerInterface.helpSetAdded(helpSetEvent)

method getListModel*(this: InputAutomationModuleFactoryFactory): ListModel {.base, discardable.} =
        return ListModel(JObject(this.defaultListModelHelper.getListModel()))

method getInstance*(this: InputAutomationModuleFactoryFactory, moduleName: string): InputAutomationModuleFactoryInterface {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        this.logUtil.putF(jstr("Getting Module: ") & jstr(moduleName), this, commonStrings.GET_INSTANCE)
        let inputAutomationModuleFactoryInterface: InputAutomationModuleFactoryInterface = InputAutomationModuleFactoryInterface(JObject(this.hashMap.get(moduleName)))
        if (jIsNil(inputAutomationModuleFactoryInterface)):
            this.logUtil.putF(jstr(jstr("Module: ") & jstr(moduleName)) & jstr(" was null"), this, commonStrings.GET_INSTANCE)
        return inputAutomationModuleFactoryInterface

