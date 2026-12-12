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
# package org.allbinary.input.automation.module.generic.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel as GenericModuleConfigurationJPanelModule
export GenericModuleConfigurationJPanelModule

type
    GenericModuleConfigurationJPanel_Anon_initComponents_6* = ref object of ActionListener
        jouter*: GenericModuleConfigurationJPanel

proc newGenericModuleConfigurationJPanel_Anon_initComponents_6*(jouter: GenericModuleConfigurationJPanel): GenericModuleConfigurationJPanel_Anon_initComponents_6
proc initGenericModuleConfigurationJPanel_Anon_initComponents_6*(this: GenericModuleConfigurationJPanel_Anon_initComponents_6, jouter: GenericModuleConfigurationJPanel)
method actionPerformed*(this: GenericModuleConfigurationJPanel_Anon_initComponents_6, evt: ActionEvent)

import org/allbinary/input/automation/module/generic/configuration/GenericModuleConfigurationJPanel as GenericModuleConfigurationJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsGenericModuleConfigurationJPanel_Anon_initComponents_6(this: GenericModuleConfigurationJPanel_Anon_initComponents_6) =
    
    discard

proc initGenericModuleConfigurationJPanel_Anon_initComponents_6*(this: GenericModuleConfigurationJPanel_Anon_initComponents_6, jouter: GenericModuleConfigurationJPanel) =
        this.initFieldsGenericModuleConfigurationJPanel_Anon_initComponents_6()
        this.jouter = jouter

proc newGenericModuleConfigurationJPanel_Anon_initComponents_6*(jouter: GenericModuleConfigurationJPanel): GenericModuleConfigurationJPanel_Anon_initComponents_6 =
    result = jnewNamed(GenericModuleConfigurationJPanel_Anon_initComponents_6(), "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel_Anon_initComponents_6")
    initGenericModuleConfigurationJPanel_Anon_initComponents_6(result, jouter)

method actionPerformed*(this: GenericModuleConfigurationJPanel_Anon_initComponents_6, evt: ActionEvent) =
        this.jouter.savedCaptureJRadioButtonActionPerformed(evt)

