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
# package org.allbinary.input.automation.module.game.test

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/AbstractInputAutomationFactory as AbstractInputAutomationFactoryModule
export AbstractInputAutomationFactoryModule
import org/allbinary/input/automation/module/configuration/BlankModuleConfigurationJPanel as BlankModuleConfigurationJPanelModule
export BlankModuleConfigurationJPanelModule
import org/allbinary/thread/RunnableInterface as RunnableInterfaceModule
export RunnableInterfaceModule
import org/allbinary/input/automation/module/game/test/JPanel as JPanelModule
export JPanelModule

type
    TestModuleFactory* = ref object of AbstractInputAutomationFactory
        blankModuleConfigurationJPanel*: BlankModuleConfigurationJPanel

proc newTestModuleFactory*(): TestModuleFactory
proc initTestModuleFactory*(this: TestModuleFactory)
method getName*(this: TestModuleFactory): string {.discardable.}
method getConfigurationJPanel*(this: TestModuleFactory): JPanel {.discardable.}
method getInstance*(this: TestModuleFactory): RunnableInterface {.discardable.}

import org/allbinary/input/automation/module/InputAutomationModuleData as InputAutomationModuleDataModule
export InputAutomationModuleDataModule

var TestModuleFactory_NAMEValue: string
var TestModuleFactory_NAMESet = false
var TestModuleFactory_NAMEFailed = false
proc NAME*(t: typedesc[TestModuleFactory]): string =
    if not TestModuleFactory_NAMESet:
        TestModuleFactory_NAMESet = true
        try:
            TestModuleFactory_NAMEValue = jstr("Test New Game") & jstr(InputAutomationModuleData.MODULE_NAME_END)
        except JException:
            TestModuleFactory_NAMEFailed = true
            raise
    elif TestModuleFactory_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TestModuleFactory")
    TestModuleFactory_NAMEValue
proc `NAME=`*(t: typedesc[TestModuleFactory], value: string) =
    TestModuleFactory_NAMESet = true
    TestModuleFactory_NAMEValue = value


# Java field initializers run after the base initializer
proc initFieldsTestModuleFactory(this: TestModuleFactory) =
    
    discard

proc initTestModuleFactory*(this: TestModuleFactory) =
        initAbstractInputAutomationFactory(this, TestModuleFactory.NAME, newBlankModuleConfigurationJPanel())
        this.initFieldsTestModuleFactory()

proc newTestModuleFactory*(): TestModuleFactory =
    result = jnewNamed(TestModuleFactory(), "org.allbinary.input.automation.module.game.test.TestModuleFactory")
    initTestModuleFactory(result)

method getName*(this: TestModuleFactory): string {.discardable.} =
        return TestModuleFactory.NAME

method getConfigurationJPanel*(this: TestModuleFactory): JPanel {.discardable.} =
        return this.blankModuleConfigurationJPanel

method getInstance*(this: TestModuleFactory): RunnableInterface {.discardable.} =
        return nil

when defined(jStaticCheck):
    proc jStaticCheckTestModuleFactory() {.used.} =
        discard TestModuleFactory.NAME


when defined(jClinits):
    proc jclinitTestModuleFactory*() =
        discard TestModuleFactory.NAME


when declared(newTestModuleFactoryHook0):
    newTestModuleFactoryHook0 = proc (): AbstractInputAutomationFactory = newTestModuleFactory()

