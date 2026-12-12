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
import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel as MouseActionScriptInputJPanelModule
export MouseActionScriptInputJPanelModule

type
    MouseActionScriptInputJPanel_Anon_initComponents_3* = ref object of ActionListener
        jouter*: MouseActionScriptInputJPanel

proc newMouseActionScriptInputJPanel_Anon_initComponents_3*(jouter: MouseActionScriptInputJPanel): MouseActionScriptInputJPanel_Anon_initComponents_3
proc initMouseActionScriptInputJPanel_Anon_initComponents_3*(this: MouseActionScriptInputJPanel_Anon_initComponents_3, jouter: MouseActionScriptInputJPanel)
method actionPerformed*(this: MouseActionScriptInputJPanel_Anon_initComponents_3, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/condition/processors/input/MouseActionScriptInputJPanel as MouseActionScriptInputJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsMouseActionScriptInputJPanel_Anon_initComponents_3(this: MouseActionScriptInputJPanel_Anon_initComponents_3) =
    
    discard

proc initMouseActionScriptInputJPanel_Anon_initComponents_3*(this: MouseActionScriptInputJPanel_Anon_initComponents_3, jouter: MouseActionScriptInputJPanel) =
        this.initFieldsMouseActionScriptInputJPanel_Anon_initComponents_3()
        this.jouter = jouter

proc newMouseActionScriptInputJPanel_Anon_initComponents_3*(jouter: MouseActionScriptInputJPanel): MouseActionScriptInputJPanel_Anon_initComponents_3 =
    result = jnewNamed(MouseActionScriptInputJPanel_Anon_initComponents_3(), "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel_Anon_initComponents_3")
    initMouseActionScriptInputJPanel_Anon_initComponents_3(result, jouter)

method actionPerformed*(this: MouseActionScriptInputJPanel_Anon_initComponents_3, evt: ActionEvent) =
        this.jouter.mouseActionJButtonActionPerformed(evt)

