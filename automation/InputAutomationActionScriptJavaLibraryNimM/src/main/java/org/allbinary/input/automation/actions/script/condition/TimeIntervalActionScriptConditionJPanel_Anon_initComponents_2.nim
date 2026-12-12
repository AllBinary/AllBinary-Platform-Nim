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
# package org.allbinary.input.automation.actions.script.condition

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/event/ActionEvent as ActionEventModule
export ActionEventModule
import java/awt/event/ActionListener as ActionListenerModule
export ActionListenerModule
import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionJPanel as TimeIntervalActionScriptConditionJPanelModule
export TimeIntervalActionScriptConditionJPanelModule

type
    TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2* = ref object of ActionListener
        jouter*: TimeIntervalActionScriptConditionJPanel

proc newTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2*(jouter: TimeIntervalActionScriptConditionJPanel): TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2
proc initTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2*(this: TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2, jouter: TimeIntervalActionScriptConditionJPanel)
method actionPerformed*(this: TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/condition/TimeIntervalActionScriptConditionJPanel as TimeIntervalActionScriptConditionJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2(this: TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2) =
    
    discard

proc initTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2*(this: TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2, jouter: TimeIntervalActionScriptConditionJPanel) =
        this.initFieldsTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2*(jouter: TimeIntervalActionScriptConditionJPanel): TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 =
    result = jnewNamed(TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2(), "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2")
    initTimeIntervalActionScriptConditionJPanel_Anon_initComponents_2(result, jouter)

method actionPerformed*(this: TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent) =
        this.jouter.timeIntervalActionJButtonActionPerformed(evt)

