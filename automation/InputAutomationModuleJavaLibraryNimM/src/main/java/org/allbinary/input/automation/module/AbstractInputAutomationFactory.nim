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
import java/net/URL as URLModule
export URLModule
import org/allbinary/input/automation/module/InputAutomationModuleFactoryInterface as InputAutomationModuleFactoryInterfaceModule
export InputAutomationModuleFactoryInterfaceModule
import org/allbinary/input/automation/module/JPanel as JPanelModule
export JPanelModule

type
    AbstractInputAutomationFactory* = ref object of InputAutomationModuleFactoryInterface
        name*: string
        jPanel*: JPanel
        helpSet*: HelpSet

proc newAbstractInputAutomationFactory*(name: string, jPanel: JPanel, helpSet: HelpSet): AbstractInputAutomationFactory
proc newAbstractInputAutomationFactory*(name: string, jPanel: JPanel): AbstractInputAutomationFactory
proc initAbstractInputAutomationFactory*(this: AbstractInputAutomationFactory, name: string, jPanel: JPanel, helpSet: HelpSet)
proc initAbstractInputAutomationFactory*(this: AbstractInputAutomationFactory, name: string, jPanel: JPanel)
method getName*(this: AbstractInputAutomationFactory): string {.discardable.}
method getConfigurationJPanel*(this: AbstractInputAutomationFactory): JPanel {.discardable.}
method getHelpSet*(this: AbstractInputAutomationFactory): HelpSet {.discardable.}

import org/allbinary/logic/java/help/JavaHelpUtil as JavaHelpUtilModule
export JavaHelpUtilModule


# Java field initializers run after the base initializer
proc initFieldsAbstractInputAutomationFactory(this: AbstractInputAutomationFactory) =
    
    
    
    discard

proc initAbstractInputAutomationFactory*(this: AbstractInputAutomationFactory, name: string, jPanel: JPanel, helpSet: HelpSet) =
        initInputAutomationModuleFactoryInterface(this)
        this.initFieldsAbstractInputAutomationFactory()
        this.name = name
        this.jPanel = jPanel
        this.helpSet = helpSet

proc newAbstractInputAutomationFactory*(name: string, jPanel: JPanel, helpSet: HelpSet): AbstractInputAutomationFactory =
    result = jnewNamed(AbstractInputAutomationFactory(), "org.allbinary.input.automation.module.AbstractInputAutomationFactory")
    initAbstractInputAutomationFactory(result, name, jPanel, helpSet)

proc initAbstractInputAutomationFactory*(this: AbstractInputAutomationFactory, name: string, jPanel: JPanel) =
        initInputAutomationModuleFactoryInterface(this)
        this.initFieldsAbstractInputAutomationFactory()
        this.name = name
        this.jPanel = jPanel
        var url: URL = jClassName(this).getResource("/help/Help.hs")
        this.helpSet = JavaHelpUtil.getInstance().getHelpSet(url)

proc newAbstractInputAutomationFactory*(name: string, jPanel: JPanel): AbstractInputAutomationFactory =
    result = jnewNamed(AbstractInputAutomationFactory(), "org.allbinary.input.automation.module.AbstractInputAutomationFactory")
    initAbstractInputAutomationFactory(result, name, jPanel)

method getName*(this: AbstractInputAutomationFactory): string {.discardable.} =
        return this.name

method getConfigurationJPanel*(this: AbstractInputAutomationFactory): JPanel {.discardable.} =
        return this.jPanel

method getHelpSet*(this: AbstractInputAutomationFactory): HelpSet {.discardable.} =
        return this.helpSet

when declared(newAbstractInputAutomationFactoryHook3):
    newAbstractInputAutomationFactoryHook3 = proc (name: string, jPanel: JPanel, helpSet: HelpSet): InputAutomationModuleFactoryInterface = newAbstractInputAutomationFactory(name, jPanel, helpSet)

when declared(newAbstractInputAutomationFactoryHook2):
    newAbstractInputAutomationFactoryHook2 = proc (name: string, jPanel: JPanel): InputAutomationModuleFactoryInterface = newAbstractInputAutomationFactory(name, jPanel)

