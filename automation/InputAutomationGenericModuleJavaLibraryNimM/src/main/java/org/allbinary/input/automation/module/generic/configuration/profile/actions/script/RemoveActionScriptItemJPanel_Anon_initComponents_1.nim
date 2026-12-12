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
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/RemoveActionScriptItemJPanel as RemoveActionScriptItemJPanelModule
export RemoveActionScriptItemJPanelModule

type
    RemoveActionScriptItemJPanel_Anon_initComponents_1* = ref object of ActionListener
        jouter*: RemoveActionScriptItemJPanel

proc newRemoveActionScriptItemJPanel_Anon_initComponents_1*(jouter: RemoveActionScriptItemJPanel): RemoveActionScriptItemJPanel_Anon_initComponents_1
proc initRemoveActionScriptItemJPanel_Anon_initComponents_1*(this: RemoveActionScriptItemJPanel_Anon_initComponents_1, jouter: RemoveActionScriptItemJPanel)
method actionPerformed*(this: RemoveActionScriptItemJPanel_Anon_initComponents_1, evt: ActionEvent)

import org/allbinary/input/automation/module/generic/configuration/profile/actions/script/RemoveActionScriptItemJPanel as RemoveActionScriptItemJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsRemoveActionScriptItemJPanel_Anon_initComponents_1(this: RemoveActionScriptItemJPanel_Anon_initComponents_1) =
    
    discard

proc initRemoveActionScriptItemJPanel_Anon_initComponents_1*(this: RemoveActionScriptItemJPanel_Anon_initComponents_1, jouter: RemoveActionScriptItemJPanel) =
        this.initFieldsRemoveActionScriptItemJPanel_Anon_initComponents_1()
        this.jouter = jouter

proc newRemoveActionScriptItemJPanel_Anon_initComponents_1*(jouter: RemoveActionScriptItemJPanel): RemoveActionScriptItemJPanel_Anon_initComponents_1 =
    result = jnewNamed(RemoveActionScriptItemJPanel_Anon_initComponents_1(), "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel_Anon_initComponents_1")
    initRemoveActionScriptItemJPanel_Anon_initComponents_1(result, jouter)

method actionPerformed*(this: RemoveActionScriptItemJPanel_Anon_initComponents_1, evt: ActionEvent) =
        this.jouter.removeJButtonActionPerformed(evt)

