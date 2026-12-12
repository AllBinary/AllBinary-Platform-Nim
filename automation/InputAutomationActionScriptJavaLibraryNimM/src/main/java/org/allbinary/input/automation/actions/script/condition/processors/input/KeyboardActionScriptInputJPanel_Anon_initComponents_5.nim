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
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel as KeyboardActionScriptInputJPanelModule
export KeyboardActionScriptInputJPanelModule

type
    KeyboardActionScriptInputJPanel_Anon_initComponents_5* = ref object of ActionListener
        jouter*: KeyboardActionScriptInputJPanel

proc newKeyboardActionScriptInputJPanel_Anon_initComponents_5*(jouter: KeyboardActionScriptInputJPanel): KeyboardActionScriptInputJPanel_Anon_initComponents_5
proc initKeyboardActionScriptInputJPanel_Anon_initComponents_5*(this: KeyboardActionScriptInputJPanel_Anon_initComponents_5, jouter: KeyboardActionScriptInputJPanel)
method actionPerformed*(this: KeyboardActionScriptInputJPanel_Anon_initComponents_5, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/condition/processors/input/KeyboardActionScriptInputJPanel as KeyboardActionScriptInputJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsKeyboardActionScriptInputJPanel_Anon_initComponents_5(this: KeyboardActionScriptInputJPanel_Anon_initComponents_5) =
    
    discard

proc initKeyboardActionScriptInputJPanel_Anon_initComponents_5*(this: KeyboardActionScriptInputJPanel_Anon_initComponents_5, jouter: KeyboardActionScriptInputJPanel) =
        this.initFieldsKeyboardActionScriptInputJPanel_Anon_initComponents_5()
        this.jouter = jouter

proc newKeyboardActionScriptInputJPanel_Anon_initComponents_5*(jouter: KeyboardActionScriptInputJPanel): KeyboardActionScriptInputJPanel_Anon_initComponents_5 =
    result = jnewNamed(KeyboardActionScriptInputJPanel_Anon_initComponents_5(), "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel_Anon_initComponents_5")
    initKeyboardActionScriptInputJPanel_Anon_initComponents_5(result, jouter)

method actionPerformed*(this: KeyboardActionScriptInputJPanel_Anon_initComponents_5, evt: ActionEvent) =
        this.jouter.simultaneousJRadioButtonActionPerformed(evt)

