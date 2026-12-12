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
import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionJPanel as ColorAtActionScriptConditionJPanelModule
export ColorAtActionScriptConditionJPanelModule

type
    ColorAtActionScriptConditionJPanel_Anon_initComponents_2* = ref object of ActionListener
        jouter*: ColorAtActionScriptConditionJPanel

proc newColorAtActionScriptConditionJPanel_Anon_initComponents_2*(jouter: ColorAtActionScriptConditionJPanel): ColorAtActionScriptConditionJPanel_Anon_initComponents_2
proc initColorAtActionScriptConditionJPanel_Anon_initComponents_2*(this: ColorAtActionScriptConditionJPanel_Anon_initComponents_2, jouter: ColorAtActionScriptConditionJPanel)
method actionPerformed*(this: ColorAtActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent)

import org/allbinary/input/automation/actions/script/condition/ColorAtActionScriptConditionJPanel as ColorAtActionScriptConditionJPanelOuterModule


# Java field initializers run after the base initializer
proc initFieldsColorAtActionScriptConditionJPanel_Anon_initComponents_2(this: ColorAtActionScriptConditionJPanel_Anon_initComponents_2) =
    
    discard

proc initColorAtActionScriptConditionJPanel_Anon_initComponents_2*(this: ColorAtActionScriptConditionJPanel_Anon_initComponents_2, jouter: ColorAtActionScriptConditionJPanel) =
        this.initFieldsColorAtActionScriptConditionJPanel_Anon_initComponents_2()
        this.jouter = jouter

proc newColorAtActionScriptConditionJPanel_Anon_initComponents_2*(jouter: ColorAtActionScriptConditionJPanel): ColorAtActionScriptConditionJPanel_Anon_initComponents_2 =
    result = jnewNamed(ColorAtActionScriptConditionJPanel_Anon_initComponents_2(), "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel_Anon_initComponents_2")
    initColorAtActionScriptConditionJPanel_Anon_initComponents_2(result, jouter)

method actionPerformed*(this: ColorAtActionScriptConditionJPanel_Anon_initComponents_2, evt: ActionEvent) =
        this.jouter.colorAtActionJButtonActionPerformed(evt)

