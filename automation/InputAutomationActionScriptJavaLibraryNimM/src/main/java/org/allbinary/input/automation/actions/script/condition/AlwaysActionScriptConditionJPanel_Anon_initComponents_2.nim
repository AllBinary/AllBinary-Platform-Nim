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
import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionJPanel as AlwaysActionScriptConditionJPanelModule
export AlwaysActionScriptConditionJPanelModule

type
    AlwaysActionScriptConditionJPanel_Anon_initComponents_2* = ref object of ActionListener
        jouter*: AlwaysActionScriptConditionJPanel

proc newAlwaysActionScriptConditionJPanel_Anon_initComponents_2*(jouter: AlwaysActionScriptConditionJPanel): AlwaysActionScriptConditionJPanel_Anon_initComponents_2
proc initAlwaysActionScriptConditionJPanel_Anon_initComponents_2*(this: AlwaysActionScriptConditionJPanel_Anon_initComponents_2, jouter: AlwaysActionScriptConditionJPanel)
method actionPerformed*(this: AlwaysActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/condition/AlwaysActionScriptConditionJPanel as AlwaysActionScriptConditionJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsAlwaysActionScriptConditionJPanel_Anon_initComponents_2(this: AlwaysActionScriptConditionJPanel_Anon_initComponents_2) =
    
    discard

proc initAlwaysActionScriptConditionJPanel_Anon_initComponents_2*(this: AlwaysActionScriptConditionJPanel_Anon_initComponents_2, jouter: AlwaysActionScriptConditionJPanel) =
        this.initFieldsAlwaysActionScriptConditionJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newAlwaysActionScriptConditionJPanel_Anon_initComponents_2*(jouter: AlwaysActionScriptConditionJPanel): AlwaysActionScriptConditionJPanel_Anon_initComponents_2 =
    result = jnewNamed(AlwaysActionScriptConditionJPanel_Anon_initComponents_2(), "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel_Anon_initComponents_2")
    initAlwaysActionScriptConditionJPanel_Anon_initComponents_2(result, jouter)

method actionPerformed*(this: AlwaysActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent) =
        this.jouter.alwaysActionJButtonActionPerformed(evt)

